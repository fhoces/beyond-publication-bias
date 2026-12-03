#!/bin/bash
# Copy the results page and the three files it loads from rgpb-dissemination into this
# public deploy folder (fhoces.github.io/beyond-publication-bias). Nothing else is copied.
set -euo pipefail
cd "$(dirname "$0")"
L="${LESSONS:-$HOME/Desktop/sandbox/rgpb-umbrella/rgpb-dissemination/website/lessons}"
cp "$L/results-from-study.html" index.html
cp "$L/data/figs_data.js" data/
for f in $(grep -oE '"figs/[A-Za-z0-9_.-]+"' index.html | tr -d '"' | sort -u); do cp "$L/$f" "$f"; done
left=$(grep -v '^\s*<!--' index.html | grep -oE '(src|href)="[^"#h][^"]*"' | grep -vE '"(data/figs_data.js|figs/[^"]+)"' || true)
echo "built from $(git -C "$L" rev-parse --short HEAD)"; find . -type f -not -path './.git/*' | sort
