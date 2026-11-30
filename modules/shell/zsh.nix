# Zsh, set up like ~/.zshrc on macOS. Starship, zoxide, direnv and `y` hook in automatically.
{
  lib,
  pkgs,
  username,
  ...
}: {
  environment.systemPackages = [pkgs.carapace];

  # Everything lives in /etc/zshrc (generated from this file). Without any ~/.zshrc, zsh shows its
  # "zsh-newuser-install" wizard in every new terminal, so make sure an empty one exists.
  # `f` creates the file only if it's missing: your own ~/.zshrc is never overwritten.
  systemd.tmpfiles.rules = ["f /home/${username}/.zshrc 0644 ${username} users - # settings: ~/nix/modules/shell/zsh.nix"];

  programs.zsh = {
    enable = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;

    # History
    histFile = "$HOME/.zhistory";
    histSize = 1000; # sets both HISTSIZE and SAVEHIST
    setOptions = [
      "SHARE_HISTORY"
      "HIST_EXPIRE_DUPS_FIRST"
      "HIST_IGNORE_DUPS"
      "HIST_VERIFY"
    ];

    # fzf-tab goes first: it must load before plugins that wrap widgets (autosuggestions, highlighting).
    interactiveShellInit = lib.mkMerge [
      (lib.mkBefore ''
        source ${pkgs.zsh-fzf-tab}/share/fzf-tab/fzf-tab.plugin.zsh

        # Disable sort when completing `git checkout`
        zstyle ':completion:*:git-checkout:*' sort false
        # Set descriptions format to enable group support
        zstyle ':completion:*:descriptions' format '[%d]'
        # Set list-colors to enable filename colorizing
        zstyle ':completion:*' list-colors ''${(s.:.)LS_COLORS}
        # Disable menu selection for better fzf integration
        zstyle ':completion:*' menu no
        # Preview directory's content with eza when completing cd and z (zoxide)
        zstyle ':fzf-tab:complete:cd:*' fzf-preview 'if [ -d $realpath ]; then eza -1 --color=always --icons=always $realpath; elif [ -f $realpath ]; then bat -n --color=always --line-range :500 $realpath; else echo "Path: $realpath"; fi'
        zstyle ':fzf-tab:complete:z:*' fzf-preview 'if [ -d $realpath ]; then eza -1 --color=always --icons=always $realpath; elif [ -f $realpath ]; then bat -n --color=always --line-range :500 $realpath; else echo "Path: $realpath"; fi'
        zstyle ':fzf-tab:complete:__zoxide_z:*' fzf-preview 'if [ -d $realpath ]; then eza -1 --color=always --icons=always $realpath; elif [ -f $realpath ]; then bat -n --color=always --line-range :500 $realpath; else echo "Path: $realpath"; fi'
        # Switch group using `<` and `>`
        zstyle ':fzf-tab:*' switch-group '<' '>'
      '')

      # fzf + fd, with eza/bat previews
      ''
        export FZF_DEFAULT_COMMAND="fd --hidden --strip-cwd-prefix --exclude .git"
        export FZF_CTRL_T_COMMAND="$FZF_DEFAULT_COMMAND"
        export FZF_ALT_C_COMMAND="fd --type=d --hidden --strip-cwd-prefix --exclude .git"

        _fzf_compgen_path() { fd --hidden --exclude .git . "$1"; }
        _fzf_compgen_dir() { fd --type=d --hidden --exclude .git . "$1"; }

        show_file_or_dir_preview="if [ -d {} ]; then eza --tree --color=always {} | head -200; else bat -n --color=always --line-range :500 {}; fi"
        export FZF_CTRL_T_OPTS="--preview '$show_file_or_dir_preview'"
        export FZF_ALT_C_OPTS="--preview 'eza --tree --color=always {} | head -200'"

        _fzf_comprun() {
          local command=$1
          shift
          case "$command" in
            cd|z|__zoxide_z) fzf --preview 'if [ -d {} ]; then eza -1 --color=always --icons=always {}; elif [ -f {} ]; then bat -n --color=always --line-range :500 {}; else echo "Path: {}"; fi' "$@" ;;
            export|unset) fzf --preview "eval 'echo ''${}'" "$@" ;;
            ssh) fzf --preview 'dig {}' "$@" ;;
            *) fzf --preview "$show_file_or_dir_preview" "$@" ;;
          esac
        }

        # Carapace: completions for hundreds of CLIs
        export CARAPACE_BRIDGES='zsh,fish,bash,inshellisense'
        zstyle ':completion:*' format $'\e[2;37mCompleting %d\e[m'
        source <(carapace _carapace)
      ''

      # Atuin owns Ctrl+R (fzf binds it too), same as macOS
      (lib.mkAfter ''
        bindkey '^r' atuin-search
      '')
    ];
  };

  # Shell history search/sync (Ctrl+R)
  programs.atuin.enable = true;

  # Type `f` after a failed command to get it corrected
  programs.pay-respects.enable = true;

  # Ctrl+T (files), Alt+C (folders), Ctrl+R (history) and `**<Tab>` completion
  programs.fzf = {
    keybindings = true;
    fuzzyCompletion = true;
  };
}
