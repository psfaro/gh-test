#!/usr/bin/env bash
# Q164 helper: pretend to deploy an agent profile and show exactly which version was used.
set -euo pipefail
PROFILE="$1"
echo "Deploying profile: $PROFILE"
echo "Commit:           $(git rev-parse HEAD)"
echo "Profile SHA-256:  $(sha256sum "$PROFILE" | cut -d' ' -f1)"
echo "Profile version line:"
grep -m1 -i 'version' "$PROFILE" || echo "(no version line)"
