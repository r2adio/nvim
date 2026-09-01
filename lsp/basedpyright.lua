---@brief
---
--- https://detachhead.github.io/basedpyright
---
--- `basedpyright`, a static type checker and language server for python
---
--- Tagged hints are disabled by default. See Pyright for more details.
--- Set `basedpyright.disableTaggedHints = false` to re-enable.

---@type vim.lsp.Config
return {
	cmd = { "basedpyright-langserver", "--stdio" },
	filetypes = { "python" },
	root_markers = {
		"pyrightconfig.json",
		"pyproject.toml",
		"setup.py",
		"setup.cfg",
		"requirements.txt",
		"Pipfile",
		".git",
	},
	settings = {
		basedpyright = {
			analysis = {
				typeCheckingMode = "standard",
				autoSearchPaths = true,
				diagnosticMode = "openFilesOnly",
				-- https://docs.basedpyright.com/latest/configuration/language-server-settings/
				-- Explicitly setting `basedpyright.analysis.useLibraryCodeForTypes` is **discouraged** by the official docs.
				-- Because it will override per-project configurations like `pyproject.toml`.
				-- If left unset, its default value is `true`, and it can be correctly overridden by project config files.
			},
			disableTaggedHints = true,
		},
	},
}
