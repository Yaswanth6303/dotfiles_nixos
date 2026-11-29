# Luciole: native Wayland file manager (tabs, split view, Miller columns, fast previews) from the
# Noctalia project, installed through its own flake (inputs.luciole in flake.nix).
{inputs, ...}: {
  imports = [inputs.luciole.nixosModules.default];

  programs.luciole.enable = true;

  # Trash and remote folders (sftp://, smb://, WebDAV) in Luciole need GVfs (per Luciole's docs).
  services.gvfs.enable = true;
}
