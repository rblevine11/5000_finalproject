#!/usr/bin/env bash
# Build the DSAN 5000 final project site and push it to GU Domains
set -euo pipefail

REMOTE="evkawihmka@georgetown.dooo.host.reclaimhosting.com"
REMOTE_DIR="/home/evkawihmka/public_html/DSAN_5000/Final_Project/"

cd "$(dirname "$0")"

# Clean build
rm -rf _site
quarto render

# Never sync an empty or partial build (--delete would wipe the server copy)
if [[ ! -f _site/index.html || ! -d _site/site_libs ]]; then
    echo "Build looks incomplete. Not pushing."
    exit 1
fi

# Remove junk files and set permissions
find _site -name ".DS_Store" -type f -delete
find _site -type f -exec chmod 644 {} +
find _site -type d -exec chmod 755 {} +

read -r -p "Push the website to ${REMOTE}:${REMOTE_DIR} (Y/N)? " command
if [[ "$command" == [Yy]* ]]; then
    ssh "$REMOTE" "mkdir -p ${REMOTE_DIR}"
    rsync -avz --delete _site/ "${REMOTE}:${REMOTE_DIR}"
    echo "Done."
else
    echo "Skipping push"
fi