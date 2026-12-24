# System-level config for every NixOS machine.
{ pkgs, user, host, ... }:
{
  networking.hostName = host;

  users.users.${user} = {
    isNormalUser = true;
    home = "/home/${user}";
    extraGroups = [ "wheel" ];
  };

  # Bash is the default shell. Prompt config lives in .config/starship.toml.
  programs.bash.promptInit = ''
    eval "$(${pkgs.starship}/bin/starship init bash)"
  '';

  services.openssh.enable = true;
}
