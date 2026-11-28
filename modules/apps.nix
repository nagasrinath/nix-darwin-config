{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    just
  ];
  environment.variables.EDITOR = "nvim";

  homebrew = {
    enable = true;

    onActivation = {
      autoUpdate = false;
      upgrade = false;
      # Remove any brew/cask/tap not declared here, including app data/configs
      cleanup = "zap";
    };

    masApps = {
      "Whatsapp" = 310633997;
      "WireGuard" = 1451685025;
      "Windows App" = 1295203466;
    };

    # Homebrew 6 requires explicit trust for non-official taps
    # (HOMEBREW_REQUIRE_TAP_TRUST); trusted = true embeds `trusted: true`
    # into the generated Brewfile tap entries.
    taps = [
      {
        name = "nikitabobko/tap";
        trusted = true;
      }
      {
        name = "grishka/grishka";
        trusted = true;
      }
      {
        name = "mobile-dev-inc/tap";
        trusted = true;
      }
      {
        name = "vincelwt/tap";
        trusted = true;
      }
      {
        name = "nrwl/tap";
        trusted = true;
      }
      {
        name = "anomalyco/tap";
        trusted = true;
      }
      {
        name = "ampcode/tap";
        trusted = true;
      }
      {
        name = "d99kris/nchat";
        trusted = true;
      }
      {
        name = "jithin-sabu/tap";
        trusted = true;
      }
      {
        name = "can1357/tap";
        trusted = true;
      }
      {
        name = "hashicorp/tap";
        trusted = true;
      }
    ];

    brews = [
      # fully qualified so `brew bundle cleanup` keeps nchat's dependencies
      "mas"
      "ruby"
      "scrcpy"
      "node"
      "npm"
      "postgrest"
      "openjdk"
      "openvpn"
      "container"
      "herdr"
      "trash"
      "mole"
      "mdv"
      "polygraph"
      "anomalyco/tap/opencode"
      "ampcode/tap/ampcode"
      "displayplacer"
      "git-filter-repo"
      "happy-coder"
      "rust"
      "hashicorp/tap/terraform"
      # "google-cloud-sdk"
      "can1357/tap/omp"
      "openjdk@17"
      "vcpkg"
      "xcodegen"
    ];

    casks = [
      #   # Browsers
      "brave-browser"
      "firefox"
      "google-chrome"
      "thebrowsercompany-dia"

      #   # Development
      "jetbrains-toolbox"
      "orbstack"
      "postman"
      "sequel-ace"
      "visual-studio-code"
      "cursor"
      "zed"
      "claude-code"
      "obsidian"
      "codex"
      "copilot-cli"
      "linear"

      #   # Communication
      "discord"
      "telegram"
      "signal"
      "superhuman"

      #   # Productivity & Utilities
      "1password"
      "1password-cli"
      "blip"
      "chatgpt"
      "free-download-manager"

      "tailscale-app"
      "vincelwt/tap/gloomberb"
      "jithin-sabu/tap/purge"
      "tinycast"

      #   # Media & Design
      "gimp"
      "iina"
      "obs"
      "spotify"

      #   # System & Others
      "font-fantasque-sans-mono-nerd-font"
      "font-iosevka-nerd-font"
      "font-monocraft-nerd-font"
      "font-sf-mono-nerd-font-ligaturized"
      "ghostty"
      "anydesk"
    ];
  };
}
