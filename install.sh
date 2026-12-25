#!/usr/bin/env bash
set -euo pipefail

REPO_OWNER="dai430261-del"
REPO_NAME="antigravity-gallery-themes"
ZIP_URL="https://github.com/${REPO_OWNER}/${REPO_NAME}/archive/refs/heads/main.zip"

PLUGINS_DIR="${HOME}/.gemini/config/plugins"
TARGET_DIR="${PLUGINS_DIR}/gallery-themes"
TMP_DIR="$(mktemp -d)"

cleanup() {
  rm -rf "${TMP_DIR}"
}
trap cleanup EXIT

echo "Downloading Gallery Themes from ${ZIP_URL} ..."
curl -fsSL "${ZIP_URL}" -o "${TMP_DIR}/repo.zip"

echo "Extracting archive..."
unzip -q "${TMP_DIR}/repo.zip" -d "${TMP_DIR}/extract"

EXTRACTED_ROOT="$(find "${TMP_DIR}/extract" -mindepth 1 -maxdepth 1 -type d | head -n 1)"
if [ -z "${EXTRACTED_ROOT}" ]; then
  echo "Error: Failed to locate extracted repository folder." >&2
  exit 1
fi

mkdir -p "${TARGET_DIR}/themes" "${TARGET_DIR}/assets"
cp -f "${EXTRACTED_ROOT}/plugin.json" "${TARGET_DIR}/plugin.json"
[ -f "${EXTRACTED_ROOT}/README.md" ] && cp -f "${EXTRACTED_ROOT}/README.md" "${TARGET_DIR}/README.md"
[ -f "${EXTRACTED_ROOT}/LICENSE" ] && cp -f "${EXTRACTED_ROOT}/LICENSE" "${TARGET_DIR}/LICENSE"
cp -Rf "${EXTRACTED_ROOT}/themes/." "${TARGET_DIR}/themes/"
cp -Rf "${EXTRACTED_ROOT}/assets/." "${TARGET_DIR}/assets/"

echo ""
echo "Installed Gallery Themes to: ${TARGET_DIR}"
echo "Next steps / 下一步:"
echo "  1. Open Antigravity -> Plugins -> Gallery Themes -> Apply (or Settings > Appearance > Preset)."
echo "  2. If the UI doesn't list it immediately, refresh or restart Antigravity once."
