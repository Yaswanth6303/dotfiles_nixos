{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    bruno
    vscode
  ];
}
