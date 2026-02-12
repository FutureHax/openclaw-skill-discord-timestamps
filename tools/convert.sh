#!/usr/bin/env bash
set -euo pipefail

# Discord Timestamp Converter
# Usage: convert.sh <date_string>
#
# Converts any date/time string into Discord's dynamic timestamp format.
# Returns JSON with Unix timestamp and all Discord format variations.
#
# Input formats:
#   ISO 8601:         "2026-02-15T18:00:00-05:00"
#   Natural language: "next Thursday at 6pm"
#   Relative:         "+2 hours", "tomorrow 3pm"
#   Unix timestamp:   1739656800
#   Date only:        "2026-03-01"
#
# Examples:
#   convert.sh "2026-02-15 18:00:00 EST"
#   convert.sh "next friday at 8pm"
#   convert.sh "+3 hours"
#   convert.sh 1739656800

INPUT="${1:?Usage: convert.sh <date_string>}"

# If input is already a Unix timestamp (all digits, optionally negative)
if [[ "$INPUT" =~ ^-?[0-9]+$ ]]; then
  UNIX_TS="$INPUT"
else
  # Try to parse with GNU date
  UNIX_TS=$(date -d "$INPUT" +%s 2>/dev/null) || {
    echo "{\"error\":\"Could not parse date: $INPUT\",\"hint\":\"Try ISO 8601 (2026-02-15T18:00:00-05:00), natural language (next Thursday at 6pm), or Unix timestamp (1739656800)\"}" >&2
    exit 1
  }
fi

ISO=$(date -d "@$UNIX_TS" -u +%Y-%m-%dT%H:%M:%SZ 2>/dev/null || echo "unknown")
HUMAN=$(date -d "@$UNIX_TS" "+%A, %B %d, %Y %I:%M %p %Z" 2>/dev/null || echo "unknown")

cat <<EOF
{
  "unix": $UNIX_TS,
  "iso": "$ISO",
  "human": "$HUMAN",
  "full": "<t:${UNIX_TS}:F>",
  "relative": "<t:${UNIX_TS}:R>",
  "shortTime": "<t:${UNIX_TS}:t>",
  "longTime": "<t:${UNIX_TS}:T>",
  "shortDate": "<t:${UNIX_TS}:d>",
  "longDate": "<t:${UNIX_TS}:D>",
  "shortDateTime": "<t:${UNIX_TS}:f>",
  "longDateTime": "<t:${UNIX_TS}:F>",
  "recommended": "<t:${UNIX_TS}:F> (<t:${UNIX_TS}:R>)"
}
EOF
