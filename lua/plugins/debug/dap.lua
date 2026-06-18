-- debugger
--
return {
  "mfussenegger/nvim-dap",
  lazy = true,
  dependencies = {
    "nvim-neotest/nvim-nio",
    "rcarriga/nvim-dap-ui",
  },
  config = function()
    local dap, dapui = require "dap", require "dapui"
    dap.adapters.cppdbg = {
      id = "cppdbg",
      type = "executable",
      command = "OpenDebugAD7",
    }

    dap.configurations.c = {
      {
        name = "ESP32-S3",
        type = "cppdbg",
        request = "launch",

        program = "${workspaceFolder}/.pio/build/esp32-s3-devkitc-1/firmware.elf",
        cwd = "${workspaceFolder}",

        MIMode = "gdb",
        miDebuggerPath = "xtensa-esp32s3-elf-gdb",
        miDebuggerServerAddress = "localhost:3333",

        stopAtEntry = false,
      },
    }

    dap.configurations.cpp = dap.configurations.c
    require("dapui").setup({
      layouts = {
        {
          elements = {
            { id = "scopes",      size = 0.6 },
            { id = "breakpoints", size = 0.2 },
            { id = "watches",     size = 0.2 },
          },
          size = 50, -- width
          position = "left",
        },
        {
          elements = {
            "repl",
            "console",
          },
          size = 0.25, -- height
          position = "bottom",
        },
      },
      floating = {
        border = "none", -- can be "single", "double", "shadow", etc.
        mappings = {
          close = { "q", "<Esc>" },
        },
      }
    })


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
  end,
  keys = {
    {
      "<leader>db",
      function()
        require("dap").toggle_breakpoint()
      end,
      desc = "Toggle [B]reakpoint",
    },
    {
      "<leader>dc",
      function()
        require("dap").continue()
      end,
      desc = "[C]ontinue",
    },
    {
      "<leader>di",
      function()
        require("dap").step_into()
      end,
      desc = "Step [i]nto",
    },
    {
      "<leader>do",
      function()
        require("dap").step_out()
      end,
      desc = "Step [o]ut",
    },
    {
      '<Leader>dh',
      function()
        require('dap.ui.widgets').hover()
      end,
      desc = "Dap Hover"
    },
    {
      '<Leader>dp',
      function()
        require('dap.ui.widgets').preview()
      end,
      desc = "Dap Preview"
    },
    {
      '<Leader>?',
      function()
        require("dapui").eval(nil, { enter = true })
      end,
      desc = "Dap Preview"
    },
  },
}
