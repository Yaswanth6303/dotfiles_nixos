// Secrets in this NixOS repo (sops-nix): what it is, how it works, how to use it.
// Build the PDF:  typst compile docs/secrets.typ

#set document(title: "Secrets in the NixOS config", author: "Yaswanth Gudivada")
#set page(paper: "a4", margin: (x: 2cm, y: 2.2cm), numbering: "1 / 1", number-align: center)
#set text(font: "DejaVu Sans", size: 10pt, lang: "en")
#set par(justify: false, leading: 0.7em, spacing: 1.1em)
#set heading(numbering: "1.1")
#show heading.where(level: 1): it => {
  v(0.8em)
  text(size: 15pt, fill: rgb("#1e3a8a"), it)
  v(0.2em)
}
#show heading.where(level: 2): it => {
  v(0.4em)
  text(size: 12pt, fill: rgb("#1e40af"), it)
}
#show raw: set text(font: "JetBrains Mono", size: 8.8pt)
#show raw.where(block: true): it => block(
  width: 100%, fill: rgb("#f4f5f7"), stroke: (left: 2.5pt + rgb("#94a3b8")),
  inset: (x: 10pt, y: 8pt), radius: 3pt, it,
)
#show raw.where(block: false): it => box(
  fill: rgb("#eef0f3"), inset: (x: 3pt), outset: (y: 3pt), radius: 2pt, it,
)
#set table(stroke: 0.5pt + rgb("#cbd5e1"), inset: 7pt)
#show table.cell.where(y: 0): set text(weight: "bold")

#let note(title, body, color: rgb("#2563eb")) = block(
  width: 100%, fill: color.lighten(90%), stroke: (left: 3pt + color),
  inset: 10pt, radius: 3pt,
)[#text(weight: "bold", fill: color)[#title] \ #body]
#let tip(body) = note("Tip", body, color: rgb("#16a34a"))
#let warn(body) = note("Important", body, color: rgb("#dc2626"))

#let step(n, body) = grid(
  columns: (22pt, 1fr), gutter: 8pt,
  align(center + horizon, circle(radius: 9pt, fill: rgb("#1e40af"))[
    #set align(center + horizon)
    #text(fill: white, weight: "bold", size: 9pt)[#n]
  ]),
  align(horizon, body),
)

#let flowbox(body, color: rgb("#1e40af")) = box(
  width: 100%, fill: color.lighten(88%), stroke: 0.8pt + color,
  inset: 8pt, radius: 4pt, align(center, body),
)
#let arrow = align(center, text(size: 14pt, fill: rgb("#64748b"))[↓])

// ---------------------------------------------------------------------------
// Title
// ---------------------------------------------------------------------------
#align(center)[
  #v(1em)
  #text(size: 24pt, weight: "bold", fill: rgb("#1e3a8a"))[Secrets in the NixOS config]
  #v(0.2em)
  #text(size: 12pt, fill: rgb("#475569"))[Keeping passwords, tokens and keys in a public repo, safely, with sops-nix]
  #v(0.4em)
  #text(size: 9pt, fill: rgb("#64748b"))[Repo: `~/nix` · Module: `modules/core/secrets.nix`]
]
#v(1em)

#outline(indent: 1.5em, depth: 2)

#pagebreak()

// ---------------------------------------------------------------------------
= The problem
// ---------------------------------------------------------------------------

This NixOS config lives in a *public* GitHub repo. Everything about the PC is written
in `.nix` files: apps, settings, users. But some things must stay private: a GitHub
SSH key, API tokens, passwords.

The obvious way would be to write the secret straight into a module:

```nix
# Never do this
environment.variables.GITHUB_TOKEN = "ghp_abc123realtoken";
```

That leaks it in two places:

+ *On GitHub.* Anyone can read the repo, and bots scan public repos for tokens within minutes.
+ *In the Nix store.* Every file in `/nix/store` can be read by every user and program on
  the PC, and old system versions keep it there.

*sops-nix* solves this: secrets are stored in the repo *encrypted*, and are only turned
back into readable text on the PC itself, at boot, in memory.

// ---------------------------------------------------------------------------
= The big idea: a locked box
// ---------------------------------------------------------------------------

Think of `secrets/secrets.yaml` as a *locked box*:

- The box is kept in the repo, on GitHub, for everyone to see. Without a key it's useless.
- Inside are your secrets (right now: your GitHub SSH key).
- Exactly *two keys* can open it:

#table(
  columns: (auto, 1fr, 1fr),
  [Key], [Where it lives], [Who uses it, and when],
  [*Your personal key* \ (age key)], [`~/.config/sops/age/keys.txt` \ never in the repo],
  [*You*, to view and change secrets with the `sops` command.],
  [*The PC's key* \ (SSH host key)], [`/etc/ssh/ssh_host_ed25519_key` \ only root can read it],
  [*The PC*, automatically, at every boot and rebuild.],
)

Each key has two halves:

- The *public half* (starts with `age1…`) can only *lock*. It's safe to share, so both
  public halves are written in `.sops.yaml`.
- The *private half* can *unlock*. It never leaves its machine (and your personal one is
  backed up in Bitwarden).

#warn[
  `~/.config/sops/age/keys.txt` is your *master key*. Without it you can't change secrets
  or let a new PC in. *Keep a copy in Bitwarden.* Never commit it, never paste it anywhere else.
]

// ---------------------------------------------------------------------------
= The files
// ---------------------------------------------------------------------------

#table(
  columns: (auto, auto, 1fr),
  [File], [In git?], [What it is],
  [`.sops.yaml`], [Yes], [Who may unlock the box: the public halves of your key (`&me`) and the PC's key (`&nixos`).],
  [`secrets/secrets.yaml`], [Yes], [The box: secret *names* in plain text, *values* encrypted.],
  [`modules/core/secrets.nix`], [Yes], [Tells NixOS which secrets to unlock and where to put each one.],
  [`~/.config/sops/age/keys.txt`], [*Never*], [Your private age key. Lets you edit secrets.],
  [`/run/secrets/…`], [No], [The unlocked secrets, created at boot. In memory only, gone at shutdown.],
)

What the box looks like on GitHub. The name is visible, the value is scrambled:

```yaml
github_ssh_key: ENC[AES256_GCM,data:k3Jf9aQ...,iv:...,tag:...,type:str]
sops:
    age:
        - recipient: age126rjj...   # your key
        - recipient: age1rvvch...   # this PC's key
```

And `.sops.yaml`, the list of who may unlock it:

```yaml
keys:
  - &me    age126rjjhd35v9ldskexln4l69p5xnef0net5d32smyqe0pay3ju4dqf72vn8
  - &nixos age1rvvch3cwp696rc824u9tr778u5zehzzfjad90gmxv4yadrqr0sxsjwmtsy
creation_rules:
  - path_regex: secrets/.*\.yaml$
    key_groups:
      - age: [*me, *nixos]
```

// ---------------------------------------------------------------------------
= How it works
// ---------------------------------------------------------------------------

== When you edit a secret

#block(breakable: false)[
#flowbox[You run `sops secrets/secrets.yaml`]
#arrow
#flowbox[sops unlocks it with *your key* (`keys.txt`) and opens it in Neovim, as plain text]
#arrow
#flowbox[You change something, save, and quit]
#arrow
#flowbox[sops locks it again for *both* keys and writes it back, encrypted]
#arrow
#flowbox(color: rgb("#16a34a"))[You commit and push. GitHub only ever sees the encrypted file.]
]

== When the PC boots or rebuilds

#block(breakable: false)[
#flowbox[NixOS starts, or you run `rebuild`]
#arrow
#flowbox[sops-nix unlocks `secrets.yaml` with *the PC's own key* (no password, no typing)]
#arrow
#flowbox[Each secret listed in `secrets.nix` is written to `/run/secrets/<name>` \ with the owner and permissions you chose (in memory, never on disk)]
#arrow
#flowbox[If a `path` is set, a link is made there, e.g. `~/.ssh/github_personal`]
#arrow
#flowbox(color: rgb("#16a34a"))[Programs read the file: `git push` uses the SSH key, etc.]
]

#tip[
  Your Nix code only ever contains the *path* of a secret (`/run/secrets/github_ssh_key`),
  never its value. That's why the Nix store stays clean.
]

// ---------------------------------------------------------------------------
= What's stored right now
// ---------------------------------------------------------------------------

#table(
  columns: (auto, auto, 1fr),
  [Secret name], [Appears at], [Used for],
  [`github_ssh_key`], [`~/.ssh/github_personal`], [`git push` / `git pull` to GitHub over SSH],
)

The matching Nix code in `modules/core/secrets.nix`:

```nix
sops.defaultSopsFile = ../../secrets/secrets.yaml;
sops.age.sshKeyPaths = ["/etc/ssh/ssh_host_ed25519_key"];   # the PC's key

sops.secrets.github_ssh_key = {
  owner = username;                                  # readable by you, not only root
  mode = "0400";                                     # read-only, owner only
  path = "/home/${username}/.ssh/github_personal";   # where the link goes
};
```

And in `modules/services/openssh.nix`, SSH is told to use it for GitHub:

```nix
programs.ssh.extraConfig = ''
  Host github.com
    User git
    IdentityFile ~/.ssh/github_personal
    IdentitiesOnly yes
'';
```

// ---------------------------------------------------------------------------
= Everyday use, with examples
// ---------------------------------------------------------------------------

Every change follows the same three steps:

#step(1)[*Put the value in the box:* `sops ~/nix/secrets/secrets.yaml`]
#v(4pt)
#step(2)[*Tell NixOS about it:* add a `sops.secrets.<name>` line to `modules/core/secrets.nix`]
#v(4pt)
#step(3)[*Apply it:* `git add -A`, then `build` and `rebuild`, then commit and push]

== Look at or edit your secrets

```bash
cd ~/nix
sops secrets/secrets.yaml          # opens in Neovim as plain text; save + quit re-encrypts
```

To see only the *names* (never the values), without unlocking anything:

```bash
grep -E '^[a-z_]+:' secrets/secrets.yaml | cut -d: -f1
```

To check that a secret can be unlocked, without printing it:

```bash
sops decrypt --extract '["github_ssh_key"]' secrets/secrets.yaml >/dev/null && echo OK
```

== Example 1: an API key as an environment variable

Goal: `OPENAI_API_KEY` set in every terminal, for opencode and scripts.

*Step 1.* `sops secrets/secrets.yaml`, add a line, save:

```yaml
openai_api_key: sk-proj-abc123...
```

*Step 2.* In `modules/core/secrets.nix`:

```nix
sops.secrets.openai_api_key.owner = username;
```

*Step 3.* Load it in the shell, e.g. in `modules/shell/zsh.nix`, inside `interactiveShellInit`:

```nix
''
  [ -r /run/secrets/openai_api_key ] && export OPENAI_API_KEY="$(cat /run/secrets/openai_api_key)"
''
```

`rebuild`, open a new terminal, and `echo ${#OPENAI_API_KEY}` prints its *length*
(a quick check that doesn't show the key on screen).

== Example 2: a key as a file in a fixed place (how the GitHub key was added)

Some programs want a *file*, not a variable: SSH keys, kubeconfigs, certificates.
Use `path` to put a link exactly where the program looks.

To copy an existing file into the box *without it ever appearing on screen*:

```bash
cd ~/nix
jq -Rs . < ~/.ssh/github_personal \
  | sops set --value-stdin secrets/secrets.yaml '["github_ssh_key"]'
```

- `jq -Rs .` turns the whole file into one quoted text value.
- `--value-stdin` reads it from the pipe, so it never shows up on screen or in the process list.

Then declare it with a `path` (as shown in section 5) and rebuild. At the rebuild,
sops-nix *deletes* any normal file at that path and puts its link there, so first keep a
backup until you've seen it work:

```bash
mv ~/.ssh/github_personal ~/.ssh/github_personal.bak
build && rebuild
ls -l ~/.ssh/github_personal       # -> /run/secrets/github_ssh_key
ssh -T git@github.com              # "Hi Yaswanth6303! You've successfully authenticated"
rm ~/.ssh/github_personal.bak      # only once that works
```

== Example 3: a multi-line secret (kubeconfig)

In the `sops` editor, use YAML's `|` to keep line breaks:

```yaml
kubeconfig: |
  apiVersion: v1
  clusters:
    - cluster:
        server: https://k8s.example.com
  ...
```

```nix
sops.secrets.kubeconfig = {
  owner = username;
  path = "/home/${username}/.kube/config";
};
```

`kubectl` (alias `k`) now finds it in its usual place.

== Example 4: a secret for a background service

A systemd service can read a whole `KEY=value` file as its environment.

```yaml
# in secrets.yaml
backup_env: |
  RESTIC_PASSWORD=correct-horse-battery-staple
  AWS_SECRET_ACCESS_KEY=abc123...
```

```nix
# config must be in the module's arguments: { config, ... }:
sops.secrets.backup_env.restartUnits = ["my-backup.service"];   # restart it when the secret changes
systemd.services.my-backup.serviceConfig.EnvironmentFile = config.sops.secrets.backup_env.path;
```

Root-owned (the default) is right here: the service runs as root and you don't need to read it.

== Example 5: your login password (same password on every reinstall)

```bash
mkpasswd -m sha-512                # type the password; prints a hash starting with $6$
```

Put the *hash* (not the password) in the box as `user_password`, then:

```nix
sops.secrets.user_password.neededForUsers = true;   # unlocked early, before users are created
users.users.${username}.hashedPasswordFile = config.sops.secrets.user_password.path;
```

#warn[
  Test this carefully: if it goes wrong you can't log in. Keep a working older boot entry
  to go back to (see "Undoing a bad change" in the README).
]

== Change a secret

```bash
sops secrets/secrets.yaml          # edit the value, save, quit
git add -A && build && rebuild     # the new value is in /run/secrets right away
```

== Remove a secret

+ `sops secrets/secrets.yaml` and delete its line.
+ Delete its `sops.secrets.<name>` lines in `secrets.nix` (and anything that uses its path).
+ `build`, `rebuild`, commit, push.

#note("Remember")[
  Old versions of the encrypted file stay in git history. That's fine *as long as your
  keys are safe*. If a key leaks, see section 8.
]

== All options for one secret

#table(
  columns: (auto, auto, 1fr),
  [Option], [Default], [Meaning],
  [`owner`], [`"root"`], [User who may read it. Use `username` for things you use yourself.],
  [`group`], [`"root"`], [Group who may read it.],
  [`mode`], [`"0400"`], [File permissions. `0400` = only the owner, read-only.],
  [`path`], [`/run/secrets/<name>`], [Also make a link here (e.g. `~/.ssh/…`, `~/.kube/config`).],
  [`restartUnits`], [`[]`], [Services to restart when the value changes.],
  [`neededForUsers`], [`false`], [Unlock before user accounts are created (passwords).],
  [`key`], [the name], [Read a differently named entry from `secrets.yaml`.],
  [`sopsFile`], [`defaultSopsFile`], [Read from another encrypted file instead of `secrets.yaml`.],
)

// ---------------------------------------------------------------------------
= Setting up a new PC
// ---------------------------------------------------------------------------

The secrets come along with `git clone`, still locked. The new PC has a *new* SSH host key,
which isn't in `.sops.yaml` yet, so it can't unlock them. You add it *before the first
rebuild*. (This is step 3b in the README.)

#step(1)[In the installer's temporary shell: `nix-shell -p git sops ssh-to-age`, clone the repo.]
#v(4pt)
#step(2)[Create the PC's host key and print its public half:]
```bash
sudo ssh-keygen -A
ssh-to-age < /etc/ssh/ssh_host_ed25519_key.pub       # prints age1...
```
#step(3)[Add it to `.sops.yaml`. Replacing the old PC: swap the `&nixos` line. Keeping both: add e.g. `- &laptop age1…` and put `*laptop` in the `age:` list.]
#v(4pt)
#step(4)[Re-lock the box for the new key (needs your age key). From the *old* PC, or with `keys.txt` from Bitwarden on the new one:]
```bash
cd ~/nix && sops updatekeys -y secrets/secrets.yaml
git add -A && git commit -m "Allow new PC to decrypt secrets" && git push
```
#step(5)[Rebuild on the new PC. `~/.ssh/github_personal` appears by itself; `git push` works.]

#tip[
  No new SSH key for GitHub, no copying `~/.ssh` around. The only thing you ever carry is
  `keys.txt`, and only when the old PC isn't available.
]

// ---------------------------------------------------------------------------
= When things go wrong
// ---------------------------------------------------------------------------

== Lost `keys.txt` (and no Bitwarden copy)

Every PC can still unlock the secrets at boot with its own key, so nothing breaks today.
But you can't edit secrets or add a new PC. Fix it from a working PC:

```bash
age-keygen -o ~/.config/sops/age/keys.txt     # new personal key; note its age1... line
# put the new age1... on the &me line in .sops.yaml, then re-lock using the PC's key:
sudo SOPS_AGE_SSH_PRIVATE_KEY_FILE=/etc/ssh/ssh_host_ed25519_key sops updatekeys -y secrets/secrets.yaml
sudo chown $USER secrets/secrets.yaml
```

== A key leaked (`keys.txt` or a PC's host key)

Whoever has it can unlock *every version* of the box in git history. Re-locking is not
enough; the secrets themselves must change:

+ Remove the leaked key from `.sops.yaml` (and create a new one if it was yours).
+ `sops updatekeys -y secrets/secrets.yaml` and `sops rotate -i secrets/secrets.yaml`.
+ *Replace every secret at its source*: new GitHub SSH key (delete the old one on
  github.com → Settings → SSH keys), new API tokens, new passwords. Put the new values in with `sops`.

== Common errors

#table(
  columns: (1fr, 1.4fr),
  [Problem], [Fix],
  [`rebuild` fails mentioning `sops`, `github_ssh_key` or "failed to decrypt"],
  [This PC's key isn't in `.sops.yaml`, or the file wasn't re-locked. Do section 7, steps 2–4.],
  [`sops` says "no identity matched any of the recipients"],
  [Your `keys.txt` is missing or isn't one of the keys in `.sops.yaml`. Restore it from Bitwarden.],
  [`ssh -T git@github.com`: `Permission denied (publickey)`],
  [`ls -l ~/.ssh/github_personal` should point to `/run/secrets/github_ssh_key` (sops-nix replaces any normal file there at each rebuild). If not, look for sops errors in the `rebuild` output.],
  [`rebuild` fails: "path … does not exist" for `secrets.yaml`],
  [The file isn't tracked by git yet. `git add -A` and build again.],
  [A program says the key file has "bad permissions"],
  [Keep `mode = "0400"` and `owner = username`; `~/.ssh` must be yours with mode `0700` (the config ensures this).],
)

// ---------------------------------------------------------------------------
= Rules to remember
// ---------------------------------------------------------------------------

#grid(
  columns: (1fr, 1fr), gutter: 12pt,
  note("Do", color: rgb("#16a34a"))[
    - Keep `keys.txt` backed up in Bitwarden
    - Edit secrets only with `sops`
    - Commit `.sops.yaml` and `secrets/secrets.yaml`
    - Refer to secrets by *path* in Nix code
    - Check with `>/dev/null && echo OK`, not by printing
  ],
  note("Don't", color: rgb("#dc2626"))[
    - Write a secret value in any `.nix` file
    - Commit `keys.txt` or a decrypted copy
    - Edit `secrets.yaml` with a normal editor (it breaks the lock)
    - `cat` or `echo` a secret where others can see the screen
    - Put a secret in a Nix string (it lands in `/nix/store`)
  ],
)

// ---------------------------------------------------------------------------
= Cheat sheet
// ---------------------------------------------------------------------------

#table(
  columns: (1fr, 1.3fr),
  [I want to…], [Command],
  [Edit or add secrets], [`sops ~/nix/secrets/secrets.yaml`],
  [Add a file as a secret, unseen], [`jq -Rs . < FILE | sops set --value-stdin secrets/secrets.yaml '["NAME"]'`],
  [List secret names], [`grep -E '^[a-z_]+:' secrets/secrets.yaml | cut -d: -f1`],
  [Check one unlocks], [`sops decrypt --extract '["NAME"]' secrets/secrets.yaml >/dev/null && echo OK`],
  [Remove one from the file], [`sops unset secrets/secrets.yaml '["NAME"]'`],
  [Re-lock after editing `.sops.yaml`], [`sops updatekeys -y secrets/secrets.yaml`],
  [Get a PC's public key], [`ssh-to-age < /etc/ssh/ssh_host_ed25519_key.pub`],
  [See unlocked secrets on this PC], [`sudo ls -l /run/secrets/`],
  [Apply changes], [`git add -A && build && rebuild`],
)
