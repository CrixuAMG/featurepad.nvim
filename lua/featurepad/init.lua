local M = {}

function M.setup(opts)
    if opts then
        require("featurepad.config").defaults =
            vim.tbl_extend("force", require("featurepad.config").defaults, opts)
    end
end

return M
