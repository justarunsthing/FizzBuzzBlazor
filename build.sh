#!/usr/bin/env bash
set -euo pipefail

DOTNET_CHANNEL="${DOTNET_CHANNEL:-8.0}"
DOTNET_INSTALL_DIR="${DOTNET_INSTALL_DIR:-$PWD/dotnet}"
PUBLISH_DIR="${PUBLISH_DIR:-output}"

export DOTNET_CLI_TELEMETRY_OPTOUT=1
export DOTNET_SKIP_FIRST_TIME_EXPERIENCE=1
export DOTNET_NOLOGO=1

echo "Installing .NET SDK channel ${DOTNET_CHANNEL}..."
curl -sSL https://dot.net/v1/dotnet-install.sh -o dotnet-install.sh
bash ./dotnet-install.sh --channel "${DOTNET_CHANNEL}" --install-dir "${DOTNET_INSTALL_DIR}"

export DOTNET_ROOT="${DOTNET_INSTALL_DIR}"
export PATH="${DOTNET_ROOT}:${PATH}"

dotnet --version
dotnet publish FizzBuzzBlazor.csproj -c Release -o "${PUBLISH_DIR}"

if [[ ! -f "${PUBLISH_DIR}/wwwroot/index.html" ]]; then
  echo "Publish succeeded but ${PUBLISH_DIR}/wwwroot/index.html was not found." >&2
  exit 1
fi

echo "Published static site to ${PUBLISH_DIR}/wwwroot"
