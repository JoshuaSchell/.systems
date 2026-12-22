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

  programs.zsh.enable = true;
  programs.zsh.interactiveShellInit = ''
    alias lg="lazygit"
  '';
  # Prompt config lives in .config/starship.toml.
  programs.zsh.promptInit = ''
    eval "$(${pkgs.starship}/bin/starship init zsh)"
  '';
}
