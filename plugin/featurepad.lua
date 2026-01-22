vim.api.nvim_create_user_command("FeatureNew", function(opts)
    local title = opts.args ~= "" and opts.args or "new-feature"
    require("featurepad.files").new(title)
end, { nargs = "*" })

vim.api.nvim_create_user_command("FeatureList", function()
    require("featurepad.ui").open_list()
end, {})
