{
  # Not just for sound, more like for music production, but yes
  musnix.enable = true;

  services.pipewire = {
    enable = true;
    alsa.enable = true;
    pulse.enable = true;
    # pipewire.jack.enable was deprecated since 26.11, now launch applications with
    # pw-jack, you can find an example in ../home-modules/art-creation/music-production/renoise.nix
    # jack.enable = true;
  };
}
