require("nvchad.configs.lspconfig").defaults()

vim.diagnostic.config {
  virtual_text = { prefix = "●", spacing = 4 },
  signs = true,
  underline = true,
  update_in_insert = false,
  severity_sort = true,
  float = {
    border = "rounded",
    source = true,
    header = "",
    prefix = "",
  },
}

local mason_cfg = require("configs.mason-config").lspconfig
local servers = mason_cfg.ensure_installed

-- per-server settings must exist before enable: enable starts servers for already-open buffers
require "configs.lsp-servers"
-- clangd isn't in the Mason list: Mason has no Linux ARM build. It comes from the system instead
-- (clang-tools on NixOS, Xcode Command Line Tools on macOS).
vim.lsp.enable(vim.list_extend({ "clangd" }, servers))
