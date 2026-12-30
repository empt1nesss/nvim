{ pkgs, ... }:
{
  plugins.snacks = {
    enable = true;

    settings = {
      picker = {
        enabled = true;
        previewers.diff.style = "fancy";
      };
      image = {
        enabled = true;
        doc = {
          enabled = true;
          inline = true;
          float = true;
          max_width = 80;
          max_height = 40;
        };
      };
    };
  };

  keymaps =
    let
      snack = key: picker: desc: {
        mode = "n";
        inherit key;
        action = "<cmd>lua Snacks.picker.${picker}()<CR>";
        options.desc = desc;
      };
    in
    [
      # Files
      (snack "<leader><space>" "files" "Find Files")
      (snack "<leader>ff" "files" "Find Files")
      (snack "<leader>fr" "grep" "Find Text")
      (snack "<leader>fR" "resume" "Resume Picker")
      (snack "<leader>fg" "recent" "Recent Files")
      (snack "<leader>fb" "buffers" "Buffers")
      (snack "<leader>b" "buffers" "Buffers")
      (snack "<C-p>" "git_files" "Git Files")

      # Git
      (snack "<leader>gl" "git_log" "Git Log")
      (snack "<leader>gs" "git_status" "Git Status")
      (snack "<leader>gb" "git_log_line" "Git Blame Line")
      (snack "<leader>gB" "git_branches" "Git Branches")
      (snack "<leader>gf" "git_log_file" "File Git History")
      (snack "<leader>gL" "git_log_line" "Line Git History")

      # Search
      {
        mode = "n";
        key = "<leader>/";
        action.__raw = ''
          function()
            Snacks.picker.grep({
              cwd = vim.fn.getcwd(),
              hidden = true,
            })
          end
        '';
        options = {
          desc = "Grep project";
          silent = true;
        };
      }
      (snack "<leader>:" "command_history" "Command History")
      (snack "<leader>sa" "autocmds" "Auto Commands")
      (snack "<leader>sb" "lines" "Buffer Lines")
      (snack "<leader>sc" "command_history" "Command History")
      (snack "<leader>sC" "commands" "Commands")
      (snack "<leader>sD" "diagnostics" "Workspace Diagnostics")
      (snack "<leader>sd" "diagnostics_buffer" "Buffer Diagnostics")
      (snack "<leader>sh" "help" "Help Pages")
      (snack "<leader>sH" "highlights" "Highlights")
      (snack "<leader>sk" "keymaps" "Keymaps")
      (snack "<leader>sm" "marks" "Marks")
      (snack "<leader>sM" "man" "Man Pages")
      (snack "<leader>sR" "resume" "Resume Picker")
      (snack "<leader>su" "undo" "Undo History")
      (snack "<leader>sB" "grep_buffers" "Search Open Buffers")

      # UI
      (snack "<leader>uC" "colorschemes" "Colorscheme Preview")
    ];

  extraPackages = with pkgs; [
    imagemagick
    ghostscript
    ffmpeg
    ripgrep
    fd
  ];
}
