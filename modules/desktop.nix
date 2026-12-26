{
  config,
  pkgs,
  lib,
  ...
}:
let
  cursorName = "Bibata-Modern-Ice";
  cursorSize = 24;
in
{
  # cursor
  programs.dconf.profiles.user.databases = [
    {
      settings."org/gnome/desktop/interface" = {
        cursor-theme = cursorName;
        cursor-size = lib.gvariant.mkInt32 cursorSize;
      };
    }
  ];
  environment.sessionVariables = {
    XCURSOR_THEME = cursorName;
    XCURSOR_SIZE = toString cursorSize;
  };
  xdg.icons.fallbackCursorThemes = [ cursorName ];

  # font
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  fonts.fontconfig.defaultFonts.monospace = [ "JetBrainsMono Nerd Font" ];

  # DE
  programs.hyprland = {
    enable = true;
    xwayland.enable = true;
  };
  # greeter
  services.greetd = {
    enable = true;
  };
  programs.regreet = {
    enable = true;
    cursorTheme = {
      name = cursorName;
      package = pkgs.bibata-cursors;
    };
  };


  # required for hyprfm
  services.gvfs.enable = true;
  systemd.tmpfiles.rules = [
    "d /usr/share 0755 root root -"
    "L+ /usr/share/gvfs - - - - ${config.services.gvfs.package}/share/gvfs"
  ];
}
