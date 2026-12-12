function ColorMyPencils(color)
    color = color or "molokayo"

    local ok, err = pcall(vim.cmd.colorscheme, color)

    if not ok then
        vim.notify("Colorscheme failed: " .. color, vim.log.levels.WARN)
        return
    end

    vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
    vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
end

local colors = vim.fn.getcompletion("", "color")

function NextColors()
    local idx = vim.fn.index(colors, vim.g.colors_name)
    ColorMyPencils(colors[(idx + 1) % #colors + 1])
end

function PrevColors()
    local idx = vim.fn.index(colors, vim.g.colors_name)
    ColorMyPencils(colors[(idx - 2) % #colors + 1])
end

vim.keymap.set("n", "<C-n>", NextColors)
vim.keymap.set("n", "<C-p>", PrevColors)

ColorMyPencils()
