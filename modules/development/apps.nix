{
  inputs,
  pkgs,
  ...
}: let
  unstable = inputs.nixpkgs-unstable.legacyPackages.${pkgs.stdenv.hostPlatform.system};
in {
  environment.systemPackages = with pkgs; [
    unstable.herdr # agent multiplexer for the terminal (not in 26.05 yet, so from unstable)
    bruno
    opencode # AI coding agent (tmux: Ctrl+A, Ctrl+O)
    vscode
  ];
}
