{ lib, ... }:
let
  configDir = ./.config;
  configEntries = builtins.attrNames (builtins.readDir configDir);
in
{
  xdg.configFile = lib.genAttrs configEntries (name: {
    source = configDir + "/${name}";
  });

  home.sessionVariables = {
    EDITOR = "hx";
  };

  programs.home-manager.enable = true;
}
