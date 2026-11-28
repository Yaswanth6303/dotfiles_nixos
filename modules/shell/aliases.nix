# Shell shortcuts: rebuild/update, git, dev, eza (same as macOS).
{ ... }:

{
  environment.shellAliases = {
    rebuild = "sudo nixos-rebuild switch --flake ~/nix";
    build = "sudo nixos-rebuild build --flake ~/nix";
    update = "cd ~/nix && nix flake update && scripts/update-craft-apps.sh";
    nconf = "nvim ~/nix/hosts/nixos/default.nix";
    nflake = "nvim ~/nix/flake.nix";
    # Git (same as macOS)
    lg = "lazygit";
    gc = "git commit -m";
    gca = "git commit -a -m";
    gp = "git push origin HEAD";
    gpu = "git pull origin";
    gst = "git status";
    glog = "git log --graph --topo-order --pretty='%w(100,0,6)%C(yellow)%h%C(bold)%C(black)%d %C(cyan)%ar %C(green)%an%n%C(bold)%C(white)%s %N' --abbrev-commit";
    gdiff = "git diff";
    gco = "git checkout";
    gb = "git branch";
    gba = "git branch -a";
    gadd = "git add";
    ga = "git add -p";
    gcoall = "git checkout -- .";
    gr = "git remote";
    gre = "git reset";

    # Dev
    nd = "npm run dev";
    bd = "bun run dev";
    pd = "pnpm run dev";
    ci = "cargo init";
    cr = "cargo run";
    k = "kubectl";
    cd = "z"; # zoxide
    fzf-preview = ''fzf --preview "if [ -d {} ]; then echo \"📁 Directory: {}\"; echo; eza -1 --color=always --icons=always {}; elif [ -f {} ]; then echo \"📄 File: {}\"; echo; bat -n --color=always --line-range :500 {}; else echo \"Path: {}\"; fi"'';

    cl = "clear";

    # eza (better ls)
    ls = "eza --icons=always";
    l = "eza -l --icons --git -a";
    lt = "eza --tree --level=2 --long --icons --git";
    ltree = "eza --tree --level=2 --icons --git";
    e = "exit";
  };
}
