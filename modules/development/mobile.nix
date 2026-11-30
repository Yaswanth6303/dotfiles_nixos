# Mobile (React Native / Expo, Flutter) without a phone: Android Studio's emulator is the device.
# Android Studio downloads the Android SDK into ~/Android/Sdk on first start (SDK Manager);
# the emulator uses KVM, so it runs at near-native speed. JDK 17 for Android builds: SDKMAN.
{pkgs, ...}: {
  environment.systemPackages = with pkgs; [
    android-studio # IDE + SDK Manager + Device Manager (emulators)
    android-tools # adb, fastboot
    watchman # file watcher Metro (the React Native dev server) uses for fast reloads
    flutter # Flutter SDK; includes `dart` (don't add pkgs.dart too, it would clash)
  ];

  # React Native / Expo CLIs find the SDK through ANDROID_HOME; add the SDK's emulator and
  # platform tools to PATH once Android Studio has installed them.
  environment.interactiveShellInit = ''
    export ANDROID_HOME="$HOME/Android/Sdk"
    export PATH="$PATH:$ANDROID_HOME/emulator:$ANDROID_HOME/platform-tools"
  '';
}
