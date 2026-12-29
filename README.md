# termux-android-sdk-ndk

[![GitHub Action CI](https://github.com/Willie169/termux-android-sdk-ndk/actions/workflows/install.yml/badge.svg)](https://github.com/Willie169/termux-android-sdk-ndk/actions/workflows/install.yml)
![GitHub Repo stars](https://img.shields.io/github/stars/Willie169/termux-android-sdk-ndk?style=social)

## Prerequisites

<ul>
<li>Stable internet connection.</li>
<li>It is recommended to turn off the battery optimization for Termux.</li>
<li>It is recommended to prevent the <code>Process completed (signal 9) - press Enter</code> error in advance. You may encounter it when using Termux, especially when running VMs. To prevent it from occuring, please read tutorial about it in my <strong>Android Non Root</strong>: <a href="https://willie169.github.io/Android-Non-Root/#process-completed-signal-9---press-enter-error">https://willie169.github.io/Android-Non-Root/#process-completed-signal-9---press-enter-error</a> for the fixes.</li>
<li>It is suggested to run <code>termux-change-repo</code> and select repo(s) closer to your geographical location for faster download.</li>
</ul>

## Usage

Download `install.sh`:
```
pkg update
pkg install wget -y
wget https://raw.githubusercontent.com/Willie169/termux-android-sdk-ndk/refs/heads/main/install.sh
chmod +x install.sh
```
Run
```
./install.sh
```
It will non-interactively:

* Install Termux packages: `aapt`, `aapt2`, `aidl`, `android-tools`, `apksigner`, `d8`, `jq`, `openjdk-21`, `openssl`, `tar`, `unzip`, `wget`, `xz-utils`.
* Install [Android Command-line tools version 15859902](https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip). This is the latest version that supports non-x86-64 according to my test.
* Install Android SDK in the argument. Note that `emulator` will not work. You can install them later using `sdkmanager`.
* Install Android NDK from <https://github.com/lzhiyong/termux-ndk>.
* Add `android.aapt2FromMavenOverride=/data/data/com.termux/files/usr/bin/aapt2` in `~/.gradle/gradle.properties`.
* Set environment variables `JAVA_HOME`, `ANDROID_HOME`, `ANDROID_SDK_ROOT`, `ANDROID_NDK_HOME`, `ANDROID_NDK_TOOLCHAINS`, and `PATH` in environment variable `PROFILE` if it is set and `~/.bashrc` otherwise.

Examples:
```
./install.sh
```
```
PROFILE="${HOME}/.zshrc" ./install.sh
```
```
PROFILE=/dev/null ./install.sh "platform-tools" "build-tools;30.0.3" "platforms;android-33" "sources;android-33"
```

Refer to <https://dl.google.com/android/repository/repository2-1.xml> for the repository contents list of Android Command-line tools. A copy of it solely for archiving purpose is at [`repository2-1.xml`](repository2-1.xml).

## Termux

Termux (`com.termux`) can be installed from [F-Droid](https://f-droid.org/packages/com.termux).

**WARNING**: If you installed termux from Google Play or a very old version, then you will receive package command errors. Google Play builds are deprecated and no longer supported. It is highly recommended that you update to termux-app v0.118.0 or higher as soon as possible for various bug fixes, including a critical world-readable vulnerability reported at <https://termux.github.io/general/2022/02/15/termux-apps-vulnerability-disclosures.html>. It is recommended that you shift to F-Droid or GitHub releases.

Refer to [**Android-Non-Root**](https://github.com/Willie169/Android-Non-Root) and [**termux-sh**](https://github.com/Willie169/termux-sh) for more information.

## References

- <https://github.com/Sohil876/termux-sdk-installer>
- <https://github.com/AndroidIDEOfficial/AndroidIDE>
- <https://github.com/lzhiyong/termux-ndk>
- <https://stackoverflow.com/questions/78890085/list-of-android-sdk-command-line-tools-releases-version-by-version>
- <https://dl.google.com/android/repository/repository2-1.xml>
