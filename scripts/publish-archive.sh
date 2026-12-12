#!/usr/bin/env bash
# Turns this repository into the static Petly ID site, from the zip that the app's
# admin page exports ("Exportera statiskt arkiv"). Used by the "Publish static archive"
# workflow (.github/workflows/publish-archive.yml); it can also be run by hand:
#
#   scripts/publish-archive.sh path/to/petly-archive-2026-12-12.zip
#
# It checks the zip first and stops, changing nothing, if anything looks wrong.
# Then it replaces the site files (index.html, 404.html, css/, images/, privacy/, t/)
# with the zip's files. README.md, docs/, scripts/, upload/ and .github/ are kept.
set -euo pipefail

zip_file="${1:?Usage: scripts/publish-archive.sh path/to/petly-archive.zip}"
site="$(cd "$(dirname "$0")/.." && pwd)"
work="$(mktemp -d)"
trap 'rm -rf "$work"' EXIT

fail() { echo "STOPPED, nothing was changed: $*" >&2; exit 1; }

# ---------- 1. check the zip ----------

# every path must stay inside the site (no /absolute or ../ paths)
if unzip -Z1 "$zip_file" | grep -qE '(^/|(^|/)\.\.(/|$))'; then
    fail "the zip has a path outside the site."
fi
unzip -q "$zip_file" -d "$work"

for required in .nojekyll index.html 404.html privacy/index.html css/style.css; do
    [ -e "$work/$required" ] || fail "the zip has no $required. Is it the archive from the admin page?"
done
[ -d "$work/t" ] || fail "the zip has no t/ folder (tag pages)."

# the archive is plain pages: no scripts and no forms
if grep -rlE '<script|<form' --include='*.html' "$work" >/dev/null; then
    fail "a page has a <script> or a <form>: $(grep -rlE '<script|<form' --include='*.html' "$work" | head -1 | sed "s|$work/||")"
fi

# a tag page must never show its own code as text (the code is only in the address)
tags=0
for page in "$work"/t/*/index.html; do
    [ -e "$page" ] || continue
    code="$(basename "$(dirname "$page")")"
    [[ "$code" =~ ^[A-Z0-9]{8}$ ]] || fail "t/$code is not an 8-character tag code."
    if grep -qi "$code" "$page"; then
        fail "the page for one tag shows its tag code as text (t/$code/index.html)."
    fi
    tags=$((tags + 1))
done
[ "$tags" -gt 0 ] || fail "the zip has no tag pages."

# ---------- 2. replace the site files ----------

keep='^(\.git|\.github|README\.md|docs|scripts|upload)$'
for entry in "$site"/* "$site"/.[!.]*; do
    [ -e "$entry" ] || continue
    name="$(basename "$entry")"
    [[ "$name" =~ $keep ]] && continue
    rm -rf "$entry"
done
cp -R "$work"/. "$site"/

echo "Published the static archive: $tags tag pages."
