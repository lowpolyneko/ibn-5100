{ inputs, pkgs, ... }: {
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
    firefox-bin
    herdr-core
    herdr-desktop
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
    wezterm
  ];

  # Homebrew packages.
  homebrew = {
    enable = true;
    taps = [
      "deskflow/tap"
    ];
    casks = [
      "deskflow"
      "discord"
      "displaylink"
      "proton-mail-bridge"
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

  # Set Git commit hash for darwin-version.
  system.configurationRevision = inputs.self.rev or inputs.self.dirtyRev or null;

  # Used for backwards compatibility, please read the changelog before changing.
  # $ darwin-rebuild changelog
  system.stateVersion = 6;

  # The platform the configuration will be used on.
  nixpkgs.hostPlatform = "aarch64-darwin";
}
