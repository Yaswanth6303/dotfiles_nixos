# Fonts: JetBrains Mono and its Nerd Font (prompt icons), and how text is smoothed.
{pkgs, ...}: {
  # fonts.packages registers fonts with fontconfig; systemPackages does not.
  fonts.packages = with pkgs; [
    jetbrains-mono
    nerd-fonts.jetbrains-mono # glyphs used by the starship prompt
  ];

  # Sharp text on the laptop panel: horizontal RGB subpixels (almost every laptop screen).
  fonts.fontconfig.subpixel.rgba = "rgb";

  # Plasma rewrites ~/.config/fontconfig/fonts.conf at every login with "vbgr" (vertical BGR),
  # even when Text & Fonts is set to RGB, which makes text look blurry. local.conf is read after
  # that file (priority 51 vs 50), so these rules win. Remove them if Plasma stops doing it.
  fonts.fontconfig.localConf = ''
    <?xml version="1.0"?>
    <!DOCTYPE fontconfig SYSTEM "urn:fontconfig:fonts.dtd">
    <fontconfig>
      <match target="pattern">
        <edit mode="assign" name="rgba"><const>rgb</const></edit>
      </match>
      <match target="pattern">
        <edit mode="assign" name="lcdfilter"><const>lcddefault</const></edit>
      </match>
    </fontconfig>
  '';
}
