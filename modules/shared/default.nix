# System-level config valid on both nix-darwin and NixOS.
{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = "nix-command flakes";

  environment.systemPackages = with pkgs; [
    # Utilities
    btop
    starship
    zoxide

    # VCS
    gh
    git
    jujutsu
    lazygit

    # Global Programming
    helix
    nil
    nixd
    rustup
    uv
  ];

  programs.direnv.enable = true;

  programs.zsh.enable = true;
  # Prompt config lives in .config/starship.toml.
  programs.zsh.promptInit = ''
    eval "$(${pkgs.starship}/bin/starship init zsh)"
  '';
}
