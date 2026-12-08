{ ... }: {
  programs.zathura = {
    enable = true;

    mappings = {
      q = "quit";

      D = "toggle_page_mode";

      w = "scroll up";
      s = "scroll down";
      a = "scroll left";
      d = "scroll right";

      W = "navigate previous";
      S = "navigate next";

      "<C-d>" = "recolor toggle";

      "<A-w>" = "zoom in";
      "<A-s>" = "zoom out";

      "w fullscreen" = "scroll up";
      "s fullscreen" = "scroll down";
      "a fullscreen" = "scroll left";
      "d fullscreen" = "scroll right";

      "W fullscreen" = "navigate previous";
      "S fullscreen" = "navigate next";

      "<A-w> fullscreen" = "zoom in";
      "<A-s> fullscreen" = "zoom out";
    };
  };
}
