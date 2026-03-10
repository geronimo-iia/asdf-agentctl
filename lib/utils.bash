#!/usr/bin/env bash

set -euo pipefail

GH_REPO="https://github.com/geronimo-iia/agentctl"
TOOL_NAME="agentctl"
TOOL_TEST="agentctl --version"

fail() {
  echo -e "asdf-$TOOL_NAME: $*"
  exit 1
}

curl_opts=(-fsSL)

sort_versions() {
  sed 'h; s/[+-]/./g; s/.p\([[:digit:]]\)/.z\1/; s/$/.z/; G; s/\n/ /' |
    LC_ALL=C sort -t. -k 1,1 -k 2,2n -k 3,3n -k 4,4n -k 5,5n | awk '{print $2}'
}

list_github_tags() {
  git ls-remote --tags --refs "$GH_REPO" |
    grep -o 'refs/tags/.*' | cut -d/ -f3- |
    sed 's/^v//'
}

echo_versions() {
  cat
}

download_release() {
  local version filename url
  version="$2"
  filename="$TOOL_NAME-$version.tar.gz"

  local platform
  case "$OSTYPE" in
    darwin*) 
      if [[ "$(uname -m)" == "arm64" ]]; then
        platform="aarch64-apple-darwin"
      else
        platform="x86_64-apple-darwin"
      fi
      ;;
    linux*) platform="x86_64-unknown-linux-gnu" ;;
    *) fail "Unsupported platform" ;;
  esac

  url="$GH_REPO/releases/download/v${version}/${platform}.tar.gz"

  echo "* Downloading $TOOL_NAME release $version..."
  curl "${curl_opts[@]}" -o "$3/$filename" -C - "$url" || fail "Could not download $url"
}

install_version() {
  local install_type="$1"
  local version="$2"
  local install_path="$3"

  if [ "$install_type" != "version" ]; then
    fail "asdf-$TOOL_NAME supports release installs only"
  fi

  (
    mkdir -p "$install_path/bin"
    
    local platform
    case "$OSTYPE" in
      darwin*) 
        if [[ "$(uname -m)" == "arm64" ]]; then
          platform="aarch64-apple-darwin"
        else
          platform="x86_64-apple-darwin"
        fi
        ;;
      linux*) platform="x86_64-unknown-linux-gnu" ;;
      *) fail "Unsupported platform" ;;
    esac

    tar -xzf "$ASDF_DOWNLOAD_PATH/$TOOL_NAME-$version.tar.gz" -C "$install_path/bin" --strip-components=0

    local tool_cmd
    tool_cmd="$(echo "$TOOL_TEST" | cut -d' ' -f1)"
    test -x "$install_path/bin/$tool_cmd" || fail "Expected $install_path/bin/$tool_cmd to be executable."

    echo "$TOOL_NAME $version installation was successful!"
  ) || (
    rm -rf "$install_path"
    fail "An error occurred while installing $TOOL_NAME $version."
  )
}