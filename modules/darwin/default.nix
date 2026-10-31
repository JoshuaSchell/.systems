# System-level config for every Mac.
{ self, user, ... }:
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

  system.defaults = {
    dock.autohide = true;
    dock.show-recents = false;
    finder.FXPreferredViewStyle = "clmv";
    loginwindow.GuestEnabled = false;
  };

  # Caps Lock never engages (no light, no indicator); acts as Control instead.
  system.keyboard.enableKeyMapping = true;
  system.keyboard.remapCapsLockToControl = true;

  # Hotkey daemon; bindings live in .config/skhd/skhdrc.
  services.skhd.enable = true;
}
