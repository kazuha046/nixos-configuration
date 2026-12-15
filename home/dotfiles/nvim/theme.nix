{
  programs.nvf.settings.vim.luaConfigRC.noctalia-theme = ''
    vim.opt.rtp:append(vim.fn.expand("~/.config/nvim"))

    local function load_theme()
      package.loaded["matugen"] = nil

      local ok, matugen = pcall(require, "matugen")

      if ok and type(matugen.setup) == "function" then
        local setup_ok, err = pcall(matugen.setup)
        if not setup_ok then
          vim.notify("matugen theme failed: " .. tostring(err), vim.log.levels.WARN)
          vim.cmd.colorscheme("habamax")
        end
      else
        vim.cmd.colorscheme("habamax")
      end
    end

    load_theme()

    vim.api.nvim_create_autocmd("Signal", {
      pattern = "SIGUSR1",
      callback = load_theme,
    })
  '';
}
