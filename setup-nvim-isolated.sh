#!/usr/bin/env bash
# Isolated Neovim setup script.
# Policy: New tools are separated from setup.sh instead of growing it (see README.md / AGENTS.md).

set -euo pipefail

REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
NVIM_SRC="${REPO_DIR}/nvim"
NVIM_ISOLATED_ROOT="${HOME}/.local/opt/nvim-isolated"
NVIM_CONFIG_LINK="${NVIM_ISOLATED_ROOT}/config/nvim"

mkdir -p \
  "${NVIM_ISOLATED_ROOT}/config" \
  "${NVIM_ISOLATED_ROOT}/data" \
  "${NVIM_ISOLATED_ROOT}/state" \
  "${NVIM_ISOLATED_ROOT}/cache"

if [ -L "${NVIM_CONFIG_LINK}" ]; then
  current_target="$(readlink "${NVIM_CONFIG_LINK}")"
  if [ "${current_target}" = "${NVIM_SRC}" ]; then
    echo "already linked: ${NVIM_CONFIG_LINK} -> ${current_target}"
  else
    echo "error: ${NVIM_CONFIG_LINK} already points to ${current_target}" >&2
    exit 1
  fi
elif [ -e "${NVIM_CONFIG_LINK}" ]; then
  echo "error: ${NVIM_CONFIG_LINK} already exists and is not a symlink" >&2
  exit 1
else
  ln -sv "${NVIM_SRC}" "${NVIM_CONFIG_LINK}"
fi

echo "Done. Launch with: ${REPO_DIR}/bin/nvim-isolated"
