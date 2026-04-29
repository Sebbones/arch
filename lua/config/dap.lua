local dap = require("dap")

dap.adapters.cppdbg = {
    id = "cppdbg",
    type = "executable",
    command = vim.fn.stdpath('data') .. '/mason/bin/OpenDebugAD7',
}

local function load_project_dap()
    local dap_config = vim.fn.getcwd() .. "/.nvim/dap.lua"
    if vim.fn.filereadable(dap_config) == 1 then
        dofile(dap_config)
    end
end

-- Load on startup
load_project_dap()

-- Reload on directory change
vim.api.nvim_create_autocmd("DirChanged", {
    pattern = "*",
    callback = function()
        load_project_dap()
    end,
})

local dapui = require("dapui")
dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end
