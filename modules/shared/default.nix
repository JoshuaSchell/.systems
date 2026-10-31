# System-level config valid on both nix-darwin and NixOS.
{ pkgs, ... }:
{
  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = "nix-command flakes";

  environment.systemPackages = with pkgs; [
    btop
    gh
    git
    helix
    jujutsu
    lazygit
    rustup
    starship
    uv
    zoxide
    nil
  ];

  programs.direnv.enable = true;

  programs.zsh.enable = true;
  # Prompt config lives in .config/starship.toml.
  programs.zsh.promptInit = ''
    eval "$(${pkgs.starship}/bin/starship init zsh)"
  '';
}
