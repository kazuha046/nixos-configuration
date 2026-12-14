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

        expandtab = true;
        number = true;
        termguicolors = true;
        cursorline = true;

        signcolumn = "yes";

        fillchars = {
          eob = " ";
        };

        relativenumber = false;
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
