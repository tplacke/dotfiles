local function shorter_name(filename)
   return filename:gsub(os.getenv("HOME"), "~"):gsub("/bin/python", "")
end

require('venv-selector').setup({
  ft = "python", -- Load when opening Python files
  opts = {
    options = {
      -- If you put the callback here as a global option, its used for all searches (including the default ones by the plugin)
      on_telescope_result_callback = shorter_name
    },
    search = {
      my_project_venvs = {
        command = "fd '/bin/python$' ~/ --full-path --color never",
        type = 'anaconda',
        on_telescope_result_callback = shorter_name
      },
    },
  },
})
