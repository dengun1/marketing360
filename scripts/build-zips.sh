#!/bin/sh
# Builds one upload-ready zip per skill into dist/ (for Claude Desktop / claude.ai).
# Each zip contains the skill folder with SKILL.md inside. Run from anywhere:
#   sh scripts/build-zips.sh
set -e
cd "$(dirname "$0")/.."
mkdir -p dist
for skill in marketing-360 strategy-council; do
  rm -f "dist/$skill.zip"
  (cd skills && zip -rqX "../dist/$skill.zip" "$skill" -x '*.DS_Store')
  echo "built dist/$skill.zip"
done
