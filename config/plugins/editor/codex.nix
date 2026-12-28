{
  dependencies.codex.enable = true;

  plugins.codex = {
    enable = true;

    settings = {
      autoinstall = false;

      keymaps = {
        toggle = "<leader>cC";
        quit = "<C-q>";
      };
    };
  };

  extraConfigLua = ''
    local function open_codex_split(side)
      require("codex").open()
      local win = vim.api.nvim_get_current_win()
      vim.api.nvim_win_set_config(win, {
        split = side,
        win = -1, -- Place Codex at the outer edge of the tab.
        width = math.floor(vim.o.columns * 0.4),
      })
      vim.cmd.startinsert()
    end

    vim.api.nvim_create_user_command("CodexRight", function()
      open_codex_split("right")
    end, {})

    vim.keymap.set("n", "<leader>cc", "<cmd>CodexRight<CR>", { desc = "Open Codex on right" })
  '';
}
