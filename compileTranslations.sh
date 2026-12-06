#!/bin/sh
set -eu

NAME=freon@UshakovVasilii_Github.yahoo.com
PO_DIR="$NAME/po"
LOCALE_DIR="$NAME/locale"

command -v msgfmt >/dev/null 2>&1 || { echo "msgfmt is required (install gettext)." >&2; exit 1; }

if [ "$#" -gt 0 ]; then
    languages="$*"
else
    languages=""
    for po_file in "$PO_DIR"/*.po; do
        [ -f "$po_file" ] || continue
        language=$(basename "$po_file" .po)
        languages="$languages $language"
    done
fi

for language in $languages; do
    po_file="$PO_DIR/$language.po"
    mo_file="$LOCALE_DIR/$language/LC_MESSAGES/freon.mo"
    [ -f "$po_file" ] || { echo "Missing translation catalog: $po_file" >&2; exit 1; }
    mkdir -p "$(dirname "$mo_file")"
    msgfmt --check --statistics "$po_file" -o "$mo_file"
done
