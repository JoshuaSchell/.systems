# MacBook Pro: config only this machine gets.
{ user, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  # Used for backwards compatibility, please read the changelog before changing.
  system.stateVersion = 5; # $ darwin-rebuild changelog
  home-manager.users.${user}.home.stateVersion = "24.05";

  system.defaults.dock.persistent-apps = [
    "/Applications/Ghostty.app"
    "/Applications/Rex Beta.app"
    "/Applications/Zen.app"
    "/Applications/Zed.app"
    "/System/Applications/Mail.app"
  ];
}
