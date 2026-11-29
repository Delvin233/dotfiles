-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 1. Start the RPC pipe server for Godot external editor communications
local godot_project = vim.fn.filereadable("project.godot")
if godot_project == 1 then
  pcall(vim.fn.serverstart, "./godot.pipe")
end

-- 2. Statically define the GDScript LSP configuration
vim.lsp.config("gdscript", {
  cmd = function(dispatchers)
    -- Grab the connection function from the returned table/tuple
    local client = vim.lsp.rpc.connect("127.0.0.1", 6005)
    return client(dispatchers)
  end,
  filetypes = { "gdscript", "gdscript3" },
  root_markers = { "project.godot", ".git" },
})

-- 3. Globally enable the configuration so Neovim auto-launches it on matching files
vim.lsp.enable("gdscript")
