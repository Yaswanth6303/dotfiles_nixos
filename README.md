<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="https://shieldcn.dev/header/graph.svg?title=dotfiles_nixos&subtitle=NixOS+%2B+KDE+Plasma+6+flake+configuration&logo=nixos&mode=dark" />
    <img alt="dotfiles_nixos" src="https://shieldcn.dev/header/graph.svg?title=dotfiles_nixos&subtitle=NixOS+%2B+KDE+Plasma+6+flake+configuration&logo=nixos&mode=light" />
  </picture>
</p>

<p align="center">
  <a href="https://nixos.org"><img alt="NixOS 26.05" src="https://shieldcn.dev/badge/NixOS-26.05-5277C3.svg?logo=nixos&variant=secondary" /></a>
  <a href="https://kde.org/plasma-desktop"><img alt="KDE Plasma 6" src="https://shieldcn.dev/badge/KDE_Plasma-6-1D99F3.svg?logo=kde&variant=secondary" /></a>
  <a href="https://nixos.wiki/wiki/Flakes"><img alt="Nix Flakes" src="https://shieldcn.dev/badge/Nix-Flakes-7EBAE4.svg?logo=snowflake&variant=secondary" /></a>
  <a href="https://github.com/Yaswanth6303/dotfiles_nixos/actions/workflows/check.yml"><img alt="Config check" src="https://shieldcn.dev/github/ci/Yaswanth6303/dotfiles_nixos.svg?workflow=check.yml&variant=secondary" /></a>
  <a href="https://github.com/Yaswanth6303/dotfiles_nixos/commits/master"><img alt="Last commit" src="https://shieldcn.dev/github/last-commit/Yaswanth6303/dotfiles_nixos.svg?variant=secondary" /></a>
</p>

A complete NixOS desktop for development, defined in code. Install NixOS, clone
this repo, run one command, and the PC ends up with the same desktop, apps,
languages, terminal and settings every time.

## Contents

- [What you get](#what-you-get)
- [Words used in this guide](#words-used-in-this-guide)
- [Setting up a new PC](#setting-up-a-new-pc) (step by step)
- [Using this repo as your own](#using-this-repo-as-your-own) (if you are not me)
- [Daily use](#daily-use)
- [Updates](#updates)
- [Secrets](#secrets)
- [Repository layout](#repository-layout)
- [Troubleshooting](#troubleshooting)

## What you get

| Area        | Included                                                                              |
| ----------- | ------------------------------------------------------------------------------------- |
| Desktop     | KDE Plasma 6, PipeWire audio, Bluetooth, printing, fonts (JetBrains Mono + Nerd Fonts, Fira Code, Cascadia, Geist, Google Sans, Roboto, Merriweather, Libertinus, STIX, handwriting fonts, …; list in `modules/desktop/fonts/`) |
| Editor      | Neovim with my NvChad config (plugins, LSPs and formatters install on first start) |
| Terminal    | WezTerm and Ghostty (with configs), zsh (autosuggestions, syntax highlighting, fzf-tab, carapace), Starship prompt, Atuin, pay-respects, Yazi, tmux (with config and plugins), zoxide, direnv                 |
| CLI tools   | git, gh, lazygit, ripgrep, fd, fzf, bat (Tokyo Night theme), eza, btop, tldr, glow (Markdown in the terminal), yt-dlp, ddcutil (external monitor brightness)                      |
| Languages   | gcc, make, just, Node.js (nvm), pnpm, Bun, Python 3, uv, Lua, Rust (rustup), Go, Java (SDKMAN), LaTeX, Typst, language servers |
| Apps        | Firefox, Brave, Helium, Tor Browser, Thunderbird, Bitwarden, Obsidian, Ghostwriter (Markdown), Dropbox, VLC, OBS Studio, LocalSend, KDE Connect, Junction, ISO Image Writer (USB installers), KWeather, KClock, Joplin, KGpg (GnuPG keys), KRename (batch rename), Converseen (batch image convert), Filelight (disk usage), Kompare (diffs), KDE Partition Manager, KGet (downloads), JDownloader 2, screen text extraction (`Meta+Shift+T`), Kate, Craft Apps: PdfCraft (PDF), WordCraft (Word), GridCraft (Excel), DeckCraft (PowerPoint) |
| Chat        | Discord, Telegram, WhatsApp (ZapZap), Dino (XMPP), Jami (video calls) |
| Dev apps    | VS Code, Zed, Sublime Text, Eclipse (+ Spring Tools), IntelliJ IDEA, Android Studio (emulator for React Native / Flutter), Flutter + Dart, Termius (SSH), Obscura (headless browser for scraping / AI agents), Bruno, Beekeeper Studio, Claude Code and herdr (curl installers), opencode |
| Containers  | Docker + lazydocker (terminal UI); Kubernetes: kind (local clusters in Docker), kubectl, Helm, kubectx/kubens, k9s, Headlamp (GUI); Ansible + ansible-lint |
| Services    | Tailscale SSH (tailnet devices log in without keys), Tailscale, firewall                                                          |
| Safety net  | GitHub Actions on every push: formatting (alejandra), unused code (deadnix), anti-patterns (statix, `statix.toml`), and the whole config evaluated |
| Maintenance | Weekly auto-upgrade, weekly update pull request, old versions cleaned up (14 days kept), zram swap, max 10 boot entries |
| Extras      | Encrypted secrets (sops-nix), `nix-locate` package search                             |

## Words used in this guide

| Word           | Meaning                                                                                                     |
| -------------- | ----------------------------------------------------------------------------------------------------------- |
| **Flake**      | The `flake.nix` file. It is the entry point of this config and pins exact package versions in `flake.lock`. |
| **Rebuild**    | Applying the config. NixOS builds the whole system from these files.                                        |
| **Generation** | Each rebuild creates a new version of the system. Older ones stay in the boot menu so you can go back.      |
| **UEFI**       | The modern way PCs boot. Almost every PC from the last 10 years uses it.                                    |
| **LUKS**       | Disk encryption. Only relevant if you ticked "Encrypt system" in the installer.                             |

---

## Setting up a new PC

Takes about 30-60 minutes, mostly downloading. Follow the steps in order.

### Before you start

You need:

- A PC that boots with **UEFI**.
- At least **20 GB** of free disk (40 GB or more if you'll use Docker a lot).
- A USB stick (2 GB+) and an internet connection.
- Your **age key** (`keys.txt`, backed up in Bitwarden), or the old PC still running.
  It's needed in [step 3b](#step-3b-let-this-pc-unlock-the-secrets) so this PC can
  unlock the encrypted secrets (your GitHub SSH key).

### Step 1: Install NixOS

1. Download the **NixOS 26.05 graphical ISO** from <https://nixos.org/download/#nixos-iso>
   (older releases are at <https://releases.nixos.org>). Using **26.05** matters:
   it is the version this repo is pinned to. A newer one also works, see
   [Troubleshooting](#troubleshooting).
2. Write it to the USB stick with [balenaEtcher](https://etcher.balena.io) or
   [Ventoy](https://www.ventoy.net), boot the PC from it, and start the installer.
3. In the installer, choose:

   | Screen          | Choose                                                |
   | --------------- | ----------------------------------------------------- |
   | Desktop         | **KDE Plasma**                                        |
   | Username        | **`yswnthdev`** (exactly this, see the warning below) |
   | Password        | Anything you like. It stays your login password.      |
   | Unfree software | Either. This config allows it anyway.                 |
   | Partitions      | "Erase disk" is the simplest. Encryption is optional. |

   > **Warning:** the username must be `yswnthdev`, because that is the user this
   > config creates. With any other name, that user is deleted on the first rebuild
   > and you can't log in. Want your own name? Read
   > [Using this repo as your own](#using-this-repo-as-your-own) first.

4. When it finishes, remove the USB stick, reboot, and log in.

**Check that the PC booted with UEFI.** Open **Konsole** (the terminal, press the
Start/Meta key and type `konsole`) and run:

```bash
[ -d /sys/firmware/efi ] && echo "UEFI: OK" || echo "Legacy BIOS: this config won't boot"
```

> **Built for x86_64 (Intel/AMD) PCs.** The CPU type comes from
> `hardware-configuration.nix`, which you replace in step 3. On an ARM (aarch64) PC,
> remove `discord` from `modules/desktop/apps.nix` first (it has no ARM build). If the
> PC has an **NVIDIA** graphics card, see [NVIDIA graphics](#nvidia-graphics) before step 4.

### Step 2: Download this repo

Git isn't installed yet. This command gives you a temporary shell that has it
(plus the two tools step 3b needs):

```bash
nix-shell -p git sops ssh-to-age
```

Your prompt changes to `[nix-shell:~]$`. **Stay in this shell until step 4 is done.**
Now download the repo to `~/nix` (it has to be this folder, the shortcuts depend on it):

```bash
git clone https://github.com/Yaswanth6303/dotfiles_nixos.git ~/nix
cd ~/nix
```

### Step 3: Tell the config about this PC

Every PC has different disks. The installer wrote a file describing them;
copy it into the repo:

```bash
cp /etc/nixos/hardware-configuration.nix ~/nix/hosts/nixos/hardware-configuration.nix
```

Now run these two checks:

```bash
grep stateVersion /etc/nixos/configuration.nix
grep luks /etc/nixos/configuration.nix
```

**Check A: stateVersion.** The first command prints something like
`system.stateVersion = "26.05";`.

- If it says `"26.05"`: nothing to do.
- If it says anything else: open the host file with `nano ~/nix/hosts/nixos/default.nix`,
  change the `system.stateVersion` line to the same value, then save with
  **Ctrl+O, Enter** and exit with **Ctrl+X**.

**Check B: encryption.** The second command prints nothing if you didn't encrypt the
disk. Then you're done with this step.

If it printed lines like
`boot.initrd.luks.devices."luks-1234…".device = "/dev/disk/by-uuid/1234…";`,
the system needs them to unlock the disk at boot:

1. Open the host file: `nano ~/nix/hosts/nixos/default.nix`
2. Find the line `networking.hostName = "nixos";`.
3. Above it, type every line the `grep luks` command printed, exactly as shown.
4. Save with **Ctrl+O, Enter** and exit with **Ctrl+X**.

> If you skip this on an encrypted install, the PC stops at boot saying it can't
> find the disk. See [Troubleshooting](#troubleshooting) for how to recover.

**Check C: the screen.** `hosts/nixos/display.nix` makes text sharp on the old laptop's
RGB screen. Most laptop screens are RGB too, so normally keep it. If text on this PC shows
faint coloured edges (some OLED or rotated screens), delete that file and its line in
`hosts/nixos/default.nix`.

### Step 3b: Let this PC unlock the secrets

Your GitHub SSH key is stored in the repo **encrypted** (see [Secrets](#secrets)).
This new PC can't open it yet: it has to be added to the list of allowed PCs first.
**Skip this step and step 4 fails** with an error about `github_ssh_key` / sops.

**1. Create this PC's SSH host key** (normally made when the SSH server first starts,
which hasn't happened yet), and print it in the form sops uses:

```bash
sudo ssh-keygen -A
ssh-to-age < /etc/ssh/ssh_host_ed25519_key.pub
```

It prints one line starting with `age1…`. That's this PC's public key; it's safe to share.

**2. Add it to `.sops.yaml`** with `nano ~/nix/.sops.yaml`:

- **Replacing the old PC** (same `hosts/nixos`): replace the `age1…` on the `&nixos` line
  with the new one.
- **Keeping both PCs** (see [Adding another PC](#adding-another-pc)): add a new line under
  `keys:` such as `- &laptop age1…`, and add `*laptop` to the `age: [*me, *nixos]` list.

Save with **Ctrl+O, Enter**, exit with **Ctrl+X**.

**3. Re-encrypt the secrets for the new key.** This needs your **age key**. Pick one:

- **Old PC still running (easiest, nothing to copy):** make the same `.sops.yaml` edit
  there, then on the old PC run:
  ```bash
  cd ~/nix && sops updatekeys -y secrets/secrets.yaml
  git add -A && git commit -m "Allow new PC to decrypt secrets" && git push
  ```
  Back on the new PC: `cd ~/nix && git checkout .sops.yaml && git pull`.
- **No old PC:** copy `keys.txt` from Bitwarden onto this PC, then re-encrypt here:
  ```bash
  mkdir -p ~/.config/sops/age && nano ~/.config/sops/age/keys.txt   # paste, save, exit
  chmod 600 ~/.config/sops/age/keys.txt
  cd ~/nix && sops updatekeys -y secrets/secrets.yaml
  ```
  (Commit and push it in step 5, once GitHub login works.)

**4. Check it worked.** This prints only the secret names, never the values:

```bash
sops decrypt --extract '["github_ssh_key"]' secrets/secrets.yaml >/dev/null && echo "secrets: OK"
```

Without the age key on this PC, this check fails even when everything is right (only the
PC itself can decrypt, at boot). In that case just go on to step 4.

### Step 4: Apply the config

First, test that everything builds. This changes nothing on the system:

```bash
sudo nixos-rebuild build --flake ~/nix#nixos --option experimental-features "nix-command flakes"
```

It asks for your password and then downloads a lot (several GB), so it can take a while.
When it ends without a red `error:` line, apply it:

```bash
sudo nixos-rebuild switch --flake ~/nix#nixos --option experimental-features "nix-command flakes"
```

The `--option …` part is only needed this first time. After this, flakes are
turned on and the short commands in [Daily use](#daily-use) work.

Leave the temporary shell and reboot:

```bash
exit
reboot
```

When you log in after the reboot, your desktop is set up automatically: Breeze Dark
theme, wallpaper, the bottom panel, Konsole and VS Code fonts, VS Code extensions (~110,
downloaded in the background after the first login: give it a few minutes, then reload VS Code)
([Plasma desktop settings](#plasma-desktop-settings-theme-panel-wallpaper)).
Touchpad settings, the battery percentage and Dolphin previews aren't part of the config: see Step 5.1.
If the panel still looks like the default one, log out and back in once.

### Step 5: Finish up

After logging back in, open Konsole and do these once:

1. **Sign in to apps.** These need your accounts, so they can't be automatic:
   - **Dropbox** starts by itself and opens a browser window to link your account
     (if it doesn't: `systemctl --user start dropbox`). `~/Dropbox` then syncs.
   - **IntelliJ IDEA**, **Termius**, **Bitwarden**, **Obsidian**, **Joplin**, chat apps: sign in when
     you first open them.
   - **Touchpad (natural scrolling):** _System Settings → Input & Output → Mouse & Touchpad →
     Touchpad_, tick **Invert scroll direction (Natural scrolling)**, then **Apply**.
     Tap-to-click and pointer speed are on the same page.
   - **Battery percentage:** right-click the battery icon in the panel (bottom right) →
     _Configure Power and Battery…_, tick **Show percentage**, then **Apply**.
   - **Dolphin previews (thumbnails):** in Dolphin, _☰ menu → Configure Dolphin… → Interface →
     Previews_, tick every file type you want previews for (PDF, videos, audio, ebooks, RAW
     photos, text files, …), then **OK**. The plugins are already installed. For previews of
     what's inside folders, tick **Folders** in that list first; then *Show previews for
     folders* below it can be ticked.
   - **JDownloader 2:** the first start downloads it (~5 MB), then it updates itself.

   (All terminals already use JetBrains Mono with Nerd Font icons; nothing to set.)
2. **Rust.** Install the compiler (rustup is installed, the toolchain is not;
   rust-analyzer comes from Mason in Neovim):
   ```bash
   rustup default stable
   ```
3. **Git identity.** Needed before you can commit anything:
   ```bash
   git config --global user.name "Your Name"
   git config --global user.email "you@example.com"
   ```
4. **GitHub login.** `git push` over SSH already works: your GitHub SSH key came
   from the secrets (`~/.ssh/github_personal`). Check with `ssh -T git@github.com`
   (it greets you by username). For the `gh` CLI (PRs, issues), also run:
   ```bash
   gh auth login
   ```
   Pick **GitHub.com → SSH → skip uploading a key** (choose `github_personal` or
   "Skip") **→ Login with a web browser**. Don't generate a new key.
5. **Save this PC's hardware file** to the repo (repo owner only; this replaces the
   previous PC's file, see [Adding another PC](#adding-another-pc) to keep both):
   ```bash
   cd ~/nix
   git remote set-url origin git@github.com:Yaswanth6303/dotfiles_nixos.git
   git add -A
   git commit -m "Use hardware config for new PC"
   git push
   ```
6. **Java (SDKMAN).** Install SDKMAN (skipped if it's already there), then a JDK:
   ```bash
   ls ~/.sdkman 2>/dev/null || curl -s "https://get.sdkman.io?rcupdate=false" | bash
   ```
   Open a new terminal, then install Java, Maven and Gradle:
   ```bash
   sdk install java
   sdk install maven
   sdk install gradle
   java -version && mvn -version && gradle --version
   ```
   Other versions side by side: `sdk list java` to see them,
   `sdk install java <version>` to add one, `sdk use java <version>` to switch in
   the current terminal (same for `maven` and `gradle`).
   `rcupdate=false` stops the installer from editing `~/.zshrc`/`~/.bashrc`;
   this config already loads SDKMAN in every shell. Do this before step 11 so
   Mason can install the Java tools.
7. **Node.js (nvm).** Install nvm (latest release, skipped if it's already there),
   then the current LTS Node.js:
   ```bash
   [ -d ~/.nvm ] || { git clone https://github.com/nvm-sh/nvm.git ~/.nvm && git -C ~/.nvm checkout "$(git -C ~/.nvm describe --abbrev=0 --tags)"; }
   ```
   Open a new terminal, then:
   ```bash
   nvm install --lts
   nvm alias default 'lts/*'
   node --version && npm --version
   ```
   Other versions: `nvm install 20`, then `nvm use 20` to switch in the current
   terminal. A project's `.nvmrc` file is picked up by `nvm use`. Do this before
   step 11 so Mason can install its npm-based tools.
8. **Tailscale.** Connect this PC to your tailnet (opens a login link). Tailscale SSH is
   switched on by the config, so your other tailnet devices can then `ssh yswnthdev@<this-pc>`:
   ```bash
   sudo tailscale up
   tailscale status
   ```
9. **Claude Code and herdr.** Both come from their official installers, put the
   program in `~/.local/bin` (already on your PATH) and keep themselves up to date:
   ```bash
   curl -fsSL https://claude.ai/install.sh | bash
   curl -fsSL https://herdr.dev/install.sh | sh
   ```
   Open a new terminal, then `claude` to log in and `herdr --version` to check.
   Update later with `claude update` and `herdr update`.
10. **tmux plugins.** Install the plugin manager, then the plugins:
   ```bash
   git clone https://github.com/tmux-plugins/tpm ~/.config/tmux/plugins/tpm
   tmux
   ```
   Inside tmux press **Ctrl+A**, then **Shift+I**, and wait until it says the
   plugins are installed.
11. **Neovim plugins.** Run `nvim` once. It installs all plugins, language servers
   and formatters by itself (first start takes a few minutes; wait until the
   Lazy and Mason windows finish, then restart `nvim`).
12. **Mobile development (only if you need it).** Android Studio, Flutter and the
   tools are installed; the Android SDK and the emulator are downloaded once:
   1. Open **Android Studio** → **Standard** setup (installs the SDK into `~/Android/Sdk`).
   2. **Device Manager → Create device** → a Pixel → an **x86_64** system image → Finish.
   3. JDK 17 for React Native's Android builds (Flutter uses Android Studio's own JDK):
      `sdk install java 17.0.x-tem` (exact version from `sdk list java | grep 17`), then in
      each React Native project `sdk env init` and set `java=` to that version in `.sdkmanrc`.
   4. Flutter: `flutter doctor --android-licenses` (answer `y`), then `flutter doctor`.

### Check that everything works

```bash
echo $SHELL                        # ends in /zsh
readlink ~/.config/nvim            # /home/yswnthdev/nix/config/nvim
readlink ~/.config/tmux/tmux.conf  # /home/yswnthdev/nix/config/tmux/tmux.conf
bat ~/nix/flake.nix                # Tokyo Night colours
java -version && mvn -version && gradle --version && node --version && cargo --version && go version && typst --version
```

If a line doesn't print what the comment says, see [Troubleshooting](#troubleshooting).

That's it. The setup is complete.

---

## Using this repo as your own

If you are not me, fork the repo on GitHub, then change these before
[Step 4](#step-4-apply-the-config):

| What               | File                         | Change                                                                                                         |
| ------------------ | ---------------------------- | -------------------------------------------------------------------------------------------------------------- |
| Username           | `flake.nix`                  | `username = "yswnthdev";` (used everywhere else automatically)                                                  |
| Full name          | `users/default.nix`          | `description = "Yaswanth Gudivada";`                                                                           |
| Time zone          | `modules/core/locale.nix`    | `time.timeZone`, e.g. `"Europe/Berlin"` ([list](https://en.wikipedia.org/wiki/List_of_tz_database_time_zones)) |
| Language / formats | `modules/core/locale.nix`    | `en_IN` → e.g. `en_US.UTF-8` (and `LC_CTYPE`)                                                                                   |
| Keyboard layout    | `modules/desktop/plasma.nix` | `layout = "us";`                                                                                               |
| Repo URL           | Steps 2 and 5 of this README, `modules/core/auto-upgrade.nix` | Use your fork's URL                                                    |

Then use **your** username in the installer (Step 1) instead of `yswnthdev`.
After editing, run `git add -A` in `~/nix` so the flake sees your changes.

---

## Daily use

After the first setup, use these shortcuts in any terminal:

| Shortcut  | What it does                                                                 |
| --------- | ---------------------------------------------------------------------------- |
| `build`   | Checks that your changes build, without applying them                        |
| `rebuild` | Applies your changes                                                         |
| `update`  | Updates all packages and pinned apps to the latest versions (then run `build` and `rebuild`) |
| `nconf`   | Opens the host config in Neovim                                              |
| `nflake`  | Opens `flake.nix` in Neovim                                                  |
| `lg`      | Opens lazygit                                                                |
| `ls` / `l` | Lists files with icons / with details, git status and hidden files           |
| `lt` / `ltree` | Shows a folder tree, 2 levels deep (with / without details)                  |
| `y`       | Opens Yazi; on quit, the terminal moves to the folder you were in                                                                |
| `cl`      | Clears the screen                                                            |
| `e`       | Closes the terminal                                                          |

Also available, same as on macOS:

| Group | Shortcuts |
|---|---|
| Git | `gst` status, `gadd` add, `ga` add -p, `gc "msg"` commit, `gca "msg"` commit all, `gp` push, `gpu` pull, `gco` checkout, `gcoall` discard changes, `gb` / `gba` branches, `gdiff`, `glog` graph log, `gr` remote, `gre` reset |
| Dev | `nd` / `bd` / `pd` run dev with npm / bun / pnpm, `ci` cargo init, `cr` cargo run, `k` kubectl |
| Navigation | `cd` uses zoxide (jumps to frequent folders), `fzf-preview` fuzzy-find files with previews |
| Shell | **Ctrl+R** history (Atuin), **Ctrl+T** find file, **Alt+C** jump to folder, **Tab** fuzzy completion (fzf-tab), `f` fix the last failed command |

### Docker and Kubernetes

| Command | What it does |
| --- | --- |
| `lazydocker` | Containers, logs, images and volumes in one screen |
| `kind create cluster` | Starts a local Kubernetes cluster inside Docker; `kubectl` switches to it |
| `kind delete cluster` | Removes it (nothing runs when there's no cluster) |
| `k get pods -A` | kubectl (`k` is its alias) |
| `k9s` | Terminal UI for the cluster: pods, logs, restarts |
| `kubectx` / `kubens` | Switch cluster / namespace |
| `helm install …` | Install apps from Helm charts |
| Headlamp (app menu) | Desktop GUI for the cluster |

To use an image you built locally in kind: `kind load docker-image myapp:dev`.

### Making a change

Example: installing a new program.

1. Find its name on <https://search.nixos.org/packages>.
2. Add it to the list in `~/nix/modules/core/packages.nix`.
3. Run `build`. If there's no error, run `rebuild`.
   (After a push, the **Actions** tab on GitHub also shows whether the config is valid.)
4. Save it to GitHub:
   ```bash
   cd ~/nix && git add -A && git commit -m "Add <program>" && git push
   ```

> Always `git add` new files before `build`. Flakes ignore files git doesn't know about.

To change the prompt or terminal look, edit `config/starship/starship.toml` or
`config/wezterm/wezterm.lua`, `config/ghostty/config` or `config/yazi/`, then `rebuild`. Editing the copies in `~/.config`
has no effect.

Neovim and tmux are different: `~/.config/nvim` and `~/.config/tmux/tmux.conf`
link straight to `config/nvim` and `config/tmux/tmux.conf` in the repo, so edits
work immediately (in tmux, **Ctrl+A** then **r** reloads). No rebuild needed, but
commit them like any other change.

### Undoing a bad change

Every rebuild keeps the previous version. If something breaks:

- **System still works:** run `sudo nixos-rebuild switch --rollback`.
- **System won't start:** reboot, pick an older entry in the boot menu, then run
  the command above.

Versions older than 14 days are deleted automatically every week.

---

## Updates

Updates run by themselves, with a check before anything reaches your PC:

1. **Every Sunday**, GitHub updates `flake.lock` (new package versions) and the pinned apps (Craft Apps, Helium, Obscura), checks that the
   whole config still works with them, and opens a pull request
   *"Weekly update: flake.lock and pinned apps"*.
2. **You merge it** on GitHub when you're happy (or close it to skip that week).
3. **Within a week**, each PC downloads the new config from GitHub and installs it.
   It takes effect at the **next reboot**, so nothing changes under you mid-session.

To get the update right away instead: `git pull` in `~/nix`, then `rebuild`.
To update without waiting for Sunday: run `update`, then `build` and `rebuild`, and
commit `flake.lock`.

> The auto-upgrade installs what's on GitHub, so **push your changes**. Anything only
> on the PC is replaced at the next auto-upgrade until it's pushed.

One-time GitHub setting so the pull request can be created: repo **Settings → Actions →
General → Workflow permissions**, tick **"Allow GitHub Actions to create and approve
pull requests"**.

## Secrets

Passwords and API keys can live in the repo **encrypted** with
[sops-nix](https://github.com/Mic92/sops-nix). Each PC decrypts them with its own SSH
host key at boot; on GitHub they're unreadable.

Already set up in this repo:

| File | What it is |
| --- | --- |
| `.sops.yaml` | Who can decrypt: your personal key (`&me`) and this PC's host key (`&nixos`). Public keys only. |
| `secrets/secrets.yaml` | The encrypted secrets. Currently: `github_ssh_key` (your GitHub SSH private key). |
| `~/.config/sops/age/keys.txt` | Your **private** key, never committed. Lets you edit secrets. |

> **Back up `~/.config/sops/age/keys.txt`** (e.g. in Bitwarden). Without it you can't edit
> secrets on a new PC; the PCs themselves still decrypt with their host keys.

**Adding a secret:**

1. `sops ~/nix/secrets/secrets.yaml`, add e.g. `github_token: ghp_...` and save.
   The file stays encrypted on disk.
2. In `modules/core/secrets.nix`, declare it:
   ```nix
   sops.secrets.github_token.owner = username; # omit `.owner = username` for root-only
   ```
3. `git add -A`, `build`, `rebuild`. The value is now in `/run/secrets/github_token`.

**Stored secrets and where they end up:**

| Secret | Appears at | Used by |
| --- | --- | --- |
| `github_ssh_key` | `~/.ssh/github_personal` | `git push`/`pull` to GitHub (host set in `modules/services/openssh.nix`) |

**On a new PC** (or after reinstalling, since the host key changes), follow
[step 3b](#step-3b-let-this-pc-unlock-the-secrets) before the first rebuild.

---

## Repository layout

Every folder in `modules/` has a `default.nix` that lists its files, so the host only names
folders. Every `.nix` file starts with a one-line comment saying what it's for. To add a
setting, find the folder it belongs to, add it to a file there (or a new file listed in that
folder's `default.nix`), `git add -A`, `build`, `rebuild`.

```
.
├── flake.nix                     entry point; sets your username
├── flake.lock                    exact package versions (weekly pull request or `update`)
├── .github/workflows/            config check on every push; weekly update pull request
├── hosts/nixos/
│   ├── default.nix               this PC: which module folders, hostname, stateVersion
│   ├── display.nix               this PC's screen: RGB subpixel text
│   └── hardware-configuration.nix  this PC's disks (replaced on every new PC)
├── modules/
│   ├── core/                     boot, Nix, locale, network, CLI basics, zram, secrets, upgrades
│   ├── desktop/                  Plasma, WezTerm, Ghostty, desktop apps
│   │   ├── fonts/                fonts: nixpkgs (default.nix), Google Fonts files (google.nix), dafont (dafont.nix)
│   │   └── craft-apps/           Pdf/Word/Grid/DeckCraft (default.nix = recipe, apps.json = versions)
│   ├── development/              languages, editors/IDEs, Java (SDKMAN), Node (nvm), Kubernetes, Ansible, Android, nix-ld
│   │   └── obscura/              Obscura headless browser (default.nix = recipe, app.json = version)
│   ├── hardware/                 audio, firmware, Bluetooth; nvidia.nix is opt-in
│   ├── services/                 SSH, printing, Tailscale
│   ├── shell/                    zsh, aliases, Starship, Neovim, tmux, bat, Yazi, direnv/zoxide
│   └── virtualisation/           Docker, lazydocker
├── users/default.nix             your user account
├── modules/home/                 Home Manager: Plasma settings (plasma-settings.nix), VS Code (vscode.nix, vscode-extensions.nix)
├── assets/wallpapers/            wallpaper used by modules/home/plasma-settings.nix
├── scripts/update-apps.sh       bumps pinned apps (Craft Apps, Helium, Obscura) to their latest releases
├── secrets/secrets.yaml          encrypted secrets (see Secrets); .sops.yaml says who can decrypt
├── docs/secrets.typ (+ .pdf)     how the secrets work, with examples
└── config/                       app config files, used as-is
    ├── starship/starship.toml
    ├── wezterm/wezterm.lua
    ├── yazi/                     yazi.toml, keymap.toml, theme.toml, flavors
    ├── ghostty/config
    ├── nvim/                     Neovim (NvChad), linked live, not copied
    ├── tmux/tmux.conf            tmux, linked live, not copied
    └── bat/themes/               bat colour theme
```

### NVIDIA graphics

Intel and AMD graphics work as they are. For an NVIDIA card (x86_64 PCs):

1. In `hosts/nixos/default.nix`, remove the `#` in front of
   `../../modules/hardware/nvidia.nix`.
2. In `modules/hardware/nvidia.nix`, set `open = false;` if the card is older than
   RTX 20xx / GTX 16xx.
3. Laptops with both Intel/AMD and NVIDIA graphics also need PRIME, see the link
   in that file.
4. `build`, then `rebuild`, then reboot.

### Craft Apps (PdfCraft, WordCraft, GridCraft, DeckCraft)

The [Craft Apps](https://getartcraft.com/apps) are open-source desktop apps in pure Rust
(PdfCraft: PDF reader/editor, WordCraft: word processor like Word, GridCraft: spreadsheet
like Excel, DeckCraft: presentations like PowerPoint). They aren't in nixpkgs, so
`modules/desktop/craft-apps/` installs their official prebuilt Linux releases from GitHub,
each pinned with a checksum. One shared recipe builds them all; each app is just one entry
in the `apps` list. No ArtCraft, launcher or account is needed. Each app comes with its
command-line tool too (`pdfcraft-cli`, `wordcraft-cli`, `gridcraft-cli`, `deckcraft-cli`).

After a rebuild, run `kbuildsycoca6` (or log out and back in) for new apps to appear in the menu.

**Updates are automatic, through the weekly pull request.** Versions and checksums live in
`modules/desktop/craft-apps/apps.json`. `scripts/update-apps.sh` checks each app's latest
GitHub release and bumps its version and checksum. It runs in the Sunday
"Weekly update" pull request (see [Updates](#updates)) and in the `update` shortcut, so new
versions arrive with the nixpkgs updates: merge the PR, or `update` + `rebuild` locally.

**To add another app** (e.g. `photocraft`, see <https://github.com/storytold>): add it to
`craft-apps/apps.json` with an old version and an empty hash, then run the script, which fills both in:

```json
"photocraft": { "version": "0.0.0", "hash": "", "description": "Photo editor" }
```

```bash
cd ~/nix && scripts/update-apps.sh && git add -A && build && rebuild
```

### Plasma desktop settings (theme, panel, wallpaper)

Your Plasma setup is declared in `modules/home/plasma-settings.nix` and applied on every rebuild by
[plasma-manager](https://github.com/nix-community/plasma-manager) on top of
[Home Manager](https://github.com/nix-community/home-manager), which runs as part of NixOS
(`modules/home/default.nix`), so there's nothing extra to install or run. A new PC gets:

- Breeze Dark global theme, colours, icons and cursor
- Wallpaper on desktop and lock screen (`assets/wallpapers/lighthouse.jpg`)
- The bottom floating panel with its widgets and pinned apps
- Night Light off by default (constant mode when turned on), KRunner on `Meta+Space`
- `Meta+Shift+T`: select part of the screen and its text is copied to the clipboard (OCR,
  `modules/desktop/extract-text.nix`; English, more languages are listed there)
- `Meta+Shift+K`: turn the laptop keyboard off/on while using an external keyboard
  (`laptop-keyboard` in a terminal does the same). Logging out always turns it back on.
  While it's off the lock screen ignores it too, so turn it back on before walking away if
  the external keyboard might run out of battery. If it says "not found" on another laptop,
  `laptop-keyboard --list` shows the keyboard names: set the right one in
  `modules/desktop/laptop-keyboard.nix`
- Konsole: JetBrainsMono Nerd Font, size 16
- VS Code (`modules/home/vscode.nix`): theme, icons, editor and terminal fonts, format on save,
  and its extensions (list in `modules/home/vscode-extensions.nix`, installed from the
  Marketplace if missing, at login and after a rebuild that changes the list; progress:
  `journalctl --user -u vscode-extensions`). Settings are merged into `settings.json`, so VS
  Code can still save your own changes; to keep a new setting on new PCs add it to
  `vscode.nix`, a new extension to `vscode-extensions.nix`

Only what's listed in that file is managed; other changes you make in System Settings stay.
To make a new change permanent, add it to `plasma-settings.nix`. `nix run github:nix-community/plasma-manager#rc2nix`
prints every Plasma setting currently set, to copy from. Theme and panel changes apply at the
next login.

### Helium browser

[Helium](https://helium.computer) (private, Chromium-based) isn't in nixpkgs.
`modules/desktop/helium/` wraps its official AppImage from
[imputnet/helium-linux](https://github.com/imputnet/helium-linux/releases), pinned with a
checksum in `app.json` (no third-party flake: a browser sees your passwords and sessions).
It updates like the Craft Apps: `scripts/update-apps.sh` bumps `app.json` in the weekly update
pull request and in `update`. Merge those PRs promptly: Chromium gets security fixes often.

### Obscura (headless browser)

[Obscura](https://obscura.sh) is a headless browser for web scraping and AI agents (no window).
It isn't in nixpkgs 26.05, so `modules/development/obscura/` installs the official release from
[h4ckf0r0day/obscura](https://github.com/h4ckf0r0day/obscura/releases) (standard build:
rendering, no stealth), pinned in `app.json` and updated by `scripts/update-apps.sh` like Helium.

```bash
obscura fetch https://example.com --eval "document.title"   # quick test
obscura serve                                               # CDP server on port 9222 for Puppeteer / Playwright
```

To pin another app from GitHub releases the same way, add an entry with `repo` and `asset`
(see the comment at the top of `scripts/update-apps.sh`) and list its JSON file there.

### Adding another PC

To keep several PCs in one repo instead of replacing the hardware file:

1. Copy `hosts/nixos` to `hosts/<pc-name>` and put that PC's
   `hardware-configuration.nix` in it.
2. In `hosts/<pc-name>/default.nix`, set `networking.hostName = "<pc-name>";`.
3. In `flake.nix`, add next to the existing entry:
   ```nix
   nixosConfigurations.<pc-name> = nixpkgs.lib.nixosSystem {
     specialArgs = {inherit username inputs;};
     modules = [./hosts/<pc-name>];
   };
   ```
4. On that PC, use `#<pc-name>` instead of `#nixos` in the first-install commands
   (`build` and `rebuild` pick the host by hostname automatically). Add its host key to
   `.sops.yaml` too, see [Secrets](#secrets).

---

## Troubleshooting

| Problem                                                      | Fix                                                                                                                                                                                                                                  |
| ------------------------------------------------------------ | ------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------ |
| `experimental Nix feature 'flakes' is disabled`              | You're on the first build. Add `--option experimental-features "nix-command flakes"` to the command.                                                                                                                                 |
| `error: path '…' does not exist` or a new file is ignored    | Run `git add -A` in `~/nix`, then build again.                                                                                                                                                                                       |
| `git: command not found` in steps 2–4                        | You left the temporary shell. Run `nix-shell -p git` again.                                                                                                                                                                          |
| Error mentions `vscode` or `bruno` "not available" (ARM PCs) | Delete that line from `modules/development/apps.nix` and build again.                                                                                                                                                                |
| Installed a newer NixOS than 26.05                           | Keep the installer's `stateVersion` (step 3), and in `flake.nix` change `nixos-26.05` to your version (e.g. `nixos-26.11`). Then run `nix flake update --extra-experimental-features "nix-command flakes"` in `~/nix` before step 4. |
| Step 4 fails mentioning `sops`, `github_ssh_key` or "failed to decrypt" | This PC's key isn't allowed to open the secrets yet. Do [step 3b](#step-3b-let-this-pc-unlock-the-secrets), then build again. |
| `ssh -T git@github.com` says `Permission denied (publickey)` | Check `ls -l ~/.ssh/github_personal` points to `/run/secrets/github_ssh_key` (sops-nix replaces any normal file there at each rebuild). If it doesn't, run `sudo systemctl status sops-install-secrets` or check the `rebuild` output for sops errors. |
| Can't log in after the first rebuild                         | The installer username wasn't `yswnthdev`. Reboot, pick an older entry in the boot menu, log in, then fix the username as in [Using this repo as your own](#using-this-repo-as-your-own).                                            |
| Boot stops saying it can't find the disk                     | Encryption lines are missing (step 3, check B). Reboot, pick an older boot entry, add the lines, `rebuild`.                                                                                                                          |
| Neovim/tmux don't use the repo config | `~/.config/nvim` or `~/.config/tmux/tmux.conf` already existed, so the link wasn't made. Move it away (`mv ~/.config/nvim ~/.config/nvim.bak`), then `rebuild`. |
| `java` / `mvn` / `gradle`: command not found | SDKMAN or the JDK isn't installed yet, or the terminal is older than the install. Do step 5.6, then open a new terminal. |
| `node` / `npm`: command not found | nvm or Node.js isn't installed yet, or the terminal is older than the install. Do step 5.7, then open a new terminal. |
| `java` fails with "No such file or directory" | The downloaded JDK can't find its system libraries. Check `programs.nix-ld.enable = true;` is in `modules/development/nix-ld.nix` and you have rebuilt since. |
| A Mason tool (e.g. marksman) or other downloaded program crashes with `Couldn't find a valid ICU package` or `cannot open shared object file` | It needs a library NixOS doesn't provide by default. Add it to `programs.nix-ld.libraries` in `modules/development/nix-ld.nix` (ICU is already there), `rebuild`, then open a new terminal / restart Neovim. |
| `readlink ~/.config/nvim` prints nothing | `~/.config/nvim` is a normal folder, not the link. `mv ~/.config/nvim ~/.config/nvim.bak`, then `rebuild`. |
| Prompt shows boxes instead of icons | The terminal isn't using a **Nerd Font** (plain JetBrains Mono has no icons). Konsole and VS Code are set automatically; in VS Code, a project's `.vscode/settings.json` can override the font, so remove any `terminal.integrated.fontFamily` there. Other terminals: pick **JetBrainsMono Nerd Font**. |
| `permission denied` when running `docker`                    | Log out and back in once, so your user's Docker access takes effect.                                                                                                                                                                 |
| Disk is getting full                                         | `sudo nix-collect-garbage -d` (removes old versions) and `docker system prune -a`.                                                                                                                                                   |
