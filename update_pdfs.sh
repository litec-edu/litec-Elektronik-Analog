#!/bin/bash
# Regeneriert für jede Markdown-Datei (*.md), zu der bereits eine gleichnamige
# PDF-Datei existiert, das PDF neu:
#   - Marp-Präsentationen (YAML-Frontmatter "marp: true") mit marp-cli
#   - alle anderen Markdown-Dokumente mit pandoc

set -uo pipefail

# Aus VS Code übernommene LD_LIBRARY_PATH-Einträge (gebundled libstdc++ der
# IDE) machen node (marp-cli) und rsvg-convert kaputt -> für dieses Skript entfernen.
unset LD_LIBRARY_PATH

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$SCRIPT_DIR"

# Temporäre Header-Datei mit LaTeX-Deklarationen für Unicode-Zeichen,
# die pdflatex nicht direkt verarbeiten kann.
HEADER="$(mktemp)"
trap 'rm -f "$HEADER"' EXIT
cat > "$HEADER" <<'EOF'
\usepackage{amssymb}
\usepackage{pifont}
\DeclareUnicodeCharacter{FE0F}{}                      % Variations-Selektor
\DeclareUnicodeCharacter{2248}{\ensuremath{\approx}}   % ≈
\DeclareUnicodeCharacter{26A0}{\ding{43}}              % ⚠
\DeclareUnicodeCharacter{2705}{\ding{52}}              % ✅
\DeclareUnicodeCharacter{2713}{\checkmark}             % ✓
\DeclareUnicodeCharacter{274C}{\ding{56}}              % ❌
EOF

# Liefert 0 (true), wenn die Datei im YAML-Frontmatter "marp: true" gesetzt hat.
is_marp() {
    awk '
        NR == 1 { if ($0 !~ /^---[[:space:]]*$/) exit 1; next }
        /^---[[:space:]]*$/ { exit 1 }
        /^marp:[[:space:]]*true/ { exit 0 }
    ' "$1"
}

# Browser für das PDF-Rendering von marp: CHROME_PATH > chromium > google-chrome
MARP_BROWSER=()
if [ -n "${CHROME_PATH:-}" ]; then
    MARP_BROWSER=(--browser-path "$CHROME_PATH")
elif command -v chromium >/dev/null 2>&1; then
    MARP_BROWSER=(--browser-path "$(command -v chromium)")
elif command -v google-chrome >/dev/null 2>&1; then
    MARP_BROWSER=(--browser-path "$(command -v google-chrome)")
fi

fail=0
while IFS= read -r md; do
    pdf="${md%.md}.pdf"
    if [ ! -f "$pdf" ]; then
        echo "Überspringe (kein PDF vorhanden): $md"
        continue
    fi
    if is_marp "$md"; then
        if ! command -v marp >/dev/null 2>&1; then
            echo "FEHLER: marp-CLI nicht installiert (npm install -g @marp-team/marp-cli): $md" >&2
            fail=1
            continue
        fi
        echo "Erzeuge neu (marp): $pdf"
        # < /dev/null: marp liest sonst die pipe der while-Schleife als 2. Eingabe
        if ! marp --allow-local-files ${MARP_BROWSER[@]+"${MARP_BROWSER[@]}"} "$md" -o "$pdf" < /dev/null; then
            echo "FEHLER bei: $md" >&2
            fail=1
        fi
    else
        echo "Erzeuge neu (pandoc): $pdf"
        if ! pandoc "$md" -o "$pdf" \
                --resource-path="$(dirname "$md")" \
                --include-in-header="$HEADER"; then
            echo "FEHLER bei: $md" >&2
            fail=1
        fi
    fi
done < <(find . -type f -name "*.md" | sort)

exit "$fail"
