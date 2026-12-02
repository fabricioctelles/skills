#!/usr/bin/env bash
# OKF Bundle Validator v0.3
# Usage: validate.sh <bundle-path>
# Checks conformance with OKF v0.3 spec
# (https://github.com/open-knowledge-format/open-knowledge-format commit 527e81a):
#   E3: Reserved files follow structure rules
#       (subdirectory index.md has no frontmatter; log.md has no frontmatter)
#   W8: A .md file without frontmatter or type is not a concept (not an error)
#   W9: Attested Computation concepts should have a 'runtime' field
#
# Also reports v0.3 signals: current-only trust tiers, lifecycle, provenance,
# superseded_by, and staleness.
#
# Prefer the official validate.py in the canonical repo when it is available.

set -euo pipefail

BUNDLE="${1:-.}"
ERRORS=0
WARNINGS=0
INFOS=0
TOTAL=0
CONCEPTS=0
NOT_CONCEPTS=0
ATTESTED_COMPUTATIONS=0
WITH_GENERATED=0
WITH_VERIFIED=0
HUMAN_VERIFIED=0
MACHINE_VERIFIED=0
STALE_VERIFICATION=0
WITH_SOURCES=0
WITH_STATUS=0
STALE_COUNT=0
DEPRECATED_COUNT=0
DRAFT_COUNT=0
WITH_SUPERSEDED=0

RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[0;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m'

if [ ! -d "$BUNDLE" ]; then
  echo -e "${RED}Error: '$BUNDLE' is not a directory${NC}"
  exit 1
fi

# Normalize bundle path (no trailing slash) for relative names
BUNDLE="${BUNDLE%/}"

echo "Validating OKF bundle: $BUNDLE"
echo "Spec version: v0.3"
echo "---"

# Get current timestamp for staleness check
NOW=$(date -u +%Y-%m-%dT%H:%M:%SZ)

# Expand a date-only value to start-of-day UTC for string comparison
normalize_ts() {
  local ts="$1"
  if [[ "$ts" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
    echo "${ts}T00:00:00Z"
  else
    echo "$ts"
  fi
}

extract_type() {
  echo "$1" | grep -E "^type:" | sed 's/^type:[[:space:]]*//' | tr -d '"' | tr -d "'" | xargs || true
}

extract_status() {
  echo "$1" | grep -E "^status:" | sed 's/^status:[[:space:]]*//' | tr -d '"' | tr -d "'" | xargs || true
}

# Best-effort extraction of generated.at from a one-line or short block
extract_generated_at() {
  local fm="$1"
  local line
  line=$(echo "$fm" | grep -E "^generated:" || true)
  if [ -z "$line" ]; then
    return 0
  fi
  if echo "$line" | grep -qE 'at:'; then
    echo "$line" | sed -n 's/.*at:[[:space:]]*//p' | tr -d '"' | tr -d "'" | tr -d '}' | tr -d ',' | xargs
    return 0
  fi
  echo "$fm" | awk '
    /^generated:/ { inblock = 1; next }
    inblock && /^[^[:space:]]/ { inblock = 0 }
    inblock && /at:/ {
      sub(/.*at:[[:space:]]*/, "")
      gsub(/["'\'',}]/, "")
      print
      exit
    }' | xargs || true
}

# Print current verified.at / by pairs, one per line as "at|by"
# Handles both a bare mapping and a list of mappings, best-effort.
extract_verified_events() {
  local fm="$1"
  if ! echo "$fm" | grep -qE "^verified:"; then
    return 0
  fi
  echo "$fm" | awk '
    /^verified:/ {
      inblock = 1
      line = $0
      sub(/^verified:[[:space:]]*/, "", line)
      if (line ~ /by:/ && line ~ /at:/) {
        by = line
        at = line
        sub(/.*by:[[:space:]]*/, "", by)
        sub(/[,}].*/, "", by)
        gsub(/["'\'']/, "", by)
        sub(/.*at:[[:space:]]*/, "", at)
        sub(/[,}].*/, "", at)
        gsub(/["'\'']/, "", at)
        print at "|" by
      }
      next
    }
    inblock && /^[^[:space:]]/ { inblock = 0 }
    inblock {
      if ($0 ~ /by:/) {
        by = $0
        sub(/.*by:[[:space:]]*/, "", by)
        gsub(/["'\''},]/, "", by)
      }
      if ($0 ~ /at:/) {
        at = $0
        sub(/.*at:[[:space:]]*/, "", at)
        gsub(/["'\''},]/, "", at)
        if (by != "") {
          print at "|" by
          at = ""; by = ""
        }
      }
    }'
}

# Find all .md files, skipping hidden paths (names starting with .)
while IFS= read -r -d '' file; do
  TOTAL=$((TOTAL + 1))
  relative="${file#"$BUNDLE"/}"
  basename=$(basename "$file")

  # Skip reserved files (validate separately)
  if [[ "$basename" == "index.md" || "$basename" == "log.md" ]]; then
    if [[ "$basename" == "index.md" ]]; then
      if head -1 "$file" | grep -q "^---$"; then
        # Only the bundle-root index.md MAY have frontmatter
        if [[ "$relative" != "index.md" ]]; then
          echo -e "${RED}E3: $relative — index.md below the bundle root should not have frontmatter${NC}"
          ERRORS=$((ERRORS + 1))
        fi
      fi
    fi
    if [[ "$basename" == "log.md" ]]; then
      if head -1 "$file" | grep -q "^---$"; then
        echo -e "${RED}E3: $relative — log.md should not have frontmatter${NC}"
        ERRORS=$((ERRORS + 1))
      fi
      if ! grep -qE "^## [0-9]{4}-[0-9]{2}-[0-9]{2}" "$file" 2>/dev/null; then
        if [ -s "$file" ]; then
          echo -e "${YELLOW}W5: $relative — log.md has no ISO 8601 date headings${NC}"
          WARNINGS=$((WARNINGS + 1))
        fi
      fi
    fi
    continue
  fi

  # W8: no frontmatter → not a concept (v0.3: not a conformance failure)
  if ! head -1 "$file" | grep -q "^---$"; then
    echo -e "${YELLOW}W8: $relative — not a concept (no YAML frontmatter)${NC}"
    WARNINGS=$((WARNINGS + 1))
    NOT_CONCEPTS=$((NOT_CONCEPTS + 1))
    continue
  fi

  # Extract frontmatter (between first --- and second ---)
  frontmatter=$(sed -n '2,/^---$/p' "$file" | sed '$d')

  # W8: missing or empty type → not a concept
  type_value=$(extract_type "$frontmatter")
  if [ -z "$type_value" ]; then
    echo -e "${YELLOW}W8: $relative — not a concept (missing or empty 'type' field)${NC}"
    WARNINGS=$((WARNINGS + 1))
    NOT_CONCEPTS=$((NOT_CONCEPTS + 1))
    continue
  fi

  CONCEPTS=$((CONCEPTS + 1))

  # W9: Attested Computation should have runtime
  if [[ "$type_value" == "Attested Computation" ]]; then
    ATTESTED_COMPUTATIONS=$((ATTESTED_COMPUTATIONS + 1))
    if ! echo "$frontmatter" | grep -qE "^runtime:"; then
      echo -e "${YELLOW}W9: $relative — Attested Computation missing required 'runtime' field${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
    if ! echo "$frontmatter" | grep -qE "^attester:"; then
      echo -e "${BLUE}I2: $relative — without an attester, consumers cannot show values as attested${NC}"
      INFOS=$((INFOS + 1))
    fi
  fi

  # Warnings for recommended fields
  if ! echo "$frontmatter" | grep -qE "^title:"; then
    echo -e "${YELLOW}W1: $relative — missing recommended 'title' field${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi
  if ! echo "$frontmatter" | grep -qE "^description:"; then
    echo -e "${YELLOW}W1: $relative — missing recommended 'description' field${NC}"
    WARNINGS=$((WARNINGS + 1))
  fi

  # Trust fields
  generated_at=""
  if echo "$frontmatter" | grep -qE "^generated:"; then
    WITH_GENERATED=$((WITH_GENERATED + 1))
    generated_at=$(extract_generated_at "$frontmatter" || true)
    generated_at=$(normalize_ts "$generated_at")
  else
    if echo "$frontmatter" | grep -qE "^timestamp:"; then
      echo -e "${YELLOW}W3: $relative — using legacy 'timestamp' field, consider migrating to 'generated'${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi

  if echo "$frontmatter" | grep -qE "^verified:"; then
    current_human=0
    current_machine=0
    current_any=0
    while IFS='|' read -r ev_at ev_by; do
      [ -z "${ev_at:-}" ] && continue
      ev_at_n=$(normalize_ts "$ev_at")
      is_current=1
      if [ -n "$generated_at" ]; then
        if [[ "$ev_at_n" < "$generated_at" ]]; then
          is_current=0
        fi
      fi
      if [ "$is_current" -eq 1 ]; then
        current_any=1
        if echo "$ev_by" | grep -qE '^human:'; then
          current_human=1
        else
          current_machine=1
        fi
      fi
    done < <(extract_verified_events "$frontmatter")

    if [ "$current_any" -eq 1 ]; then
      WITH_VERIFIED=$((WITH_VERIFIED + 1))
      if [ "$current_human" -eq 1 ]; then
        HUMAN_VERIFIED=$((HUMAN_VERIFIED + 1))
      elif [ "$current_machine" -eq 1 ]; then
        MACHINE_VERIFIED=$((MACHINE_VERIFIED + 1))
      fi
    else
      STALE_VERIFICATION=$((STALE_VERIFICATION + 1))
      echo -e "${BLUE}I1: $relative — no verification is current (each verified event is older than generated.at)${NC}"
      INFOS=$((INFOS + 1))
    fi
  fi

  # Provenance
  if echo "$frontmatter" | grep -qE "^sources:"; then
    WITH_SOURCES=$((WITH_SOURCES + 1))
    sources_block=$(echo "$frontmatter" | awk '
      /^sources:/ { inblock = 1; next }
      inblock && /^[^[:space:]]/ { inblock = 0 }
      inblock')
    missing=$(echo "$sources_block" | awk '
      /^[[:space:]]*-[[:space:]]/ { if (started && !has) bad++; started = 1; has = 0 }
      /^[[:space:]]*(-[[:space:]]*)?resource:/ { if (started) has = 1 }
      END { if (started && !has) bad++; print bad + 0 }')
    if [ "$missing" -gt 0 ]; then
      echo -e "${YELLOW}W6: $relative — $missing sources entry/entries missing 'resource' field${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi

  # Lifecycle
  status_value=""
  if echo "$frontmatter" | grep -qE "^status:"; then
    WITH_STATUS=$((WITH_STATUS + 1))
    status_value=$(extract_status "$frontmatter")
    case "$status_value" in
      draft)
        DRAFT_COUNT=$((DRAFT_COUNT + 1))
        ;;
      deprecated)
        DEPRECATED_COUNT=$((DEPRECATED_COUNT + 1))
        ;;
      stable)
        ;;
      *)
        echo -e "${YELLOW}W11: $relative — unknown status value '$status_value' (expected: draft|stable|deprecated); consumers treat it as not current${NC}"
        WARNINGS=$((WARNINGS + 1))
        ;;
    esac
  fi

  if echo "$frontmatter" | grep -qE "^superseded_by:"; then
    WITH_SUPERSEDED=$((WITH_SUPERSEDED + 1))
    if [[ "$status_value" != "deprecated" ]]; then
      echo -e "${YELLOW}W10: $relative — superseded_by has a meaning only with status: deprecated${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi

  # Staleness
  if echo "$frontmatter" | grep -qE "^stale_after:"; then
    stale_date=$(echo "$frontmatter" | grep -E "^stale_after:" | sed 's/^stale_after:[[:space:]]*//' | tr -d '"' | tr -d "'" | xargs)
    stale_date_n=$(normalize_ts "$stale_date")
    if [[ "$NOW" > "$stale_date_n" ]] || [[ "$NOW" == "$stale_date_n" ]]; then
      STALE_COUNT=$((STALE_COUNT + 1))
      echo -e "${YELLOW}W7: $relative — content is STALE (stale_after: $stale_date)${NC}"
      WARNINGS=$((WARNINGS + 1))
    fi
  fi

done < <(find "$BUNDLE" \( -name '.*' -prune \) -o -name '*.md' -type f -print0 | sort -z)

# Summary
echo ""
echo "---"
echo -e "${CYAN}Summary${NC}"
echo "Files scanned: $TOTAL"
echo "Concept files: $CONCEPTS"
if [ $NOT_CONCEPTS -gt 0 ]; then
  echo "Non-concept .md files: $NOT_CONCEPTS (permitted)"
fi
echo ""

if [ $ERRORS -eq 0 ]; then
  echo -e "${GREEN}✅ Bundle is OKF v0.3 conformant${NC}"
else
  echo -e "${RED}❌ $ERRORS error(s) — bundle is NOT conformant${NC}"
fi

if [ $WARNINGS -gt 0 ]; then
  echo -e "${YELLOW}⚠  $WARNINGS warning(s)${NC}"
fi
if [ $INFOS -gt 0 ]; then
  echo -e "${BLUE}ℹ  $INFOS info message(s)${NC}"
fi

echo ""
echo -e "${CYAN}v0.3 Features${NC}"

echo ""
echo "Trust (current events only):"
if [ $WITH_GENERATED -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $WITH_GENERATED concepts with 'generated' field"
fi
if [ $WITH_VERIFIED -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $WITH_VERIFIED concepts with a current 'verified' event"
  if [ $HUMAN_VERIFIED -gt 0 ]; then
    echo -e "      ${GREEN}✓${NC} $HUMAN_VERIFIED human-reviewed"
  fi
  if [ $MACHINE_VERIFIED -gt 0 ]; then
    echo -e "      ${BLUE}○${NC} $MACHINE_VERIFIED machine-confirmed only"
  fi
fi
if [ $STALE_VERIFICATION -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $STALE_VERIFICATION concept(s) have only stale verification (older than generated.at)"
fi
UNVERIFIED=$((CONCEPTS - WITH_VERIFIED))
if [ $UNVERIFIED -gt 0 ]; then
  echo -e "      ${YELLOW}○${NC} $UNVERIFIED unverified"
fi

echo ""
echo "Provenance:"
if [ $WITH_SOURCES -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $WITH_SOURCES concepts with 'sources' field"
else
  echo -e "  ${YELLOW}○${NC} No concepts with provenance tracking"
fi

echo ""
echo "Lifecycle:"
if [ $WITH_STATUS -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $WITH_STATUS concepts with explicit 'status'"
fi
if [ $DRAFT_COUNT -gt 0 ]; then
  echo -e "      ${YELLOW}○${NC} $DRAFT_COUNT draft"
fi
if [ $DEPRECATED_COUNT -gt 0 ]; then
  echo -e "      ${YELLOW}○${NC} $DEPRECATED_COUNT deprecated"
fi
if [ $WITH_SUPERSEDED -gt 0 ]; then
  echo -e "  ${BLUE}ℹ${NC}  $WITH_SUPERSEDED concepts with 'superseded_by'"
fi
if [ $STALE_COUNT -gt 0 ]; then
  echo -e "  ${RED}⚠${NC}  $STALE_COUNT concepts are STALE (past stale_after)"
fi

if [ $ATTESTED_COMPUTATIONS -gt 0 ]; then
  echo ""
  echo "Attested Computations:"
  echo -e "  ${BLUE}ℹ${NC}  $ATTESTED_COMPUTATIONS Attested Computation concept(s)"
fi

echo ""
exit $ERRORS
