#!/usr/bin/env bash

# Extract the installed version string (use apt-cache to avoid stderr warnings in scripts)
apt-get update
JAGS_VER=$(apt-cache policy jags | awk '/Candidate:/ {print $2}')

if [[ "$JAGS_VER" == 5.* ]]; then
    echo "JAGS 5.x will be installed ($JAGS_VER). Do nothing more"
elif [[ "$JAGS_VER" == 4.* ]]; then
    echo "JAGS 4.x is installed ($JAGS_VER). Running JAGS 4 workflow..."
    apt-get install -y --no-install-recommends ca-certificates curl gnupg lsb-release \
  && curl -fsSL https://cloud.r-project.org/bin/linux/ubuntu/marutter_pubkey.asc \
     | gpg --dearmor -o /usr/share/keyrings/cran.gpg \
  && echo "deb [signed-by=/usr/share/keyrings/cran.gpg] https://cloud.r-project.org/bin/linux/ubuntu $(lsb_release -cs)-cran40/" \
     > /etc/apt/sources.list.d/cran.list \
  && apt-get update \
  && apt-get install -y --no-install-recommends jags pkg-config \
  && pkg-config --modversion jags \
  && rm -rf /var/lib/apt/lists/*
fi