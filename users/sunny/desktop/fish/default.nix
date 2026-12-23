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
