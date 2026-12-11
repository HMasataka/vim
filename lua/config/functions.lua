-- Custom functions

-- Hi command
vim.api.nvim_create_user_command("Hi", function(opts)
    print("Hi " .. opts.args)
end, { nargs = 1 })

-- Get Git root directory
local function ensure_git_root()
    local cmd = "git rev-parse --show-superproject-working-tree --show-toplevel 2>/dev/null | head -1"
    local handle = io.popen(cmd)
    if handle then
        local result = handle:read("*a")
        handle:close()
        local root = vim.fn.expand(vim.trim(result))
        if vim.fn.isdirectory(root) == 1 then
            return root
        end
    end
    return ""
end

-- Copy current file path to clipboard
vim.api.nvim_create_user_command("CopyPath", function()
    local path = vim.fn.expand("%:p")
    local git_root = ensure_git_root()

    if git_root ~= "" then
        path = path:gsub("^" .. vim.pesc(git_root) .. "/", "")
    end

    vim.fn.setreg("+", path)
    print("Copied: " .. path)
end, { nargs = 0 })
