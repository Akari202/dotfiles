{
  pkgs,
  lib,
  ...
}: let
  helpers = lib.nixvim;
in {
  keymaps = [
    {
      mode = "n";
      key = "j";
      action = "gj";
    }
    {
      mode = "n";
      key = "gj";
      action = "j";
    }
    {
      mode = "n";
      key = "k";
      action = "gk";
    }
    {
      mode = "n";
      key = "gk";
      action = "k";
    }

    {
      mode = "n";
      key = "<C-d>";
      action = "<C-d>zz";
    }
    {
      mode = "n";
      key = "<C-u>";
      action = "<C-u>zz";
    }
    {
      mode = "n";
      key = "n";
      action = "nzzzv";
    }
    {
      mode = "n";
      key = "N";
      action = "Nzzzv";
    }

    {
      mode = "n";
      key = "<leader>h";
      action = "<cmd>noh<CR>";
    }
    {
      mode = "n";
      key = "<leader>bd";
      action = ":bp<bar>bd #<CR>";
    }
    {
      mode = "n";
      key = "<leader>bn";
      action = ":bn<CR>";
    }
    {
      mode = "v";
      key = "<";
      action = "<gv";
    }
    {
      mode = "v";
      key = ">";
      action = ">gv";
    }

    {
      mode = "n";
      key = "<leader>P";
      action = "<cmd>put +<CR>";
    }
    {
      mode = "n";
      key = "<leader>O";
      action = "<cmd>put! +<CR>";
    }

    {
      mode = "n";
      key = "]e";
      action = helpers.mkRaw "function() vim.diagnostic.jump({ count = 1, severity = vim.diagnostic.severity.ERROR }) end";
    }
    {
      mode = "n";
      key = "[e";
      action = helpers.mkRaw "function() vim.diagnostic.jump({ count = -1, severity = vim.diagnostic.severity.ERROR }) end";
    }
    {
      mode = "n";
      key = "<leader>f";
      action = helpers.mkRaw ''
        function()
          local MiniFiles = require("mini.files")
          if not MiniFiles.close() then
            MiniFiles.open(vim.api.nvim_buf_get_name(0), true)
          end
        end
      '';
    }
    {
      mode = "n";
      key = "<leader>r";
      action = helpers.mkRaw ''
        function()
          local MiniFiles = require("mini.files")
          if not MiniFiles.close() then
            MiniFiles.open(vim.fn.getcwd(), true)
          end
        end
      '';
    }
    {
      mode = "n";
      key = "s";
      action = helpers.mkRaw ''require("substitute").operator'';
      options = {
        noremap = true;
      };
    }
    {
      mode = "n";
      key = "ss";
      action = helpers.mkRaw ''require("substitute").line'';
      options = {
        noremap = true;
      };
    }
    {
      mode = "n";
      key = "S";
      action = helpers.mkRaw ''require("substitute").eol'';
      options = {
        noremap = true;
      };
    }
    {
      mode = "x";
      key = "s";
      action = helpers.mkRaw ''require("substitute").visual'';
      options = {
        noremap = true;
      };
    }
  ];

  autoCmd = [
    {
      event = "LspAttach";
      desc = "Set common LSP keymaps";
      callback = helpers.mkRaw ''
        function(event)
          vim.keymap.set("n", "K", vim.lsp.buf.hover, {
            buffer = event.buf,
            silent = true,
            desc = "LSP hover",
          })

          vim.keymap.set("n", "<leader>a", vim.lsp.buf.code_action, {
            buffer = event.buf,
            silent = true,
            desc = "LSP code action",
          })

          vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
            buffer = event.buf,
            silent = true,
            desc = "LSP go to definition",
          })
        end
      '';
    }
  ];
}
