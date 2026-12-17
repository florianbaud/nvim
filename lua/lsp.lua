require("mason").setup()

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
vim.keymap.set("n", "<leader>f", vim.lsp.buf.format, { desc = "Format Local buffer" })
vim.keymap.set("n", "df", vim.diagnostic.open_float, { desc = "Show line diagnostics" })

vim.diagnostic.config { virtual_text = true }

local capabilities = vim.lsp.protocol.make_client_capabilities()
capabilities = vim.tbl_deep_extend("force", capabilities, require("mini.completion").get_lsp_capabilities())

vim.lsp.config("*", { capabilities = capabilities })

-- vim.lsp.config("bashls", {
--   cmd = { 'bash-language-server', 'start' },
--   filetypes = { 'bash', 'sh' }
-- })

vim.lsp.config("rust_analyzer", {
  settings = {
    ['rust-analyzer'] = {},
  },
})

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
    },
  },
})

vim.lsp.config("ruff", {
  init_options = {
    settings = {
      lint = { enable = true },
      logLevel = "debug",
    },
  },
  filetypes = { "python" },
})

vim.lsp.config("ty", {
  settings = {
    ty = {
      diagnosticMode = "workspace",
      completions = {
        completeFunctionParentheses = true,
      },
    },
  },
})

vim.lsp.config("tsc", {})

vim.lsp.config("yamlls",
  {
    settings =
    {
      yaml =
      {
        schemas = {
          ["https://raw.githubusercontent.com/canonical/cloud-init/main/cloudinit/config/schemas/versions.schema.cloud-config.json"] =
          "cloud-init.yaml"
        }
      }
    }
  })

vim.lsp.enable {
  "lua_ls",
  "stylua",
  "ty",
  "yamlls",
  "terraform_lsp",
  "ansiblels",
  -- "tsc",
  "vtsls",
  "marksman",
  -- "basedpyright",
  -- "pyrefly",
  "ruff", "rust_analyzer", "bashls", "biome",
}
