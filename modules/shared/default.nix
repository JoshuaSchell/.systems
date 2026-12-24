# System-level config valid on both nix-darwin and NixOS.
{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  environment.systemPackages = with pkgs; [
    # Utilities
    btop
    starship
    zoxide

    # VCS
    gh
    git
    lazygit

    # Global Programming
    helix
    nil
    nixd
    rustup
    uv
  ];

  environment.variables.EDITOR = "hx";

  programs.direnv.enable = true;

  # Aliases for every machine, in both zsh and bash.
  environment.shellAliases = {
    lg = "lazygit";
  };

  # Sign in once per machine: $ sudo tailscale up
  services.tailscale.enable = true;
}
