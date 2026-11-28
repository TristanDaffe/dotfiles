-- Catppuccin Mocha — Neovim
-- Sets the colorscheme and returns the lualine theme name.
require('catppuccin').setup({
    flavour = 'mocha',
     dim_inactive = {
        enabled = true,
        shade = "dark",
        percentage = 0.01,
    },
    integrations = {
        cmp = true,
        nvimtree = true,
        telescope = true,
        treesitter = true,
        native_lsp = { enabled = true },
        -- Stock normal mode is blue on mantle, near-identical to tokyonight.
        -- Use mauve like tmux's @thm_accent; visual takes blue to stay distinct.
        lualine = {
            all = function(C)
                return {
                    normal = { a = { bg = C.mauve }, b = { fg = C.mauve } },
                    visual = { a = { bg = C.blue }, b = { fg = C.blue } },
                    inactive = { a = { fg = C.mauve } },
                }
            end,
        },
    },
})
vim.cmd.colorscheme('catppuccin-mocha')
-- Flavour-specific: catppuccin ships catppuccin-mocha.lua, not a generic
-- catppuccin.lua, so the bare name silently falls back to `auto`.
return 'catppuccin-mocha'
