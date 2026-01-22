local M = {}
local files = require("featurepad.files")

local function open_file(path, cmd)
    vim.cmd("close")
    vim.cmd(cmd .. " " .. vim.fn.fnameescape(path))
end

function M.open_list()
    local items = files.list()

    vim.cmd("botright new")
    local buf = vim.api.nvim_get_current_buf()

    vim.api.nvim_buf_set_name(buf, "featurepad://list")
    vim.bo[buf].buftype = "nofile"
    vim.bo[buf].bufhidden = "wipe"
    vim.bo[buf].swapfile = false
    vim.bo[buf].filetype = "featurepad"

    if vim.tbl_isempty(items) then
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, { "  (no features yet — press n to create one)" })
    else
        -- Show only filenames but keep full paths for opening
        local labels = vim.tbl_map(function(p)
            return vim.fn.fnamemodify(p, ":t")
        end, items)
        vim.api.nvim_buf_set_lines(buf, 0, -1, false, labels)
    end

    vim.bo[buf].modifiable = false

    local function map(lhs, rhs)
        vim.keymap.set("n", lhs, rhs, { buffer = buf, nowait = true, silent = true })
    end

    local function current_path()
        local lnum = vim.api.nvim_win_get_cursor(0)[1]
        return items[lnum]
    end

    map("<CR>", function()
        local path = current_path()
        if path then open_file(path, "edit") end
    end)

    map("<C-v>", function()
        local path = current_path()
        if path then open_file(path, "vsplit") end
    end)

    map("<C-x>", function()
        local path = current_path()
        if path then open_file(path, "split") end
    end)

    map("<C-t>", function()
        local path = current_path()
        if path then open_file(path, "tabedit") end
    end)

    map("n", function()
        vim.cmd("close")
        vim.ui.input({ prompt = "Feature title: " }, function(title)
            if title and title ~= "" then
                files.new(title)
            end
        end)
    end)

    map("q", function()
        vim.cmd("close")
    end)
end

return M
