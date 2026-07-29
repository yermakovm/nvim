-- debugger
--
local function rebuild_project(co, path)
  local spinner = require("easy-dotnet.ui-modules.spinner").new()
  spinner:start_spinner "Building"
  vim.fn.jobstart(string.format("dotnet build %s", path), {
    on_exit = function(_, return_code)
      if return_code == 0 then
        spinner:stop_spinner "Built successfully"
      else
        spinner:stop_spinner("Build failed with exit code " .. return_code, vim.log.levels.ERROR)
        error "Build failed"
      end
      coroutine.resume(co)
    end,
  })
  coroutine.yield()
end

return {
  "mfussenegger/nvim-dap",
  lazy = true,
  dependencies = {
    "nvim-neotest/nvim-nio",
    "rcarriga/nvim-dap-ui",
  },
  config = function()
    local profile = require("config.profile")

    -- Always load dap and dapui
    local dap, dapui = require "dap", require "dapui"

    if profile.features.dotnet then
      require("easy-dotnet.netcoredbg").register_dap_variables_viewer() -- special variables viewer specific for .NET

      local dotnet = require("easy-dotnet")
      local debug_dll = nil

      local function ensure_dll()
        if debug_dll ~= nil then
          return debug_dll
        end
        local dll = dotnet.get_debug_dll(true)
        debug_dll = dll
        return dll
      end

      for _, value in ipairs({ "cs", "fsharp" }) do
        dap.configurations[value] = {
          {
            type = "coreclr",
            name = "Program",
            request = "launch",
            env = function()
              local dll = ensure_dll()
              local vars = dotnet.get_environment_variables(dll.project_name, dll.relative_project_path)
              return vars or nil
            end,
            program = function()
              local dll = ensure_dll()
              local co = coroutine.running()
              rebuild_project(co, dll.project_path)
              return dll.relative_dll_path
            end,
            cwd = function()
              local dll = ensure_dll()
              return dll.relative_project_path
            end
          },
          {
            type = "coreclr",
            name = "Test",
            request = "attach",
            processId = function()
              local res = require("easy-dotnet").experimental.start_debugging_test_project()
              return res.process_id
            end
          }
        }
      end

      coroutine.resume(coroutine.create(function()
        local sln_parse = require("easy-dotnet.parsers.sln-parse")
        local debug = require("easy-dotnet.debugger")
        local polyfills = require("easy-dotnet.polyfills")

        local sln_file = sln_parse.find_solution_file()
        local cs_configs = {}

        if sln_file ~= nil then
          local projects = sln_parse.get_projects_and_frameworks_flattened_from_sln(sln_file, function(project)
            return project.runnable
          end)

          for _, project in pairs(projects) do
            local project_dll = project.get_dll_path()
            local project_profiles = debug.get_launch_profiles(vim.fs.dirname(project.path))

            if project_profiles ~= nil then
              local profile_names = polyfills.tbl_keys(project_profiles)
              for _, profile_name in pairs(profile_names) do
                local config_cs = {
                  type = "coreclr",
                  name = project.name .. " - " .. profile_name,
                  request = "launch",
                  env = function()
                    local project_profile = project_profiles[profile_name]
                    project_profile.environmentVariables["ASPNETCORE_URLS"] = project_profile
                        .applicationUrl
                    return project_profile.environmentVariables
                  end,
                  program = function()
                    local co = coroutine.running()
                    rebuild_project(co, project.path)
                    return project_dll
                  end,
                  cwd = vim.fs.dirname(project.path),
                }

                table.insert(cs_configs, config_cs)
              end
            end
          end
        end

        dap.configurations.cs = cs_configs
      end))

      -- Reset debug_dll after each terminated session
      dap.listeners.before['event_terminated']['easy-dotnet'] = function()
        debug_dll = nil
      end

      dap.adapters.coreclr = {
        type = "executable",
        command = vim.fn.exepath("netcoredbg"),
        args = { "--interpreter=vscode" },
        options = { detached = false },
      }
    end

    -- Always available: C/C++ ESP32 debugging
    dap.configurations.c = {
      {
        program = "${workspaceFolder}/.pio/build/esp32dev/firmware.elf",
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
