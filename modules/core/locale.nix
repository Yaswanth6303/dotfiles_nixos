{ ... }:

{
  time.timeZone = "Asia/Kolkata";

  # glibc's list names Indian English "en_IN/UTF-8" (no ".UTF-8" in the name), so build that
  # one explicitly. Programs still get "en_IN.UTF-8", which glibc maps to it, and which tools
  # like btop need to see in the name to know the terminal is UTF-8.
  i18n.supportedLocales = ["C.UTF-8/UTF-8" "en_US.UTF-8/UTF-8" "en_IN/UTF-8"];
  i18n.defaultLocale = "en_IN.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "en_IN.UTF-8";
    LC_IDENTIFICATION = "en_IN.UTF-8";
    LC_MEASUREMENT = "en_IN.UTF-8";
    LC_MONETARY = "en_IN.UTF-8";
    LC_NAME = "en_IN.UTF-8";
    LC_NUMERIC = "en_IN.UTF-8";
    LC_PAPER = "en_IN.UTF-8";
    LC_TELEPHONE = "en_IN.UTF-8";
    LC_TIME = "en_IN.UTF-8";
  };
}
