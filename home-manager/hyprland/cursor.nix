{lib, config, pkgs, input, ...}:
{
  home.pointerCursor = {
    package = pkgs.bibata-cursors;
    hyprcursor.enable = true;
    name = "Bibata-Modern-Classic";
    size = 16;
  };
}
