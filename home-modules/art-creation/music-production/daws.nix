{ pkgs, lib, config, unstable, ... }:
{
  config = lib.mkIf config.music-production.enable {
    home.activation.lmms_setup = lib.hm.dag.entryAfter [ "writeBoundary" ] ''
      cp ${./lmms-settings}/lmmsrc.xml ~/.lmmsrc.xml
    '';

    home.packages = with unstable; [
      lmms-full
      qt5.qtwayland # For lmms

      furnace
      pkgs.audacity # Not really a DAW, but yes
      reaper
      ardour
    ];
  };
}
