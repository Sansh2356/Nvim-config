return {
    {
        "itchyny/lightline.vim",
        lazy = false,

        config = function()
            -- Don't show the mode twice
            vim.o.showmode = false

            -- Lua function for filename
            function LightlineFilenameInLua()
                local filename = vim.fn.expand("%:t")
                if filename == "" then
                    return "[No Name]"
                end
                return filename
            end

            -- Lua function for Git branch (from gitsigns)
            function LightlineGitBranchInLua()
                return vim.b.gitsigns_head or ""
            end

            vim.g.lightline = {
                active = {
                    left = {
                        { "mode", "paste" },
                        { "gitbranch", "readonly", "filename", "modified" },
                    },
                    right = {
                        { "lineinfo" },
                        { "percent" },
                        { "fileencoding", "filetype" },
                    },
                },

                component_function = {
                    filename = "LightlineFilename",
                    gitbranch = "LightlineGitBranch",
                },
            }

            vim.cmd([[
                function! g:LightlineFilename()
                    return v:lua.LightlineFilenameInLua()
                endfunction

                function! g:LightlineGitBranch()
                    return v:lua.LightlineGitBranchInLua()
                endfunction
            ]])
        end,
    },
}
