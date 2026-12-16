{ pkgs, ... }:

{
  programs.nvf.settings.vim = {
    treesitter.enable = true;
    telescope.enable = true;

    visuals = {
      nvim-web-devicons.enable = true;
      indent-blankline.enable = true;
    };

    ui.borders = {
      enable = true;
      globalStyle = "rounded";
    };

    utility.surround = {
      enable = true;
      useVendoredKeybindings = false;
    };

    comments.comment-nvim = {
      enable = true;
      setupOpts.mappings.basic = true;
    };

    filetree.neo-tree = {
      enable = true;

      setupOpts = {
        close_if_last_window = true;
        enable_git_status = true;
        enable_diagnostics = true;

        filesystem = {
          follow_current_file.enabled = true;
          hijack_netrw_behavior = "open_current";
          use_libuv_file_watcher = true;
        };

        window = {
          width = 32;
        };
      };
    };

    autopairs.nvim-autopairs = {
      enable = true;

      setupOpts = {
        check_ts = true;
        disable_filetype = [
          "TelescopePrompt"
          "vim"
          "neo-tree"
        ];
      };
    };

    autocomplete.nvim-cmp = {
      enable = true;

      mappings = {
        confirm = "<CR>";
        next = "<Tab>";
        previous = "<S-Tab>";
        close = "<C-e>";
        scrollDocsDown = "<C-f>";
        scrollDocsUp = "<C-d>";
        complete = "<C-Space>";
      };
    };

    snippets.luasnip.enable = true;

    git.gitsigns = {
      enable = true;
      setupOpts.current_line_blame = false;
    };

    statusline.lualine = {
      enable = true;

      setupOpts = {
        options = {
          theme = "auto";

          icons_enabled = true;
          globalstatus = true;
          always_divide_middle = true;

          section_separators = {
            left = "";
            right = "";
          };

          component_separators = {
            left = "";
            right = "";
          };

          disabled_filetypes = {
            statusline = [
              "alpha"
              "dashboard"
              "neo-tree"
            ];
          };
        };

        sections = {
          lualine_a = [
            {
              name = "mode";
              separator.left = "";

              padding = {
                left = 1;
                right = 1;
              };
            }
          ];

          lualine_b = [
            "branch"
            "diff"
          ];

          lualine_c = [
            {
              name = "diagnostics";
              extra.sources = [ "nvim_lsp" ];
            }
            {
              name = "filename";

              extra = {
                path = 1;

                symbols = {
                  modified = " ●";
                  readonly = " ";
                  unnamed = "[No Name]";
                };
              };
            }
          ];

          lualine_x = [ "filetype" ];
          lualine_y = [ "progress" ];

          lualine_z = [
            {
              name = "location";
              separator.right = "";

              padding = {
                left = 1;
                right = 1;
              };
            }
          ];
        };

        inactive_sections = {
          lualine_a = [ ];
          lualine_b = [ ];
          lualine_c = [ "filename" ];
          lualine_x = [ "location" ];
          lualine_y = [ ];
          lualine_z = [ ];
        };
      };
    };

    tabline.nvimBufferline = {
      enable = true;

      setupOpts = {
        options = {
          mode = "buffers";

          numbers = "none";
          diagnostics = "nvim_lsp";
          separator_style = "slant";

          show_buffer_close_icons = false;
          show_close_icon = false;

          always_show_bufferline = true;

          offsets = [
            {
              filetype = "neo-tree";
              text = "Explorer";
              highlight = "Directory";
              separator = true;
            }
          ];
        };
      };
    };

    extraPlugins = {
      base16.package = pkgs.vimPlugins.base16-nvim;
      friendly-snippets.package = pkgs.vimPlugins.friendly-snippets;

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
            shade_terminals = false,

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

    luaConfigRC.completion-ui = ''
      vim.opt.completeopt = { "menu", "menuone", "noselect" }

      local ok_ls, _ = pcall(require, "luasnip")

      if ok_ls then
        pcall(function()
          require("luasnip.loaders.from_vscode").lazy_load()
        end)
      end
    '';
  };
}
