# System-level config for every Mac.
{ self, pkgs, user, ... }:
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
  };

  # Caps Lock never engages (no light, no indicator); acts as Control instead.
  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToControl = true;

  # Hotkey daemon; bindings live in .config/skhd/skhdrc.
  services.skhd.enable = true;
}
