{...}: {
  programs.zathura = {
    enable = true;
    options = {
      selection-clipboard = "clipboard";
    };
  };
  programs.fuzzel.enable = true;
  programs.yazi = {
    enable = true;
    shellWrapperName = "y";
    settings = {
      opener.pdf = [
        {
          run = "xdg-open %s1";
          orphan = true;
          desc = "System PDF viewer";
        }
      ];
      open.prepend_rules = [
        {
          mime = "application/pdf";
          use = "pdf";
        }
      ];
    };
  };

  catppuccin = {
    enable = true;
    autoEnable = true;
    flavor = "mocha";
    accent = "blue";
    firefox = {
      enable = true;
      force = true;
    };
    btop.enable = true;
    kitty.enable = true;
    zathura.enable = false;
    fuzzel.enable = true;
    lazygit.enable = true;
    yazi.enable = true;
    swaync.enable = true;
    hyprlock.enable = false;
  };
}
