# Encrypted secrets with sops-nix. Edit them with `sops ~/nix/secrets/secrets.yaml`
# (who can decrypt is set in ~/nix/.sops.yaml). See "Secrets" in the README.
{
  inputs,
  pkgs,
  username, # used by the `owner = username` lines below
  ...
}: {
  imports = [inputs.sops-nix.nixosModules.sops];

  sops.defaultSopsFile = ../../secrets/secrets.yaml;

  # Decrypt with this PC's SSH host key (created by OpenSSH), so no extra key file to copy around.
  sops.age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];

  # One entry per key in secrets.yaml; each appears as /run/secrets/<name> at boot
  # (root-only unless `owner` is set), or as a symlink at `path`.

  # GitHub SSH key: ~/.ssh/github_personal on every PC, so `git push` works right after install.
  sops.secrets.github_ssh_key = {
    owner = username;
    mode = "0400";
    path = "/home/${username}/.ssh/github_personal";
  };
  # ~/.ssh must exist and belong to you (SSH ignores keys in a folder owned by someone else).
  systemd.tmpfiles.rules = ["d /home/${username}/.ssh 0700 ${username} users -"];

  # sops: edit secrets, age/ssh-to-age: manage the keys.
  environment.systemPackages = with pkgs; [sops age ssh-to-age];
}
