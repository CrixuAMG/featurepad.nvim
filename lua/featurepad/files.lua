local M = {}

local config = require("featurepad.config")
local templates = require("featurepad.templates")

local function resolve_dir()
    local cfg = config.load()
    return vim.fn.expand(cfg.target_dir or cfg.base_dir)
end

local function slugify(text)
    return text:lower():gsub("[^%w%s-]", ""):gsub("%s+", "-")
end

function M.new(title)
    local cfg = config.load()
    local template_name = cfg.default_template or "default"
    local template = templates.load(template_name)
    local content = templates.render(template, {
        title = title,
        date = os.date("%Y-%m-%d"),
    })
    local path = M.create(title, content)
    if not path then return end
    M.open(path)
    vim.notify("Created: " .. vim.fn.fnamemodify(path, ":t"), vim.log.levels.INFO)
end

function M.create(title, content)
    local dir = resolve_dir()

    if vim.fn.mkdir(dir, "p") == 0 and vim.fn.isdirectory(dir) == 0 then
        vim.notify("featurepad: failed to create directory: " .. dir, vim.log.levels.ERROR)
        return nil
    end

    local date = os.date("%Y-%m-%d")
    local filename = string.format("%s-%s.md", date, slugify(title))
    local path = dir .. "/" .. filename

    if vim.fn.writefile(vim.split(content, "\n"), path) ~= 0 then
        vim.notify("featurepad: failed to write file: " .. path, vim.log.levels.ERROR)
        return nil
    end

    return path
end

function M.list()
    local dir = resolve_dir()
    return vim.fn.globpath(dir, "*.md", false, true)
end

function M.open(path, how)
    how = how or "edit"
    vim.cmd(how .. " " .. vim.fn.fnameescape(path))
end

return M
