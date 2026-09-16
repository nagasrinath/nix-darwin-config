# Update/upgrade Homebrew manually, on your terms (not on every rebuild).
brew-up:
    brew update
    brew upgrade
    brew cleanup

# Rebuild and switch the nix-darwin configuration.
rebuild:
    sudo darwin-rebuild switch --flake ~/.config/nix
