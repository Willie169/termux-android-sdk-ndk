#!/data/data/com.termux/files/usr/bin/bash

# GitHub Action termux/termux-docker possible errors to be prevented:
# + tar -xJf file.tar.xz
# tar: Unknown option Jf (see "tar --help")
# and
# + tar -xf -
# tar: chown ...: Operation not permitted
# use
# xz -d file.tar.xz
# gzip -d file.tar.gz
# tar -xf file.tar || true

: "${PROFILE:=${HOME}/.bashrc}"
cd ~ || exit
if [ "$PROFILE" != '/dev/null' ]; then
  cat >>"$PROFILE" <<'EOF'

export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export ANDROID_HOME="${HOME}/Android/Sdk"
export ANDROID_SDK_ROOT="${ANDROID_HOME}"
# shellcheck disable=2155
export ANDROID_NDK_HOME="$HOME/Android/Sdk/ndk/$(find "${HOME}/Android/Sdk/ndk" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort | tail -n 1)"
export ANDROID_NDK_TOOLCHAINS="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-aarch64"
export PATH="${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:${ANDROID_NDK_HOME}:${ANDROID_NDK_TOOLCHAINS}/bin"
EOF
else
  # shellcheck disable=1012,2016
  echo '
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export ANDROID_HOME="${HOME}/Android/Sdk"
export ANDROID_SDK_ROOT="${ANDROID_HOME}"
# shellcheck disable=2155
export ANDROID_NDK_HOME="$HOME/Android/Sdk/ndk/$(find "${HOME}/Android/Sdk/ndk" -mindepth 1 -maxdepth 1 -type d -printf '%f\n' | sort | tail -n 1)"
export ANDROID_NDK_TOOLCHAINS="$ANDROID_NDK_HOME/toolchains/llvm/prebuilt/linux-aarch64"
export PATH="${PATH}:${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:${ANDROID_NDK_HOME}:${ANDROID_NDK_TOOLCHAINS}/bin"
'
fi
export JAVA_HOME="$PREFIX/lib/jvm/java-21-openjdk"
export ANDROID_HOME="${HOME}/Android/Sdk"
export ANDROID_SDK_ROOT="${ANDROID_HOME}"
export ANDROID_NDK_HOME="${HOME}/Android/Sdk/ndk/android-ndk-r29"
export ANDROID_NDK_TOOLCHAINS="${ANDROID_NDK_HOME}/toolchains/llvm/prebuilt/linux-aarch64"
export PATH="${ANDROID_HOME}/cmdline-tools/latest/bin:${ANDROID_HOME}/platform-tools:${ANDROID_NDK_HOME}:${ANDROID_NDK_TOOLCHAINS}/bin:${PATH}"
pkg update
DEBIAN_FRONTEND=noninteractive apt install aapt aapt2 aidl android-tools apksigner d8 jq openjdk-21 openssl tar unzip wget xz-utils -y -o Dpkg::Options::="--force-confnew" -o Dpkg::Options::="--force-overwrite"
wget --tries=100 --retry-connrefused --waitretry=5 "https://dl.google.com/android/repository/commandlinetools-linux-15859902_latest.zip"
unzip "commandlinetools-linux-15859902_latest.zip"
mkdir -p ~/Android/Sdk/cmdline-tools/latest
mv cmdline-tools/* ~/Android/Sdk/cmdline-tools/latest
rm -r cmdline-tools
rm "commandlinetools-linux-15859902_latest.zip"*
cd ~/Android/Sdk/cmdline-tools/latest/bin || exit
for f in *; do
  test -f "$f" && termux-fix-shebang "$f"
done
if [ "$#" -gt 0 ]; then
  echo y | ./sdkmanager "$@"
fi
cd ~ || exit
# shellcheck disable=1090
. <(curl -fsSL 'https://raw.githubusercontent.com/Willie169/bashrc/refs/heads/main/bashrc.d/30-shared-functions.sh')
gh_release -w --wget_option '--tries=100 --retry-connrefused --waitretry=5' lzhiyong/termux-ndk 'android-ndk-r*-aarch64.tar.xz'
xz -d android-ndk-r*-aarch64.tar.xz
tar -xf android-ndk-r*-aarch64.tar || true
rm android-ndk-r*-aarch64.tar*
mv android-ndk-r* ~/Android/Sdk/ndk/
mkdir -p ~/.gradle
cat >~/.gradle/gradle.properties <<'EOF'
android.aapt2FromMavenOverride=/data/data/com.termux/files/usr/bin/aapt2
EOF
