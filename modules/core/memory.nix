# Compressed swap in RAM (zram).
{...}: {
  # Compressed swap in RAM (up to 50% of memory). There's no swap partition, so this
  # keeps the system responsive when Neovim + LSPs, Docker and a browser run together.
  zramSwap.enable = true;
}
