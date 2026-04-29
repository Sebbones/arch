return {
    "mfussenegger/nvim-dap",
    dependencies = {
        "rcarriga/nvim-dap-ui", -- UI for debugging
        "nvim-neotest/nvim-nio",
        "jay-babu/mason-nvim-dap.nvim", -- Mason integration for nvim-dap
        "williamboman/mason.nvim"
    },
    config = function ()
        require("dapui").setup()
        require("mason").setup()
        require("mason-nvim-dap").setup({
            ensure_installed = { "cpptools" }
        })
    end
}
