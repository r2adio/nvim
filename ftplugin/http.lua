local ts = vim.treesitter
local api = vim.api

local function expand_variables(text, vars)
	return (
		text:gsub("{{(.-)}}", function(name)
			name = vim.trim(name)
			return vars[name] or ("{{" .. name .. "}}")
		end)
	)
end

local function collect_variables(root, section, request)
	local vars = {}
	for _, sec in ipairs(root:named_children()) do
		for _, child in ipairs(sec:named_children()) do
			if child:type() == "variable_declaration" then
				local name_node = child:field("name")[1]
				local value_node = child:field("value")[1]
				if name_node and value_node then
					local name = ts.get_node_text(name_node, 0)
					local value = ts.get_node_text(value_node, 0)
					vars[name] = expand_variables(value, vars)
				end
			elseif child == request and sec == section then
				return vars
			end
		end
		if sec == section then
			return vars
		end
	end
	return vars
end

local function has_unresolved_variables(text)
	return text:find("{{", 1, true) ~= nil
end

local function format_json(output)
	local lines = vim.split(output, "\n")
	local i = 1
	while lines[i] and lines[i] ~= "" do
		i = i + 1
	end
	if i > #lines then
		return lines
	end
	local body = table.concat(vim.list_slice(lines, i + 1), "\n")
	local ok, json = pcall(vim.json.decode, body)
	if not ok or json == nil then
		return lines
	end
	lines = vim.list_slice(lines, 1, i)
	vim.list_extend(lines, vim.split(vim.json.encode(json, { indent = "  " }), "\n"))
	return lines
end

local function run()
	local parser = ts.get_parser(0, "http")
	local root = parser:parse()[1]:root()

	local pos = api.nvim_win_get_cursor(0)
	local node = root:named_descendant_for_range(pos[1] - 1, pos[2], pos[1] - 1, pos[2])

	while node and node:type() ~= "section" do
		node = node:parent()
	end
	if not node then
		vim.notify("No HTTP request under cursor", vim.log.levels.WARN)
		return
	end

	local request
	for _, child in ipairs(node:named_children()) do
		if child:type() == "request" then
			request = child
			break
		end
	end
	if not request then
		vim.notify("No HTTP request in this section", vim.log.levels.WARN)
		return
	end

	local method = request:field("method")[1]
	local url = request:field("url")[1]
	if not method or not url then
		vim.notify("Request is missing method or URL", vim.log.levels.WARN)
		return
	end

	local vars = collect_variables(root, node, request)
	url = expand_variables(ts.get_node_text(url, 0), vars)
	if has_unresolved_variables(url) then
		vim.notify("Unresolved variable in URL", vim.log.levels.WARN)
		return
	end

	local cmd = { "curl", "-isS", "-X", ts.get_node_text(method, 0) }
	local host
	for _, header in ipairs(request:field("header")) do
		local name = header:field("name")[1]
		local value = header:field("value")[1]
		if name and value then
			name = ts.get_node_text(name, 0)
			value = expand_variables(ts.get_node_text(value, 0), vars)
			if has_unresolved_variables(value) then
				vim.notify("Unresolved variable in header: " .. name, vim.log.levels.WARN)
				return
			end
			table.insert(cmd, "-H")
			table.insert(cmd, name .. ": " .. value)
			if name == "Host" then
				host = value
			end
		end
	end

	local body = request:field("body")[1]
	if body then
		local body_text = expand_variables(ts.get_node_text(body, 0), vars)
		if has_unresolved_variables(body_text) then
			vim.notify("Unresolved variable in request body", vim.log.levels.WARN)
			return
		end
		table.insert(cmd, "--data-binary")
		table.insert(cmd, body_text)
	end

	if url:sub(1, 1) == "/" then
		if not host then
			vim.notify("Relative URL requires a Host header", vim.log.levels.WARN)
			return
		end
		url = "http://" .. host .. url
	end

	table.insert(cmd, url)

	vim.system(cmd, { text = true }, function(res)
		local output = res.stdout
		if output == "" then
			output = res.stderr
		end
		output = output:gsub("\r\n", "\n")

		vim.schedule(function()
			vim.cmd("botright new")
			vim.bo.buftype = "nofile"
			vim.bo.bufhidden = "wipe"
			vim.bo.swapfile = false
			api.nvim_buf_set_lines(0, 0, -1, false, format_json(output))
			vim.bo.modifiable = false
			vim.bo.readonly = true
		end)
	end)
end

vim.keymap.set("n", "<CR>", run, { buffer = true, silent = true })
