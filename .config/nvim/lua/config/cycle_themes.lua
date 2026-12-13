local colors = vim.fn.getcompletion("", "color")

function NextColors()
    local idx = vim.fn.index(colors, vim.g.colors_name)
    ColorMyPencils(colors[(idx + 1) % #colors + 1], true)
end

function PrevColors()
    local idx = vim.fn.index(colors, vim.g.colors_name)
    ColorMyPencils(colors[(idx - 2) % #colors + 1], true)
end

vim.keymap.set("n", "<C-n>", NextColors)
vim.keymap.set("n", "<C-p>", PrevColors)

ColorMyPencils()
