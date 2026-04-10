-- 1. Desactivar el explorador por defecto
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1

-- 2. Instalar gestor de plugins (Lazy)
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({ "git", "clone", "--filter=blob:none", "https://github.com/folke/lazy.nvim.git", "--branch=stable", lazypath })
end
vim.opt.rtp:prepend(lazypath)

-- 3. LISTA DE PLUGINS
require("lazy").setup({
    {
        "folke/tokyonight.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                style = "moon", 
                transparent = true, -- Para que se vea el fondo de tu terminal
                styles = {
                    sidebars = "transparent",
                    floats = "transparent",
                },
            })
            vim.cmd([[colorscheme tokyonight-moon]])
        end,
    },

    -- Interfaz y Estética
    "nvim-lualine/lualine.nvim",
    "kyazdani42/nvim-web-devicons",
    "kyazdani42/nvim-tree.lua",
})
