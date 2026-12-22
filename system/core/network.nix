{pkgs, ...}: {
  networking.networkmanager.enable = true;

  networking.firewall.checkReversePath = "loose";

  services.cloudflare-warp = {
    enable = true;
    package = (pkgs.cloudflare-warp.override {
      headless = true;
    }).overrideAttrs (old: {
      pname = "cloudflare-warp";

      installPhase = ''
        runHook preInstall

        install -Dm755 bin/warp-cli "$out/bin/warp-cli"
        install -Dm755 bin/warp-svc "$out/bin/warp-svc"

        runHook postInstall
      '';
    });
  };

  systemd.services.NetworkManager-wait-online.enable = false;
}
