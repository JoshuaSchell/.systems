# All Homebrew config lives here.
{ ... }:
{
  homebrew = {
    enable = true;
    brews = [ ];
    taps = [ ];
    casks = [
      "anomalyco/tap/hex"
      "ardia"
      "discord"
      "claude"
      "t3-code@nightly"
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
