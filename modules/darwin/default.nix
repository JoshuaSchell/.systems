# System-level config for every Mac.
{ self, pkgs, user, host, ... }:
{
  imports = [ ./homebrew.nix ];

  nix.enable = true;

  users.users.${user} = {
    name = user;
    home = "/Users/${user}";
  };
  system.primaryUser = user;

  # Set Git commit hash for darwin-version.
  system.configurationRevision = self.rev or self.dirtyRev or null;

  # Prompt config lives in .config/starship.toml.
  programs.zsh.enable = true;
  programs.zsh.promptInit = ''
    eval "$(${pkgs.starship}/bin/starship init zsh)"
  '';

  system.defaults = {
    dock.autohide = true;
    dock.show-recents = false;
    dock.persistent-apps = [
      "/System/Applications/System Settings.app"
      "/Applications/Rex.app"
      "/Applications/Zen.app"
      "/Applications/Zed.app"
      "/Applications/Claude.app"
      "/Applications/T3 Code (Nightly).app"
      "/Applications/Hex.app"
      "/System/Applications/Mail.app"
    ];
    finder.FXPreferredViewStyle = "clmv";
    loginwindow.GuestEnabled = false;

    # macOS's own window shortcuts (System Settings > Keyboard > Keyboard Shortcuts >
    # Windows). The numbers are Apple's: shortcut ID, then character, key and modifiers.
    CustomUserPreferences."com.apple.symbolichotkeys".AppleSymbolicHotKeys = {
      "60" = { enabled = false; }; # language switching, which also wants Control+Space
      "237" = { enabled = true; value = { type = "standard"; parameters = [ 32 49 262144 ]; }; }; # fill: Control+Space
      "240" = { enabled = true; value = { type = "standard"; parameters = [ 65535 123 9699328 ]; }; }; # left half: Control+Command+Left
      "241" = { enabled = true; value = { type = "standard"; parameters = [ 65535 124 9699328 ]; }; }; # right half: Control+Command+Right
    };

    # Rex's settings window. Each rebuild resets these, so change them here too.
    CustomUserPreferences."com.superlogical.rex" = {
      "Workspace.appearance" = "dark";
      "Workspace.darkThemeID" = "whitby-bay";
      "Workspace.lightThemeID" = "merino-light";
      "Workspace.interfaceStyle" = "useTheme";
      "Workspace.appIcon" = "spook";
      "Workspace.tabStyle" = "vertical";
      "Workspace.sidebarPosition" = "left";
      "Workspace.tabIconTintMode" = "off";
      "Workspace.tabIconColorMode" = "activeTabs";
      "Workspace.tabIconCount" = 3;
      "Workspace.tabsFillAvailableSpace" = false;
      "Workspace.shellIconTheme" = "default";
      "Workspace.paneHeaderVisibility" = "always";
      "Workspace.terminalCursorStyle" = "block";
      "Workspace.activityGrouping" = "priority";
      "rex.agents.names-sessions" = true;
      "rex.client.label" = host;
      "rex.client.remoteControl" = true;
      "rex.server.tailnet-enabled" = true;
      "rex.server.tailnet-hostname" = "${host}-rex";
      "rex.developer-mode-enabled" = true;
      SUEnableAutomaticChecks = true;
      SUAutomaticallyUpdate = true;
    };
  };

  # Caps Lock never engages (no light, no indicator); acts as Control instead.
  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToControl = true;

  # Hotkey daemon; bindings live in .config/skhd/skhdrc.
  services.skhd.enable = true;
}
