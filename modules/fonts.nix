{pkgs, ...}: let
  # Input's license forbids redistribution, so Nerd Fonts doesn't ship it;
  # patch Input Mono (regular width, all weights) locally instead.
  input-mono-nerd-font = pkgs.runCommand "input-mono-nerd-font" {
    nativeBuildInputs = [pkgs.nerd-font-patcher];
  } ''
    mkdir -p $out/share/fonts/truetype
    for f in ${pkgs.input-fonts}/share/fonts/truetype/InputMono-*.ttf; do
      # --makegroups 0 keeps every weight/italic in one family
      nerd-font-patcher --complete --mono --makegroups 0 --quiet --no-progressbars \
        --outputdir $out/share/fonts/truetype "$f"
    done
  '';
in {
  # Input is free for private use: https://input.djr.com/license/
  nixpkgs.config.input-fonts.acceptLicense = true;

  fonts.packages = [
    pkgs.nerd-fonts.inconsolata
    input-mono-nerd-font
  ];
}
