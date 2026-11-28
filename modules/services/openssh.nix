{...}: {
  # SSH server: log in to this PC from other machines (port 22 is opened automatically).
  services.openssh.enable = true;

  # SSH client: an agent keeps your key unlocked for the whole login session, and the
  # first `git push`/`ssh` adds the key to it, so a passphrase is asked only once per login.
  programs.ssh = {
    startAgent = true;
    extraConfig = ''
      AddKeysToAgent yes
    '';
  };
}
