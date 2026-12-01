# KDE Plasma settings (theme, panel, wallpaper, …), applied on every rebuild (plasma-manager).
# Installing Plasma itself is modules/desktop/plasma.nix; this file only configures it.
# Only the settings listed here are managed; anything else you change in System Settings stays.
# To make a new change permanent: change it in System Settings, then add it here (or ask
# `nix run github:nix-community/plasma-manager#rc2nix` to print what's set).
# Options: https://nix-community.github.io/plasma-manager/options.xhtml
{...}: let
  # builtins.path stores just the image, so its /nix/store path depends only on the image itself.
  # (A plain ../../assets/... path points into a copy of the whole repo, which changes with every
  # commit and makes Plasma re-apply the wallpaper on each rebuild.)
  wallpaper = builtins.path {
    path = ../../assets/wallpapers/lighthouse.jpg;
    name = "lighthouse.jpg";
  };
in {
  programs.plasma = {
    enable = true;

    # Look and feel: Breeze Dark everywhere (the global theme also sets the Breeze Dark splash)
    workspace = {
      lookAndFeel = "org.kde.breezedark.desktop";
      colorScheme = "BreezeDark";
      iconTheme = "breeze-dark";
      cursor = {
        theme = "breeze_cursors";
        size = 24;
      };
      inherit wallpaper;
    };
    kscreenlocker.appearance.wallpaper = wallpaper;

    # Bottom panel, floating, 46px: launcher, task bar, tray, clocks
    panels = [
      {
        location = "bottom";
        height = 46;
        floating = true;
        widgets = [
          "org.kde.plasma.kickoff"
          {
            iconTasks.launchers = [
              "applications:systemsettings.desktop"
              "preferred://filemanager"
              "applications:brave-browser.desktop"
            ];
          }
          "org.kde.plasma.marginsseparator"
          "org.kde.plasma.systemtray"
          "org.kde.plasma.digitalclock"
          "org.kde.plasma.showdesktop"
          "org.kde.plasma.analogclock"
        ];
      }
    ];

    # Night Light (warm screen): off by default; turn it on from the tray when you want it.
    # When on, it stays warm all the time ("constant") instead of following sunset.
    kwin.nightLight = {
      enable = false;
      mode = "constant";
    };

    # KRunner (search): Meta+Space, plus the Search key
    shortcuts."services/org.kde.krunner.desktop"._launch = ["Search" "Meta+Space"];

    # Meta+Shift+T: select a screen region, its text is copied (modules/desktop/extract-text.nix)
    hotkeys.commands.extract-text = {
      name = "Extract text from screen region";
      key = "Meta+Shift+T";
      command = "extract-text";
    };

    # Meta+Shift+K: laptop keyboard off/on (modules/desktop/laptop-keyboard.nix)
    hotkeys.commands.laptop-keyboard = {
      name = "Laptop keyboard on/off";
      key = "Meta+Shift+K";
      command = "laptop-keyboard";
    };
  };

  # Konsole: JetBrains Mono (Nerd Font variant, so the Starship prompt's icons show), size 16
  programs.konsole = {
    enable = true;
    defaultProfile = "Main";
    profiles.Main.font = {
      name = "JetBrainsMono Nerd Font";
      size = 16;
    };
  };
}
