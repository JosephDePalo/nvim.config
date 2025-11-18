return {
	"williamboman/mason-lspconfig.nvim",
	dependencies = {
		-- Auto-setup mason.nvim using opts
		{ "williamboman/mason.nvim", opts = {} },
		"neovim/nvim-lspconfig",
		"hrsh7th/cmp-nvim-lsp", -- 👈 Critical Dependency
	},
	config = function()
		local mason_lspconfig = require("mason-lspconfig")
		local lspconfig = require("lspconfig")

		-- 1. Get the capabilities from cmp
		local capabilities = require("cmp_nvim_lsp").default_capabilities()

		-- 2. Initialize mason-lspconfig
		mason_lspconfig.setup()

		-- 3. Define handlers to pass capabilities to every server
		mason_lspconfig.setup_handlers({
			-- The default handler (runs for every installed server)
			function(server_name)
				lspconfig[server_name].setup({
					capabilities = capabilities,
				})
			end,

			-- (Optional) You can still override specific servers here if needed
			-- ["lua_ls"] = function() ... end
		})
	end,
}
