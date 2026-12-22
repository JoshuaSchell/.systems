# All Homebrew config lives here.
{ ... }:
{
  homebrew = {
    enable = true;
    brews = [ ];
    taps = [ ];
    casks = [
      "anomalyco/tap/hex"
      "discord"
      "claude"
      "zed"
      "zen"
      "zotero"
    ];
    masApps = { };
    onActivation.cleanup = "zap";
    onActivation.autoUpdate = true;
    onActivation.extraFlags = [ "--force-cleanup" ];
    onActivation.upgrade = true;
  };
}
