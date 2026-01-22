local M = {}

local function template_dir()
    return vim.fn.stdpath("config") .. "/featurepad/templates/"
end

function M.load(name)
    local path = template_dir() .. name .. ".md"

    if vim.fn.filereadable(path) == 0 then
        return "# {{title}}\n"
    end

    return table.concat(vim.fn.readfile(path), "\n")
end

function M.render(template, vars)
    for key, value in pairs(vars) do
        template = template:gsub("{{" .. key .. "}}", value)
    end
    return template
end

return M
