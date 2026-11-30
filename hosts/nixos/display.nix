# This laptop's screen (Dell, 15.6" 1920x1080): sharp text needs horizontal RGB subpixel
# rendering. Machine-specific: on a PC whose screen isn't RGB (some OLED, BGR or rotated
# displays show coloured fringes around text with it), delete this file and its import.
{...}: {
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
