{ lib, ... }:
{
  extraFiles."lua/vcs_status.lua".source = ./vcs_status.lua;

  plugins.lualine = {
    enable = true;
    settings = {
      options = {
        globalstatus = true;
        extensions = [
          "fzf"
          "neo-tree"
        ];
        disabled_filetypes = {
          statusline = [
            "alpha"
            "snacks_dashboard"
          ];
        };
        theme = "catppuccin-nvim";
      };
      sections = {
        lualine_a = [
          {
            __unkeyed-1 = "mode";
            icon = "";
          }
        ];
        lualine_b = [
          {
            __unkeyed-1 = "branch";
            icon = "";
          }
          {
            __unkeyed-1 = lib.nixvim.mkRaw "require('vcs_status').jj";
            icon = "󱗆";
          }
          {
            __unkeyed-1 = "diff";
            source = lib.nixvim.mkRaw "require('vcs_status').diff";
            symbols = {
              added = " ";
              modified = " ";
              removed = " ";
            };
          }
        ];
        lualine_c = [
          {
            __unkeyed-1 = "filename";
            path = 1;
          }
          {
            __unkeyed-1 = "navic";
          }
        ];
        lualine_x = [
          "searchcount"
          (lib.nixvim.mkRaw ''
            function()
              local count = vim.g.multicursor_count
              return count and ("MC " .. count) or ""
            end
          '')
          {
            __unkeyed-1 = "diagnostics";
            sources = [ "nvim_diagnostic" ];
            sections = [
              "error"
              "warn"
              "info"
              "hint"
            ];
            symbols = {
              error = " ";
              warn = " ";
              info = " ";
              hint = "󰌵 ";
            };
            colored = true;
            always_visible = false;
          }
          {
            __unkeyed-1 = "encoding";
            fmt = lib.nixvim.mkRaw ''
              function(str)
                return str:upper()
              end
            '';
          }
          {
            __unkeyed-1 = "filetype";
            icon_only = true;
            separator = "";
            padding = {
              left = 1;
              right = 0;
            };
          }
        ];
        lualine_y = [
          "selectioncount"
          {
            __unkeyed-1 = "location";
          }
          {
            __unkeyed-1 = "progress";
          }
        ];
        lualine_z = [
          {
            __unkeyed-1 = "datetime";
            style = "%H:%M";
          }
        ];
      };
    };
  };
}
