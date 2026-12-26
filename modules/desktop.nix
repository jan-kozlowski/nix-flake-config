{
  inputs,
  pkgs,
  ...
}:
{
  programs = {
    hyprland.enable = true;
    noctalia.enable = true;
  };
  services = {
    greetd.enable = true;
    displayManager.regreet.enable = true;
  };
  # font
  fonts.packages = with pkgs; [
    nerd-fonts.jetbrains-mono
  ];
  fonts.fontconfig.defaultFonts.monospace = [ "JetBrainsMono Nerd Font" ];

  environment.systemPackages = with pkgs; [
    # browser
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    # file manager
    inputs.hyprfm.packages."${pkgs.stdenv.hostPlatform.system}".default
    # cursor
    bibata-cursors

    # other apps
    spotify
    chezmoi
    obsidian
  ];
}
