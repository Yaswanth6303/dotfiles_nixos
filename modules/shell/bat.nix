# bat (better cat) with the Tokyo Night theme from config/bat.
{pkgs, ...}: let
  # bat needs custom themes compiled into its cache; build that cache once, in Nix.
  batCache = pkgs.runCommand "bat-cache" {nativeBuildInputs = [pkgs.bat];} ''
    mkdir -p $out
    bat cache --build --source=${../../config/bat} --target=$out
  '';
in {
  environment.sessionVariables = {
    BAT_CACHE_PATH = "${batCache}";
    BAT_THEME = "tokyonight_night"; # from config/bat/themes, same as macOS
  };
}
