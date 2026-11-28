{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bruno
    opencode # AI coding agent (tmux: Ctrl+A, Ctrl+O)
    vscode
  ];
}
