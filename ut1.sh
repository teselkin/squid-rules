#!/bin/bash
set -euo pipefail

output="user/lists/denylist/games.conf"
{
  echo "# Generated from the UT1 games blacklist."
  curl -fsSL https://dsi.ut-capitole.fr/blacklists/download/games.tar.gz \
    | tar -xzO games/domains \
    | awk 'NF && $1 !~ /^#/ { sub(/^\.+/, "", $1); print $1 }' \
    | sort -u \
    | sed 's/^/acl games dstdomain ./'
} > "$output"

