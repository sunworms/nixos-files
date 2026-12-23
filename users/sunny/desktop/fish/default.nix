{
  lib,
  pkgs,
  inputs,
  ...
}: {
  xdg.config.files = {
    "fish/config.fish".text =
      #fish
      ''
        function __fish_command_not_found_handler --on-event fish_command_not_found
            bash -c 'source ${inputs.nix-index-database.packages.${pkgs.stdenv.hostPlatform.system}.nix-index-with-small-db}/etc/profile.d/command-not-found.sh; command_not_found_handle "$@"' _ $argv
        end

        ${builtins.readFile ./config.fish}

        if not functions -q __direnv_export_eval
          ${lib.getExe pkgs.direnv} hook fish | source
        end
      '';
    "fish/functions".source = ./functions;
    "direnv/config.toml".source = (pkgs.formats.toml {}).generate "direnv.toml" {
      global = {
        log_format = "-";
        log_filter = "^$";
      };
    };
    "direnv/lib/nix-direnv.sh" = {
      source = "${pkgs.nix-direnv}/share/nix-direnv/direnvrc";
    };
  };

  packages = with pkgs; [
    fish
    fishPlugins.tide
    fishPlugins.git-abbr
    direnv
  ];
}
