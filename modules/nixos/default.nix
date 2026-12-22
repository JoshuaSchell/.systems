# System-level config for every NixOS machine.
{ pkgs, user, host, ... }:
{
  networking.hostName = host;

  users.users.${user} = {
    isNormalUser = true;
    home = "/home/${user}";
    extraGroups = [ "wheel" ];
    shell = pkgs.zsh;
  };

  services.openssh.enable = true;
}
