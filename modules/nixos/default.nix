# System-level config for every NixOS machine.
{ user, ... }:
{
  users.users.${user} = {
    isNormalUser = true;
    home = "/home/${user}";
    extraGroups = [ "wheel" ];
  };

  services.openssh.enable = true;
}
