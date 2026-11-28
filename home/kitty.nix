{...}: {
  home.file.kitty = {
    target = ".config/kitty/kitty.conf";
    source = ./kitty/kitty.conf;
  };
}
