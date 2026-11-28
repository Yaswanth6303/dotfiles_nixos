# SSH: the server (Tailscale only, keys only) and the client (agent, GitHub key).
{...}: {
  # Logging in from your tailnet devices goes through Tailscale SSH (tailscale.nix), no keys needed.
  # OpenSSH stays on for its host key (sops-nix decrypts secrets with it) and as a fallback:
  # not reachable from the local network, keys only. To allow a key anyway:
  #   users.users.${username}.openssh.authorizedKeys.keys = ["ssh-ed25519 AAAA... laptop"];
  services.openssh = {
    enable = true;
    openFirewall = false;
    settings = {
      PasswordAuthentication = false;
      KbdInteractiveAuthentication = false;
      PermitRootLogin = "no";
    };
  };

  # SSH client: an agent keeps your key unlocked for the whole login session, and the
  # first `git push`/`ssh` adds the key to it, so a passphrase is asked only once per login.
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes

      # GitHub uses the key sops puts in ~/.ssh/github_personal (modules/core/secrets.nix)
      Host github.com
        User git
        IdentityFile ~/.ssh/github_personal
        IdentitiesOnly yes
    '';
  };
}
