# MacBook Pro: config only this machine gets.
{ user, host, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  networking.hostName = host;

  system.defaults.dock.persistent-apps = [
    "/System/Applications/System Settings.app"
    "/Applications/Rex.app"
    "/Applications/Zen.app"
    "/Applications/Zed.app"
    "/Applications/Claude.app"
    "/Applications/T3 Code (Nightly).app"
    "/Applications/Hex.app"
    "/System/Applications/Mail.app"
    "/Applications/Zotero.app"
  ];

  # Used for backwards compatibility, please read the changelog before changing.
  system.stateVersion = 7; # $ darwin-rebuild changelog
  home-manager.users.${user}.home.stateVersion = "27.05";
}
