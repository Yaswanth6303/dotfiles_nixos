# Claude Code and herdr come from their official curl installers (see README step 5),
# install into ~/.local/bin and update themselves; nix-ld (nix-ld.nix) lets them run.
{pkgs, ...}: {
  # Put ~/.local/bin on PATH, where the curl installers put `claude` and `herdr`.
  environment.localBinInPath = true;

  environment.systemPackages = with pkgs; [
    # AI
    opencode # AI coding agent (tmux: Ctrl+A, Ctrl+O)

    # Editors and IDEs
    vscode
    zed-editor
    sublime4
    # Eclipse for Enterprise Java. Spring Tools: Help -> Eclipse Marketplace -> "Spring Tools".
    eclipses.eclipse-jee
    # IntelliJ IDEA: free core (Java, Kotlin, Maven, Gradle); Ultimate features (Spring, DB, web)
    # need a JetBrains subscription or trial. JDKs: point it at ~/.sdkman/candidates/java.
    jetbrains.idea

    # SSH
    termius # SSH client with saved hosts, snippets and cloud sync (account optional)

    # API and databases
    bruno
    beekeeper-studio
  ];

  # Sublime Text 4 still links OpenSSL 1.1 (end-of-life). Allowed for Sublime only.
  nixpkgs.config.permittedInsecurePackages = ["openssl-1.1.1w"];
}
