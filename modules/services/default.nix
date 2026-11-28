# Background services: SSH, printing, Tailscale.
{...}: {
  imports = [
    ./openssh.nix
    ./printing.nix
    ./tailscale.nix
  ];
}
