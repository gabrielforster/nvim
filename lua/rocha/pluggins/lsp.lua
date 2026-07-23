return {
  "williamboman/mason.nvim",
  lazy = false,
  config = function()
    -- Mason installs into stdpath("data")/mason by default. In sandboxed setups
    -- that directory can be mounted read-only, which silently prevents every
    -- install. Fall back to a writable location (cache) when that happens.
    local data_dir = vim.fn.stdpath("data")
    local install_root = data_dir .. "/mason"
    if vim.fn.filewritable(data_dir) ~= 2 then
      install_root = vim.fn.stdpath("cache") .. "/mason"
    end

    require("mason").setup({ install_root_dir = install_root })

    vim.diagnostic.config({
      float = { border = "rounded" },
      virtual_text = true,
    })

    -- LSP servers to enable, mapped to their Mason package names so we can make
    -- sure they are actually installed (Mason does not auto-install on its own).
    local servers = {
      lua_ls       = "lua-language-server",
      rust_analyzer = "rust-analyzer",
      tinymist     = "tinymist",
      vtsls        = "vtsls",
      vue_ls       = "vue-language-server",
      clangd       = "clangd",
      gopls        = "gopls",
      pyright      = "pyright",
      tailwindcss  = "tailwindcss-language-server",
    }

    vim.lsp.enable(vim.tbl_keys(servers))

    -- Ensure the Mason packages are installed. Runs once the registry is ready;
    -- only missing packages are installed, so subsequent startups are no-ops.
    local registry = require("mason-registry")
    registry.refresh(function()
      for _, pkg_name in pairs(servers) do
        local ok, pkg = pcall(registry.get_package, pkg_name)
        if ok and not pkg:is_installed() then
          vim.schedule(function()
            vim.notify("[mason] installing " .. pkg_name, vim.log.levels.INFO)
          end)
          pkg:install()
        end
      end
    end)
  end,
}
