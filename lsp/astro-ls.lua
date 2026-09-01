local function get_typescript_server_path(root_dir)
	local project_roots =
		vim.fs.find("node_modules", { path = root_dir, upward = true, limit = math.huge })
	for _, project_root in ipairs(project_roots) do
		local lib = vim.fs.joinpath(project_root, "typescript", "lib")
		if vim.uv.fs_stat(vim.fs.joinpath(lib, "typescript.js")) then
			return lib
		end
	end

	local bin = vim.fn.exepath("astro-ls")
	local resolved = bin ~= "" and vim.uv.fs_realpath(bin) or nil
	while resolved and resolved ~= "/" do
		resolved = vim.fs.dirname(resolved)
		local matches = vim.fn.glob(
			vim.fs.joinpath(
				resolved,
				"node_modules",
				".pnpm",
				"typescript@*",
				"node_modules",
				"typescript",
				"lib"
			),
			true,
			true
		)
		for _, lib in ipairs(matches) do
			if vim.uv.fs_stat(vim.fs.joinpath(lib, "typescript.js")) then
				return lib
			end
		end
	end

	local npm_root = vim.fn.systemlist("npm root -g")
	if vim.v.shell_error == 0 and npm_root[1] then
		local lib = vim.fs.joinpath(npm_root[1], "typescript", "lib")
		if vim.uv.fs_stat(vim.fs.joinpath(lib, "typescript.js")) then
			return lib
		end
	end

	return ""
end

---@type vim.lsp.Config
return {
	cmd = function(dispatchers, config)
		local cmd = "astro-ls"
		if (config or {}).root_dir then
			local local_cmd = vim.fs.joinpath(config.root_dir, "node_modules/.bin", cmd)
			if vim.fn.executable(local_cmd) == 1 then
				cmd = local_cmd
			end
		end
		return vim.lsp.rpc.start({ cmd, "--stdio" }, dispatchers)
	end,
	filetypes = { "astro" },
	root_markers = { "package.json", "tsconfig.json", "jsconfig.json", ".git" },
	init_options = {
		typescript = {},
	},
	before_init = function(_, config)
		if
			config.init_options
			and config.init_options.typescript
			and not config.init_options.typescript.tsdk
		then
			config.init_options.typescript.tsdk = get_typescript_server_path(config.root_dir)
		end
	end,
}
