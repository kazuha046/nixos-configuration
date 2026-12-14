{ inputs, ... }:

{
  imports = [
    inputs.nvf.homeModules.default
  ];

  programs.nvf = {
    enable = true;

    settings.vim = {
      viAlias = true;
      vimAlias = true;

      globals = {
        mapleader = " ";
        maplocalleader = " ";
      };

      options = {
        tabstop = 4;
        shiftwidth = 4;
        softtabstop = 4;
        expandtab = true;
        smartindent = true;

        number = true;
        relativenumber = false;
        cursorline = true;
        termguicolors = true;
        signcolumn = "yes";
        wrap = false;
        scrolloff = 8;
        sidescrolloff = 8;

        splitbelow = true;
        splitright = true;

        ignorecase = true;
        smartcase = true;

        updatetime = 250;
        timeoutlen = 300;

        undofile = true;
        swapfile = false;
        clipboard = "unnamedplus";
        mouse = "a";

        guifont = "JetBrainsMono Nerd Font:h14";

        fillchars = {
          eob = " ";
        };
      };

      lsp = {
        enable = true;
        formatOnSave = true;
        inlayHints.enable = true;
      };

      languages = {
        enableTreesitter = true;
        enableFormat = true;
        enableExtraDiagnostics = true;

        rust = {
          enable = true;
          dap.enable = true;

          extensions = {
            crates-nvim.enable = true;
          };
        };
      };
    };
  };
}
