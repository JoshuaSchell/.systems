# MacBook Pro: config only this machine gets.
{ user, host, ... }:
{
  nixpkgs.hostPlatform = "aarch64-darwin";

  networking.hostName = host;

  # Used for backwards compatibility, please read the changelog before changing.
  system.stateVersion = 7; # $ darwin-rebuild changelog
  home-manager.users.${user}.home.stateVersion = "27.05";
}
