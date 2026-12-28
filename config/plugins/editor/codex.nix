{
  dependencies.codex.enable = true;

  plugins.codex = {
    enable = true;

    settings = {
      autoinstall = false;
      panel = true;
      use_buffer = false;

      keymaps = {
        toggle = "<leader>cc";
        quit = "<C-q>";
      };
    };
  };
}
