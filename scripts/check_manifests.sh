#!/bin/sh
# Every download a manifest offers must be an Orbit release: the updater does not verify MAR signatures.
# linux/ appears with the first release that publishes Linux manifests again.
dirs=updates
if [ -d linux ]; then dirs="updates linux"; fi

# Linux builds that ask here have an updater that stops Orbit from starting once an update is applied.
if grep -rl '<update ' updates/browser/Linux_*; then
  echo "error: the manifests above must stay empty; fixed Linux builds use linux/updates/" >&2
  exit 1
fi

if grep -rhoE "URL=[\"'][^\"']*" $dirs | grep -vE "^URL=[\"']https://github\.com/safecircleia/orbit/releases/download/"; then
  echo "error: the URLs above are not Orbit releases" >&2
  exit 1
fi
