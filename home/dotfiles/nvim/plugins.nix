{ pkgs, ... }:

{
  programs.nvf.settings.vim = {
    treesitter.enable = true;
    telescope.enable = true;

    visuals.nvim-web-devicons.enable = true;
    filetree.neo-tree.enable = true;
    autocomplete.nvim-cmp.enable = true;
    git.gitsigns.enable = true;

    statusline.lualine = {
      enable = true;

      setupOpts = {
        options = {
          section_separators = {
            left = "";
            right = "";
          };

          component_separators = {
            left = "│";
            right = "│";
          };

          globalstatus = true;
        };

        sections = {
          lualine_a = [ "mode" ];
          lualine_b = [ "filename" ];
          lualine_c = [ "diagnostics" ];
          lualine_x = [ "filetype" ];
          lualine_y = [ "progress" ];
          lualine_z = [ "location" ];
        };
      };
    };

    tabline.nvimBufferline = {
      enable = true;

      setupOpts = {
        options = {
          numbers = "ordinal";
          show_buffer_close_icons = false;
        };
      };
    };

    extraPlugins = {
      base16.package = pkgs.vimPlugins.base16-nvim;

      persistence = {
        package = pkgs.vimPlugins.persistence-nvim;

        setup = ''
          require("persistence").setup({
            dir = vim.fn.stdpath("state") .. "/sessions/",
            options = { "buffers", "curdir", "tabpages", "winsize" },
          })
        '';
      };

      toggleterm = {
        package = pkgs.vimPlugins.toggleterm-nvim;

        setup = ''
          require("toggleterm").setup({
            size = 14,

            open_mapping = [[<F7>]],
            direction = "float",

            float_opts = {
              border = "curved",
            },
          })
        '';
      };
    };

    luaConfigRC.no-number-in-neotree = ''
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "neo-tree",

        callback = function()
          vim.opt_local.number = false
          vim.opt_local.relativenumber = false
          vim.opt_local.signcolumn = "no"
        end,
      })
    '';
  };
}
