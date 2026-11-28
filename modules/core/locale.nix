# Time zone, language and formats (Indian English).
{ ... }:

{
  time.timeZone = "Asia/Kolkata";

  # glibc names Indian English "en_IN" (its charset is already UTF-8; "en_IN.UTF-8" is not a
  # buildable name, see glibc's localedata/SUPPORTED).
  i18n.defaultLocale = "en_IN";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN";
    LC_IDENTIFICATION = "en_IN";
    LC_MEASUREMENT = "en_IN";
    LC_MONETARY = "en_IN";
    LC_NAME = "en_IN";
    LC_NUMERIC = "en_IN";
    LC_PAPER = "en_IN";
    LC_TELEPHONE = "en_IN";
    LC_TIME = "en_IN";
  };

  # Same locale, under the alias glibc creates for it ("en_IN.utf8"). Tools like btop look for
  # "UTF-8" in LANG / LC_ALL / LC_CTYPE and refuse to start without it. Set as a plain session
  # variable (not in extraLocaleSettings) so NixOS doesn't try to build a locale by that name.
  environment.sessionVariables.LC_CTYPE = "en_IN.UTF-8";
}
