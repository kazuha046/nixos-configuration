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

        scrolloff = 8;
        sidescrolloff = 8;

        expandtab = true;
        smartindent = true;
        number = true;
        cursorline = true;
        termguicolors = true;
        splitbelow = true;
        splitright = true;
        ignorecase = true;
        smartcase = true;
        undofile = true;

        swapfile = false;
        relativenumber = false;
        wrap = false;

        updatetime = 250;
        timeoutlen = 300;

        clipboard = "unnamedplus";
        mouse = "a";
        signcolumn = "yes";
        guifont = "JetBrainsMono Nerd Font:h14";

        fillchars = {
          eob = " ";
        };
      };

      diagnostics = {
        enable = true;

        config = {
          underline = true;

          virtual_text = {
            spacing = 2;
            prefix = "●";
          };

          signs = true;
          severity_sort = true;
          update_in_insert = true;

          float = {
            border = "rounded";
            source = "if_many";
          };
        };
      };

      lsp = {
        enable = true;

        formatOnSave = true;
        inlayHints.enable = true;

        servers.rust-analyzer.settings = {
          "rust-analyzer" = {
            cargo.features = "all";
            check.command = "clippy";

            checkOnSave = true;
            procMacro.enable = true;
            diagnostics.enable = true;
          };
        };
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
