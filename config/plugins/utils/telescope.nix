{ pkgs, ... }:
{
  extraPlugins = [ pkgs.vimPlugins.telescope-hierarchy-nvim ];

  plugins.telescope = {
    enable = true;
    enabledExtensions = [ "hierarchy" ];
    extensions = {
      file-browser = {
        enable = true;
      };
      fzf-native = {
        enable = true;
      };
    };
    settings = {
      defaults = {
        layout_config = {
          horizontal = {
            prompt_position = "top";
          };
        };
        sorting_strategy = "ascending";
      };
      extensions.hierarchy = {
        initial_multi_expand = false;
        multi_depth = 5;
        layout_strategy = "horizontal";
      };
    };
    keymaps = {
      "<leader>so" = {
        action = "vim_options";
        options = {
          desc = "Options";
        };
      };
    };
  };
  keymaps = [
    {
      mode = "n";
      key = "<leader>ci";
      action = "<cmd>Telescope hierarchy incoming_calls<cr>";
      options = {
        desc = "Incoming call hierarchy";
      };
    }
    {
      mode = "n";
      key = "<leader>co";
      action = "<cmd>Telescope hierarchy outgoing_calls<cr>";
      options = {
        desc = "Outgoing call hierarchy";
      };
    }
    {
      mode = "n";
      key = "<leader>sd";
      action = "<cmd>Telescope diagnostics bufnr=0<cr>";
      options = {
        desc = "Document diagnostics";
      };
    }
    {
      mode = "n";
      key = "<leader>fe";
      action = "<cmd>Telescope file_browser<cr>";
      options = {
        desc = "File browser";
      };
    }
    {
      mode = "n";
      key = "<leader>fE";
      action = "<cmd>Telescope file_browser path=%:p:h select_buffer=true<cr>";
      options = {
        desc = "File browser";
      };
    }
  ];
  extraConfigLua = ''
    require("telescope").setup{
      pickers = {
        colorscheme = {
          enable_preview = true
        }
      }
    }
  '';
}
