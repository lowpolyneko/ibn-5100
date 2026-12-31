{ config, pkgs, ... }:
let
  sources = import ./npins;
in
{
  # Keep rebuilds on the same pins after activation.
  environment.darwinConfig = toString ./configuration.nix;
  nix.nixPath = [
    { darwin-config = config.environment.darwinConfig; }
    { darwin = sources.nix-darwin; }
    { nixpkgs = sources.nixpkgs; }
  ];

  # Preserve the nix-darwin revision now that it is not a flake input.
  system.darwinRevision = sources.nix-darwin.revision;
  nixpkgs.overlays = [ (final: prev: {
    inherit (prev.lixPackageSets.stable)
      nixpkgs-review
      nix-eval-jobs
      nix-fast-build
      colmena;
  }) ];

  nix.package = pkgs.lixPackageSets.stable.lix;

  # List packages installed in system profile. To search by name, run:
  # $ nix-env -qaP | grep wget
  environment.systemPackages = with pkgs; [
    basedpyright
    direnv
    kubernetes-helm
    htop
    keepassxc
    keka
    kubectl
    kubelogin-oidc
    lf
    mpv
    neovim
    nodejs
    obsidian
    npins
    pi-coding-agent
    podman
    podman-compose
    ripgrep
    ruff
    spotify
    sqlitebrowser
    syncthing-macos
    tailscale-gui
    tmux
    uv
    yt-dlp
  ];

  fonts.packages = [
    pkgs.jetbrains-mono
  ];

  # Homebrew packages.
  homebrew = {
    enable = true;
    taps = [
      "deskflow/tap"
    ];
    casks = [
      "rex-app@snapshot"
      "deskflow"
      "discord"
      "displaylink"
      "proton-mail-bridge"
      "firefox"
      "slack"
      "tunnelblick"
      "ungoogled-chromium"
      "zoom"
    ];
  };

  # Set primary user.
  system.primaryUser = "ewong";

  # Allow unfree.
  nixpkgs.config.allowUnfree = true;

  # Necessary for using flakes on this system.
  nix.settings.experimental-features = "nix-command flakes";

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}
