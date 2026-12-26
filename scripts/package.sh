#!/usr/bin/env bash
# Builds an upload-ready zip of the skill into dist/.
set -euo pipefail
cd "$(dirname "$0")/.."
mkdir -p dist
rm -f dist/researching-brewing-literature.zip
(cd skills && zip -rq ../dist/researching-brewing-literature.zip researching-brewing-literature -x "*/__pycache__/*")
echo dist/researching-brewing-literature.zip
