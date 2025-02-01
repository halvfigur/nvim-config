require("mason").setup()
require("mason-lspconfig").setup({
	ensure_installed = { "clangd", "lua_ls", "ts_ls", "bashls", "eslint", "pyright" },
})
require("mason-lspconfig").setup_handlers({
	function(server_name)
		require("lspconfig")[server_name].setup({})
	end,
})

local nvim_lsp = require("lspconfig")
local capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())

-- Setup language servers
local servers = {
	"clangd",
	"lua_ls",
	"ts_ls",
	"bashls",
	"pyright",
}

for _, lsp in ipairs(servers) do
	nvim_lsp[lsp].setup({
		capabilities = capabilities,
	})
end

-- Arduino specific setup
nvim_lsp.arduino_language_server.setup({
    cmd = {
        "arduino-language-server",
        "-clangd",      "/usr/bin/clangd",
        "-cli",         "/home/alex/bin/arduino-cli",
        "-cli-config",  "/home/alex/.arduino15/rarduino-cli.yaml",
        "-fqbn",  "arduino:avr:uno"
    }
})

nvim_lsp.eslint.setup({})
