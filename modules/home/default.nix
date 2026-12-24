# User-level config for every machine: links each entry in .config into ~/.config.
{ config, lib, pkgs, ... }:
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

  # T3 Code saves its own settings, so link these to the repo itself: changes made
  # in the app show up in git, ready to commit.
  home.file = lib.genAttrs [ ".t3/userdata/settings.json" ".t3/userdata/client-settings.json" ] (path: {
    source = config.lib.file.mkOutOfStoreSymlink "${config.home.homeDirectory}/.systems/${path}";
  });

  programs.home-manager.enable = true;
}
