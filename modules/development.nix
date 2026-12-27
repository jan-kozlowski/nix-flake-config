{ pkgs, ... }:
{
  environment.systemPackages = with pkgs; [
    zed-editor
    git
    gnumake
    gcc

    # terminal
    kitty
    bat
    eza
    lazygit

    # webdev
    nodejs
    prettier

    # rust
    cargo
    clippy
    rustc
    rustfmt

    # language servers
    docker-language-server
    lua-language-server
    nixd
    nil
  ];

  programs = {
    starship = {
      enable = true;
      enableBashIntegration = true;
    };
    zoxide = {
      enable = true;
      enableBashIntegration = true;
    };
    nix-ld.enable = true;
    direnv.enable = true;
  };
  virtualisation.docker.enable = true;
}
