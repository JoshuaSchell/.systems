# User-level config (home-manager) for every machine.
{ lib, ... }:
let
  # Every entry in the repo's .config/ is linked into ~/.config/ as-is,
  # so app configs stay as native files. Add a folder here, rebuild, done.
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
