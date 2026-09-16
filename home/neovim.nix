{
  pkgs,
  lib,
  ...
}: {
  programs.neovim = {
    enable = true;
    defaultEditor = true;
    vimAlias = true;
    # legacy defaults (stateVersion < 26.05); pinned to silence HM warnings
    withRuby = true;
    withPython3 = true;
  };

  # home.activation.installNvChad = lib.hm.dag.entryAfter ["writeBoundary"] ''
  #       if [ ! -d "$HOME/.config/nvim/.git" ]; then
  #         ${pkgs.git}/bin/git clone https://github.com/NvChad/starter "$HOME/.config/nvim" --depth 1
  #       fi
  #       chadrc="$HOME/.config/nvim/lua/chadrc.lua"
  #       newChadrc="$(cat <<'EOF'
  #   ---@type ChadrcConfig
  #   local M = {}
  #   M.base46 = { theme = "solarized_dark" }
  #   M.ui = { statusline = { theme = "vscode_colored" }, transparency = true }
  #   return M
  #   EOF
  #   )"
  #       # nvchad/base46 only recompiles its color cache on plugin
  #       # install/update (lazy.nvim's `build` hook) - never when chadrc.lua's
  #       # theme setting changes. Force a recompile whenever it does.
  #       if [ ! -f "$chadrc" ] || [ "$(cat "$chadrc")" != "$newChadrc" ]; then
  #         echo "$newChadrc" >"$chadrc"
  #         ${pkgs.neovim}/bin/nvim --headless "+lua require('base46').compile()" "+quitall" 2>/dev/null || true
  #       fi
  # '';
}
