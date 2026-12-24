#!/usr/bin/env bash
# Lance le scanner guard-system-100s sur un dossier (par défaut : ce dépôt).
# Usage : ./"guard-system-100s - demarrer.sh" [dossier à scanner] [options du scanner]
# Aucune dépendance npm, aucun .env : seulement Node 20+ et git.
ICI="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
RACINE="$(cd "$ICI/../.." && pwd)"
SCANNER="$RACINE/plugin/skills/guard-system-100s/audit.mjs"

pause() { if [ -t 0 ]; then read -r -p "Entrée pour fermer… " _; fi; }

if [ ! -f "$SCANNER" ]; then echo "Scanner introuvable : $SCANNER"; pause; exit 1; fi
if ! command -v node >/dev/null 2>&1; then echo "Node.js n'est pas installé (il faut la version 20 ou plus)."; pause; exit 1; fi
MAJEURE="$(node -p 'process.versions.node.split(".")[0]')"
if [ "$MAJEURE" -lt 20 ]; then echo "Node $MAJEURE trouvé : il faut la version 20 ou plus."; pause; exit 1; fi

CIBLE="${1:-$RACINE}"
[ $# -gt 0 ] && shift
if [ ! -d "$CIBLE" ]; then echo "Dossier introuvable : $CIBLE"; pause; exit 1; fi

node "$SCANNER" "$CIBLE" --sans-reseau "$@"
CODE=$?
echo
if [ $CODE -eq 0 ]; then echo "Aucun bloquant."; else echo "Code $CODE : au moins un bloquant (lire chaque ligne avant de conclure : faux positif possible)."; fi
pause
exit $CODE
