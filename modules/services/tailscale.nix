{...}: {
  # Private network between your devices. Log in once with `sudo tailscale up`.
  services.tailscale = {
    enable = true;
    openFirewall = true; # UDP 41641: direct (faster) connections instead of relays
    useRoutingFeatures = "client"; # can use exit nodes / subnet routes from other devices
  };

  # Devices on your tailnet are trusted: they can reach SSH, LocalSend, etc. on this PC.
  networking.firewall.trustedInterfaces = ["tailscale0"];
}
