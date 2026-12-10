#!/bin/bash
# Opens Chrome for Testing with Nanobrowser loaded, in its own profile that keeps your settings between runs.
# NANOBROWSER_DIR  source folder to run (default: the nanobrowser/ folder next to this script)
# NANOBROWSER_PROFILE  browser profile folder (default: ~/.nanobrowser-chrome)
# The extension's settings belong to the source folder's path: another folder starts with empty settings.
set -euo pipefail
here="$(cd "$(dirname "$0")" && pwd)"
src="${NANOBROWSER_DIR:-$here/nanobrowser}"
profile="${NANOBROWSER_PROFILE:-$HOME/.nanobrowser-chrome}"
cd "$src"
[ -d node_modules ] || pnpm install
[ -f dist/manifest.json ] || pnpm build
find_chrome() { node --input-type=module -e 'import { findChrome } from "./fixtures/find-chrome.mjs"; console.log(findChrome())' 2>/dev/null; }
chrome="$(find_chrome)" || { pnpm install-chrome </dev/null; chrome="$(find_chrome)"; }
exec "$chrome" --user-data-dir="$profile" --load-extension="$src/dist" --use-mock-keychain \
  --no-first-run --no-default-browser-check "${@:-https://news.ycombinator.com/}"
