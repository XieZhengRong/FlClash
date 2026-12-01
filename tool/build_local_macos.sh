#!/bin/sh
set -eu

ROOT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")/.." && pwd)
FLUTTER_ROOT=${FLUTTER_ROOT:-"$ROOT_DIR/.toolchains/flutter-3.50.1"}
CARGO_HOME=${CARGO_HOME:-"$ROOT_DIR/.toolchains/cargo"}
RUSTUP_HOME=${RUSTUP_HOME:-"$ROOT_DIR/.toolchains/rustup"}
PUB_CACHE=${PUB_CACHE:-"$HOME/.pub-cache"}
export CARGO_HOME RUSTUP_HOME PUB_CACHE
export RUSTUP_TOOLCHAIN=1.99.0
export PATH="$ROOT_DIR/.toolchains/bin:$FLUTTER_ROOT/bin:$CARGO_HOME/bin:$PUB_CACHE/bin:$PATH"
export APP_UPDATE_REPOSITORY=${APP_UPDATE_REPOSITORY:-"$(gh api user --jq .login)/FlClash"}

cd "$ROOT_DIR"
if [ "$(uname -m)" = arm64 ]; then
  export FLUTTER_MACOS_ARM64_ONLY=true
fi
version=$(sed -n 's/^version: \([^+]*\).*/\1/p' pubspec.yaml)
test -n "$version"
exec dart tool/package.dart macos --env stable --tag "v$version" "$@"
