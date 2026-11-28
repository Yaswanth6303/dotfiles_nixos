# Encrypted secrets with sops-nix. Nothing is defined yet; see "Secrets" in the README to add one.
{
  inputs,
  pkgs,
  ...
}: {
  imports = [inputs.sops-nix.nixosModules.sops];

  # Decrypt with this PC's SSH host key (created by OpenSSH), so no extra key file to copy around.
  sops.age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];

  # sops: edit secrets, age/ssh-to-age: manage the keys.
  environment.systemPackages = with pkgs; [sops age ssh-to-age];
}
