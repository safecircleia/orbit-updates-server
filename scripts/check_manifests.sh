#!/bin/sh
# Every download a manifest offers must be an Orbit release: the updater does not verify MAR signatures.
if grep -rhoE "URL=[\"'][^\"']*" updates | grep -vE "^URL=[\"']https://github\.com/safecircleia/orbit/releases/download/"; then
  echo "error: the URLs above are not Orbit releases" >&2
  exit 1
fi
