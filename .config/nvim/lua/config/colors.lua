function ColorMyPencils(color, echo)
    color = color or "gruvbox"
    --color = color or "happy_hacking"
    --color = color or "onehalfdark"

    local ok, err = pcall(vim.cmd.colorscheme, color)

    if not ok then
        vim.api.nvim_echo({
            { " Colorscheme failed: ", "ErrorMsg" },
            { color, "WarningMsg" },
            { " | " .. tostring(err), "Comment" },
        }, false, {})
        return
    end

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" })
    vim.api.nvim_set_hl(0, "FloatBorder", { bg = "none" })

    if echo then
        vim.api.nvim_echo({
            { " Colorscheme: ", "Comment" },
            { color, "ModeMsg" },
        }, false, {})
    end
end

ColorMyPencils()

