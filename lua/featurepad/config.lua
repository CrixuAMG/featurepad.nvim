local M = {}

M.defaults = {
    base_dir = vim.fn.expand("~/features"),
    default_template = "default",
}

function M.load()
    local cfg = vim.deepcopy(M.defaults)

    local project_cfg = vim.fn.getcwd() .. "/.nvim/featurepad.lua"
    if vim.fn.filereadable(project_cfg) == 1 then
        local ok, project = pcall(dofile, project_cfg)
        if ok and type(project) == "table" then
            cfg = vim.tbl_extend("force", cfg, project)
        end
    end

    return cfg
end

return M
