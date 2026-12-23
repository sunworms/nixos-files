{
  appimageTools,
  inputs,
  assets,
  libgpg-error,
}: let
  pname = "pcsx2";
  version = inputs._meta.pcsx2.version;

  src = inputs.pcsx2;

  appimageContents = appimageTools.extract {inherit pname version src;};
in
  appimageTools.wrapType2 {
    inherit pname version src;

    extraPkgs = _: [
      libgpg-error
    ];

    extraInstallCommands = ''
      mkdir -p $out/share/applications
      install -m 444 -D ${appimageContents}/net.pcsx2.PCSX2.desktop $out/share/applications/pcsx2.desktop
      substituteInPlace $out/share/applications/pcsx2.desktop \
        --replace-fail 'Exec=pcsx2-qt' 'Exec=pcsx2' \
        --replace-fail 'Icon=PCSX2' 'Icon=${assets}/pcsx2.svg'
    '';
  }
