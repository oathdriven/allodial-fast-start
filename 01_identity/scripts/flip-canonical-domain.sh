#!/usr/bin/env bash
# Flip the canonical host on a Vercel project so the APEX is primary and www
# 308-redirects to it, instead of the add-domain default doing it backwards.
# This is the scripted version of stage 01, step 1, per the workspace's own rule:
# never click what you can script. It repeats perfectly for client 2.
#
# Usage:
#   VERCEL_TOKEN=xxxx ./flip-canonical-domain.sh <project-name> <apex-domain>
# Example:
#   VERCEL_TOKEN=xxxx ./flip-canonical-domain.sh my-crm clientshop.com
#
# Requires: curl. The token needs access to the project. Verify after running:
#   curl -sI https://www.<apex> | grep -i "^location"   (expect the apex)
set -euo pipefail

PROJECT="${1:?usage: flip-canonical-domain.sh <project-name> <apex-domain>}"
APEX="${2:?usage: flip-canonical-domain.sh <project-name> <apex-domain>}"
API="https://api.vercel.com"
AUTH="Authorization: Bearer ${VERCEL_TOKEN:?set VERCEL_TOKEN in the environment}"

# 1. Make the apex canonical: attached, with no redirect of its own.
curl -fsS -X PATCH "$API/v9/projects/$PROJECT/domains/$APEX" \
  -H "$AUTH" -H "Content-Type: application/json" \
  -d '{"redirect": null}' > /dev/null
echo "apex $APEX: canonical (no redirect)"

# 2. Point www at the apex with a permanent 308.
curl -fsS -X PATCH "$API/v9/projects/$PROJECT/domains/www.$APEX" \
  -H "$AUTH" -H "Content-Type: application/json" \
  -d "{\"redirect\": \"$APEX\", \"redirectStatusCode\": 308}" > /dev/null
echo "www.$APEX: 308 -> $APEX"

echo "Done. Verify logged out: curl -sI https://www.$APEX | grep -i location"
