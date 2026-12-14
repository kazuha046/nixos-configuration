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
        action = "<cmd>bdelete<cr>";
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
    ];
  };
}
