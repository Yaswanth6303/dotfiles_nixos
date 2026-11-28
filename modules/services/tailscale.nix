# Tailscale VPN and Tailscale SSH.
{...}: {
  # Private network between your devices. Log in once with `sudo tailscale up`.
  services.tailscale = {
    enable = true;
    openFirewall = true; # UDP 41641: direct (faster) connections instead of relays
    useRoutingFeatures = "client"; # can use exit nodes / subnet routes from other devices
    # Tailscale SSH: your tailnet devices log in with their Tailscale identity, no SSH keys.
    # Who may log in is set by the "ssh" rules in the tailnet policy (admin console → Access controls).
    extraSetFlags = ["--ssh"];
  };

  # Devices on your tailnet are trusted: they can reach SSH, LocalSend, etc. on this PC.
  networking.firewall.trustedInterfaces = ["tailscale0"];
}
