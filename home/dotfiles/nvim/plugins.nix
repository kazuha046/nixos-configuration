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

    dashboard.alpha = {
      enable = true;
      theme = "dashboard";
    };

    # Customize alpha in the plugin's own config hook: this runs after the
    # plugin is loaded but before nvf calls require("alpha").setup(...).
    lazy.plugins.alpha-nvim.beforeSetup = ''
      local dashboard = require("alpha.themes.dashboard")

      dashboard.section.header.val = { "KAZUHA046'S NVIM" }
      dashboard.section.header.opts.hl = "Type"
      dashboard.section.header.opts.position = "center"

      local subtitle = {
        type = "text",
        val = { "CONFIGUARATION" },
        opts = { position = "center", hl = "Keyword" },
      }

      dashboard.section.buttons.val = {
        dashboard.button("f", "  Find file", "<cmd>Telescope find_files<cr>"),
        dashboard.button("n", "  New file", "<cmd>ene | startinsert<cr>"),
        dashboard.button("r", "󰈞  Recent files", "<cmd>Telescope oldfiles<cr>"),
        dashboard.button("g", "󰈬  Find word", "<cmd>Telescope live_grep<cr>"),
        dashboard.button("c", "  NixOS config", "<cmd>cd /etc/nixos | e .<cr>"),
        dashboard.button("q", "  Quit", "<cmd>qa<cr>"),
      }

      dashboard.config.layout = {
        { type = "padding", val = 8 },
        dashboard.section.header,
        { type = "padding", val = 1 },
        subtitle,
        { type = "padding", val = 2 },
        dashboard.section.buttons,
        { type = "padding", val = 1 },
        dashboard.section.footer,
      }

      -- Neovim starts with an empty unnamed buffer when no file is passed.
      -- Once the dashboard is displayed, wipe that buffer so it does not
      -- linger as an empty tab in bufferline.
      vim.api.nvim_create_autocmd("FileType", {
        pattern = "alpha",
        once = true,
        callback = function()
          vim.defer_fn(function()
            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
              if vim.api.nvim_buf_is_valid(buf) and buf ~= vim.api.nvim_get_current_buf() then
                local lines = vim.api.nvim_buf_get_lines(buf, 0, 2, false)
                if vim.bo[buf].buftype == ""
                  and vim.bo[buf].filetype == ""
                  and #lines <= 1
                  and (lines[1] == nil or lines[1] == "") then
                  vim.api.nvim_buf_delete(buf, { force = true })
                end
              end
            end
          end, 50)
        end,
      })
    '';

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

    # Also auto-close angle brackets (< -> <>) like an IDE, while keeping
    # comparison operators such as `a < b` and `a <= b` untouched.
    lazy.plugins.nvim-autopairs.after = ''
      local Rule = require("nvim-autopairs.rule")
      local npairs = require("nvim-autopairs")

      npairs.add_rules({
        Rule("<", ">")
          :with_pair(function(opts)
            local line = opts.line or ""
            local col = opts.col or 1
            local before = line:sub(1, col - 1)
            local after = line:sub(col)

            -- Do not pair <= or comparisons with spaces before <.
            if after:match("^%s*=") then
              return false
            end

            local trimmed = before:match("^(.-)%s*$")
            if trimmed ~= before then
              local prev = trimmed:sub(-1)
              if prev:match("[%w%)%]]") then
                return false
              end
            end

            return true
          end)
          :with_move(function(opts)
            return opts.next_char == ">"
          end),
      })
    '';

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
            need = 1,
            branch = true,
          })

          -- neo-tree buffers are listed buffers, so mksession saves them and
          -- a restored session leaves a stale "neo-tree ... [n]" buffer behind.
          -- The next Neotree toggle then dies with E95 (buffer name exists).
          local function wipe_neotree_buffers()
            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
              local ok_name, name = pcall(vim.fn.bufname, buf)
              local ok_ft, ft = pcall(vim.api.nvim_buf_get_option, buf, "filetype")
              local is_neotree =
                (ok_name and name:match("neo%-tree") ~= nil)
                or (ok_ft and ft == "neo-tree")
              if is_neotree then
                pcall(vim.api.nvim_buf_delete, buf, { force = true })
              end
            end
          end

          vim.api.nvim_create_autocmd("User", {
            pattern = "PersistenceSavePre",
            callback = wipe_neotree_buffers,
          })
          vim.api.nvim_create_autocmd("User", {
            pattern = "PersistenceLoadPre",
            callback = wipe_neotree_buffers,
          })
          vim.api.nvim_create_autocmd("User", {
            pattern = "PersistenceLoadPost",
            callback = function()
              vim.defer_fn(wipe_neotree_buffers, 100)
            end,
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
