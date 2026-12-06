#!/bin/bash
curl -sL https://dsi.ut-capitole.fr/blacklists/download/games.tar.gz | tar -xzO games/domains \
  | grep -v '^#' \
  | sed 's/^\.*/./' \
  | sort -u > lists/denylist/ut1_games.conf

