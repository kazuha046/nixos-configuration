{
  programs.nvf.settings.vim = {
    binds.whichKey = {
      enable = true;

      register = {
        "<leader>f" = "+Find";
        "<leader>S" = "+Session";
        "<leader>t" = "+Terminal";
        "<leader>b" = "+Buffers";
        "<leader>l" = "+LSP";
        "<leader>g" = "+Git";
        "<leader>r" = "+Rust";
      };
    };

    keymaps = [
      {
        key = "<leader>e";
        mode = "n";
        silent = true;
        desc = "Toggle Explorer";
        action = "<cmd>Neotree toggle<cr>";
      }
      {
        key = "<leader>o";
        mode = "n";
        silent = true;
        desc = "Focus Explorer";
        action = "<cmd>Neotree focus<cr>";
      }
      {
        key = "<leader>w";
        mode = "n";
        silent = true;
        desc = "Save file";
        action = "<cmd>w<cr>";
      }
      {
        key = "<leader>q";
        mode = "n";
        silent = true;
        desc = "Quit";
        action = "<cmd>q<cr>";
      }
      {
        key = "<F7>";
        mode = [
          "n"
          "t"
        ];
        silent = true;
        desc = "Toggle Terminal";
        action = "<cmd>ToggleTerm<cr>";
      }
      {
        key = "<leader>tf";
        mode = "n";
        silent = true;
        desc = "Floating Terminal";
        action = "<cmd>ToggleTerm direction=float<cr>";
      }
      {
        key = "<leader>th";
        mode = "n";
        silent = true;
        desc = "Horizontal Terminal";
        action = "<cmd>ToggleTerm direction=horizontal<cr>";
      }
      {
        key = "<esc>";
        mode = "t";
        silent = true;
        desc = "Exit terminal insert mode";
        action = "<C-\\><C-n>";
      }
      {
        key = "<leader>ff";
        mode = "n";
        silent = true;
        desc = "Find files";
        action = "<cmd>Telescope find_files<cr>";
      }
      {
        key = "<leader>fw";
        mode = "n";
        silent = true;
        desc = "Find words (grep)";
        action = "<cmd>Telescope live_grep<cr>";
      }
      {
        key = "<leader>fb";
        mode = "n";
        silent = true;
        desc = "Find buffers";
        action = "<cmd>Telescope buffers<cr>";
      }
      {
        key = "L";
        mode = "n";
        silent = true;
        desc = "Next buffer";
        action = "<cmd>BufferLineCycleNext<cr>";
      }
      {
        key = "H";
        mode = "n";
        silent = true;
        desc = "Previous buffer";
        action = "<cmd>BufferLineCyclePrev<cr>";
      }
      {
        key = "<leader>c";
        mode = "n";
        silent = true;
        desc = "Close buffer";
        lua = true;
        action = ''
          function()
            local buf = vim.api.nvim_get_current_buf()

            if vim.api.nvim_get_option_value("modified", { buf = buf }) then
              vim.notify("Buffer has unsaved changes, save it first", vim.log.levels.WARN)
              return
            end

            local listed = {}
            for _, b in ipairs(vim.api.nvim_list_bufs()) do
              if vim.fn.buflisted(b) == 1 then
                table.insert(listed, b)
              end
            end

            -- Normal case: just delete this buffer.
            if #listed > 1 then
              vim.cmd("bdelete")
              return
            end

            -- Last listed buffer: replace it with an unlisted scratch buffer
            -- so Neovim does not exit when the empty buffer is closed.
            local scratch = vim.api.nvim_create_buf(false, true)
            vim.api.nvim_set_option_value("buftype", "nofile", { buf = scratch })
            vim.api.nvim_set_option_value("bufhidden", "hide", { buf = scratch })
            vim.api.nvim_win_set_buf(0, scratch)
            vim.api.nvim_buf_delete(buf, { force = true })
          end
        '';
      }
      {
        key = "<leader>la";
        mode = "n";
        silent = true;
        desc = "Code Action";
        action = "<cmd>lua vim.lsp.buf.code_action()<cr>";
      }
      {
        key = "<leader>lr";
        mode = "n";
        silent = true;
        desc = "Rename symbol";
        action = "<cmd>lua vim.lsp.buf.rename()<cr>";
      }
      {
        key = "<leader>ld";
        mode = "n";
        silent = true;
        desc = "Line diagnostics";
        action = "<cmd>lua vim.diagnostic.open_float()<cr>";
      }
      {
        key = "<leader>Ss";
        mode = "n";
        silent = true;
        desc = "Restore session (cwd)";
        action = ''<cmd>lua require("persistence").load()<cr>'';
      }
      {
        key = "<leader>Sl";
        mode = "n";
        silent = true;
        desc = "Restore last session";
        action = ''<cmd>lua require("persistence").load({ last = true })<cr>'';
      }
      {
        key = "<leader>Sd";
        mode = "n";
        silent = true;
        desc = "Don't save current session";
        action = ''<cmd>lua require("persistence").stop()<cr>'';
      }

      # --- LSP navigation aliases (nvf already has <leader>l* variants) ---
      {
        key = "gd";
        mode = "n";
        silent = true;
        desc = "Go to definition [LSP]";
        action = "<cmd>lua vim.lsp.buf.definition()<cr>";
      }
      {
        key = "gD";
        mode = "n";
        silent = true;
        desc = "Go to declaration [LSP]";
        action = "<cmd>lua vim.lsp.buf.declaration()<cr>";
      }
      {
        key = "gr";
        mode = "n";
        silent = true;
        desc = "References [LSP]";
        action = "<cmd>lua vim.lsp.buf.references()<cr>";
      }
      {
        key = "gi";
        mode = "n";
        silent = true;
        desc = "Implementations [LSP]";
        action = "<cmd>lua vim.lsp.buf.implementation()<cr>";
      }
      {
        key = "K";
        mode = "n";
        silent = true;
        desc = "Hover [LSP]";
        action = "<cmd>lua vim.lsp.buf.hover()<cr>";
      }
      {
        key = "]d";
        mode = "n";
        silent = true;
        desc = "Next diagnostic";
        action = "<cmd>lua vim.diagnostic.goto_next()<cr>";
      }
      {
        key = "[d";
        mode = "n";
        silent = true;
        desc = "Previous diagnostic";
        action = "<cmd>lua vim.diagnostic.goto_prev()<cr>";
      }

      # --- Telescope extras ---
      {
        key = "<leader>fr";
        mode = "n";
        silent = true;
        desc = "Recent files";
        action = "<cmd>Telescope oldfiles<cr>";
      }
      {
        key = "<leader>fg";
        mode = "n";
        silent = true;
        desc = "Git files";
        action = "<cmd>Telescope git_files<cr>";
      }
      {
        key = "<leader>fs";
        mode = "n";
        silent = true;
        desc = "Document symbols";
        action = "<cmd>Telescope lsp_document_symbols<cr>";
      }
      {
        key = "<leader>fd";
        mode = "n";
        silent = true;
        desc = "Workspace diagnostics";
        action = "<cmd>Telescope diagnostics<cr>";
      }
      {
        key = "<leader>f/";
        mode = "n";
        silent = true;
        desc = "Search in current buffer";
        action = "<cmd>Telescope current_buffer_fuzzy_find<cr>";
      }
      {
        key = "<leader>fR";
        mode = "n";
        silent = true;
        desc = "Resume Telescope";
        action = "<cmd>Telescope resume<cr>";
      }

      # --- Git / gitsigns ---
      {
        key = "]h";
        mode = "n";
        silent = true;
        desc = "Next git hunk";
        action = "<cmd>Gitsigns next_hunk<cr>";
      }
      {
        key = "[h";
        mode = "n";
        silent = true;
        desc = "Previous git hunk";
        action = "<cmd>Gitsigns prev_hunk<cr>";
      }
      {
        key = "<leader>gb";
        mode = "n";
        silent = true;
        desc = "Git blame line";
        action = "<cmd>Gitsigns blame_line<cr>";
      }
      {
        key = "<leader>gB";
        mode = "n";
        silent = true;
        desc = "Toggle line blame";
        action = "<cmd>Gitsigns toggle_line_blame<cr>";
      }
      {
        key = "<leader>gs";
        mode = "n";
        silent = true;
        desc = "Git status";
        action = "<cmd>Telescope git_status<cr>";
      }
      {
        key = "<leader>gc";
        mode = "n";
        silent = true;
        desc = "Git commits";
        action = "<cmd>Telescope git_commits<cr>";
      }
      {
        key = "<leader>gD";
        mode = "n";
        silent = true;
        desc = "Git diff this";
        action = "<cmd>Gitsigns diffthis<cr>";
      }
      {
        key = "<leader>ga";
        mode = "n";
        silent = true;
        desc = "Stage hunk";
        action = "<cmd>Gitsigns stage_hunk<cr>";
      }
      {
        key = "<leader>gR";
        mode = "n";
        silent = true;
        desc = "Reset hunk";
        action = "<cmd>Gitsigns reset_hunk<cr>";
      }

      # --- Splits / windows ---
      {
        key = "<C-h>";
        mode = "n";
        silent = true;
        desc = "Focus left window";
        action = "<cmd>wincmd h<cr>";
      }
      {
        key = "<C-j>";
        mode = "n";
        silent = true;
        desc = "Focus bottom window";
        action = "<cmd>wincmd j<cr>";
      }
      {
        key = "<C-k>";
        mode = "n";
        silent = true;
        desc = "Focus top window";
        action = "<cmd>wincmd k<cr>";
      }
      {
        key = "<C-l>";
        mode = "n";
        silent = true;
        desc = "Focus right window";
        action = "<cmd>wincmd l<cr>";
      }
      {
        key = "<leader>|";
        mode = "n";
        silent = true;
        desc = "Vertical split";
        action = "<cmd>vsplit<cr>";
      }
      {
        key = "<leader>-";
        mode = "n";
        silent = true;
        desc = "Horizontal split";
        action = "<cmd>split<cr>";
      }

      # --- Rust helpers ---
      {
        key = "<leader>rc";
        mode = "n";
        silent = true;
        desc = "Crates";
        lua = true;
        action = ''
          function()
            local ok, crates = pcall(require, "crates")
            if ok then
              crates.show()
            else
              vim.notify("crates.nvim is not available here", vim.log.levels.WARN)
            end
          end
        '';
      }
      {
        key = "<leader>rC";
        mode = "n";
        silent = true;
        desc = "Reload Cargo workspace";
        action = "<cmd>LspCargoReload<cr>";
      }

      # --- Editing / visual helpers ---
      {
        key = "<leader>y";
        mode = [
          "n"
          "x"
        ];
        silent = true;
        desc = "Copy to system clipboard";
        action = ''"+y'';
      }
      {
        key = "J";
        mode = "x";
        silent = true;
        desc = "Move selection down";
        lua = true;
        action = ''
          function()
            vim.cmd("'<,'>move '>+1")
            vim.cmd("normal! gv=gv")
          end
        '';
      }
      {
        key = "K";
        mode = "x";
        silent = true;
        desc = "Move selection up";
        lua = true;
        action = ''
          function()
            vim.cmd("'<,'>move '<-2")
            vim.cmd("normal! gv=gv")
          end
        '';
      }
      {
        key = "<";
        mode = "x";
        silent = true;
        desc = "Unindent and keep selection";
        action = "<gv";
      }
      {
        key = ">";
        mode = "x";
        silent = true;
        desc = "Indent and keep selection";
        action = ">gv";
      }
      {
        key = "<leader>lf";
        mode = "x";
        silent = true;
        desc = "Format selection [LSP]";
        action = "<cmd>lua vim.lsp.buf.format()<cr>";
      }
    ];
  };
}
