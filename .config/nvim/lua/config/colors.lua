function ColorMyPencils(color)
	-- color = color or "molokayo"
	color = color or "gruvbox"
	-- color = color or "onehalfdark"

    local ok, err = pcall(vim.cmd.colorscheme, color)

    if not ok then
        vim.api.nvim_echo({
            { " Colorscheme failed: ", "ErrorMsg" },
            { color, "WarningMsg" },
            { " | " .. tostring(err), "Comment" },
        }, false, {})
        return
    end

    -- Make all backgrounds transparent
    for _, group in ipairs(vim.fn.getcompletion("@", "highlight")) do
        local hl = vim.api.nvim_get_hl(0, { name = group })

        if hl.bg then
            hl.bg = "NONE"
            vim.api.nvim_set_hl(0, group, hl)
        end
    end

    vim.api.nvim_echo({
        { " Colorscheme: ", "Comment" },
        { color, "ModeMsg" },
    }, false, {})
end

ColorMyPencils()
