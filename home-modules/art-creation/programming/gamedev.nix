{ pkgs,  ... }:
{
  home.packages = with pkgs; [
    ultimate-doom-builder
    slade
    # ~/.local/share/games/uzdoom/
    uzdoom # https://archive.org/download/original-doom-wads

    godot
  ];
}
