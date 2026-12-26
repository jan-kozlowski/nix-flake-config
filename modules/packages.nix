{
  pkgs,
  inputs,
  ...
}:
let
  unstable-pkgs = import inputs.nixpkgs-unstable {
    system = pkgs.stdenv.hostPlatform.system;
    config.allowUnfree = true;
  };

  essentialPackages = with pkgs; [
    # text editor
    zed-editor
    # terminal emulator
    kitty
    # file manager
    inputs.hyprfm.packages."${pkgs.stdenv.hostPlatform.system}".default
    # browser
    inputs.zen-browser.packages."${pkgs.stdenv.hostPlatform.system}".default
    # desktop shell
    noctalia
    bibata-cursors
  ];

  nonEssentialPackages = with pkgs; [
    (python3.withPackages (ps: [ ps.pillow ]))

    # morrowind
    unstable-pkgs.openmw

    octaveFull
    appimage-run
    libreoffice
    spotify
    chafa
    chezmoi
    zoxide
    bat
    eza
    obsidian
    ffmpeg
    exiftool
  ];

  developmentPackages = with pkgs; [
    git
    lazygit
    gnumake
    gcc
    clang
    nodejs
    prettier

    unstable-pkgs.mdbook
    unstable-pkgs.mdbook-mermaid

    # rust language
    rustup

    # language servers
    docker-language-server
    lua-language-server
    nixd
    nil
    clang-tools
  ];
in
{
  nixpkgs.config.allowUnfree = true;

  programs = {
    nix-ld.enable = true;
    starship.enable = true;
    direnv = {
      enable = true;
      nix-direnv.enable = true;
    };
  };

  environment.systemPackages = essentialPackages ++ nonEssentialPackages ++ developmentPackages;
}
