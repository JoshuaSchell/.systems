# User-level config for every machine: links each entry in .config into ~/.config.
{ lib, pkgs, ... }:
let
  configDir = ../../.config;

  # Entries that only make sense on a Mac.
  darwinOnly = [ "skhd" ];

  configEntries = lib.subtractLists (lib.optionals (!pkgs.stdenv.hostPlatform.isDarwin) darwinOnly) (
    builtins.attrNames (builtins.readDir configDir)
  );
in
{
  xdg.configFile = lib.genAttrs configEntries (name: {
    source = configDir + "/${name}";
    recursive = true; # link files, not folders, so apps can write their own files alongside
  });

  programs.home-manager.enable = true;
}
