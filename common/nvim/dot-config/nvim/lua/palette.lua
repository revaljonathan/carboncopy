local M = {}

M.generated_path = vim.fn.expand("~/.cache/colagen/nvim.lua")

--- Load the colagen-generated palette if available, falling back to carboncopy.
--- Missing keys in the generated table also fall back to carboncopy defaults.
function M.load()
    local cc_ok, fallback = pcall(require, "carboncopy")
    if not cc_ok or type(fallback) ~= "table" then
        fallback = {}
    end

    local chunk = loadfile(M.generated_path)
    if chunk then
        local ok, generated = pcall(chunk)
        if ok and type(generated) == "table" then
            return vim.tbl_extend("force", fallback, generated)
        end
    end

    return fallback
end

return M
