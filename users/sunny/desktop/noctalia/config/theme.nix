{
  theme = {
    builtin = "Noctalia";
    community_palette = "Catppuccin Mocha Lavender";
    source = "wallpaper";
    wallpaper_scheme = "faithful";
    templates = {
      builtin_ids = [ "foot" "gtk3" "gtk4" "kcolorscheme" "qt" "umbriel" ];
      community_ids = [ "pywalfox" "yazi" "lazygit" "bat" "lsd" "fzf" ];
      user = {
        variables = {
          input_path = "~/.config/noctalia/templates/variables.fish";
          output_path = "~/.config/foot/variables.fish";
          post_hook = "chmod +x ~/.config/foot/variables.fish && ~/.local/bin/reload-foot";
        };
        vim-colors = {
          input_path = "~/.config/noctalia/templates/vim-colors.vim";
          output_path = "~/.cache/noctalia/colors.vim";
          post_hook = "pkill -SIGUSR1 nvim; for s in $(vim --serverlist 2>/dev/null); do vim --servername \"$s\" --remote-send '<C-\\><C-N>:source ~/.cache/noctalia/colors.vim<CR>'; done";
        };
      };
    };
  };
  wallpaper = {
    directory = "/home/sunny/Pictures/walls";
  };
}
