require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = { "clangd", "lua_ls", "ts_ls", "bashls", "eslint", "pyright", "gopls", "jdtls" },
})

-- local nvim_lsp = require("lspconfig")
--local nvim_lsp = vim.lsp.config()
local capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())

-- Setup language servers
local servers = {
	"clangd",
	"lua_ls",
	"ts_ls",
	"bashls",
	"pyright",
	"gopls",
  "jdtls",
}

-- for _, lsp in ipairs(servers) do
-- 	nvim_lsp[lsp].setup({
-- 		capabilities = capabilities,
-- 	})
-- end

for _, lsp in ipairs(servers) do
	vim.lsp.config(lsp, {
		capabilities = capabilities,
	})
end

-- Arduino specific setup
-- nvim_lsp.arduino_language_server.setup({
-- 	cmd = {
-- 		"arduino-language-server",
-- 		"-clangd",
-- 		"/usr/bin/clangd",
-- 		"-cli",
-- 		"/home/alex/bin/arduino-cli",
-- 		"-cli-config",
-- 		"/home/alex/.arduino15/rarduino-cli.yaml",
-- 		"-fqbn",
-- 		"arduino:avr:uno",
-- 	},
-- })

vim.lsp.config("arduino_language_server", {
	cmd = {
		"arduino-language-server",
		"-clangd",
		"/usr/bin/clangd",
		"-cli",
		"/home/alex/bin/arduino-cli",
		"-cli-config",
		"/home/alex/.arduino15/rarduino-cli.yaml",
		"-fqbn",
		"arduino:avr:uno",
	},
})

-- nvim_lsp.clangd.setup({
--   cmd = {
--     "clangd", "--compile-commands-dir=./build"
--   },
-- })

--nvim_lsp.eslint.setup({})
vim.lsp.config("eslint", {})
vim.lsp.enable({ "gopls", "pyright" })
vim.lsp.set_log_level("info")
