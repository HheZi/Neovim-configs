return {
  "neovim/nvim-lspconfig",
  opts = function(_, opts)
    local servers = { "pyright", "basedpyright", "ruff", "ruff_lsp" }
    local enabled_servers = {
      pyright = true,
      ruff_lsp = true,
    }

    opts.servers = opts.servers or {}

    for _, server in ipairs(servers) do
      opts.servers[server] = opts.servers[server] or {}
      opts.servers[server].enabled = enabled_servers[server] or false
    end
  end,
}
