guard-system-100s : le garde-fou du code 100S (plugin Claude Code + scanner en ligne de commande)

Dossier code : racine du dépôt ; le scanner est plugin/skills/guard-system-100s/audit.mjs, le garde plugin/hooks/register.tsx
Dépôt : https://github.com/100sluca/guard-system-100s (branche main)
Lancer : guard-system-100s - demarrer.sh (Linux/WSL) ou .bat (Windows)  (= node plugin/skills/guard-system-100s/audit.mjs <dossier> --sans-reseau)

Front : aucun (pas de serveur ; le bandeau vit dans Claude Code)
Back : aucun en local (aucun port : rien à inscrire au registre des ports)
Bdd : aucune (rapport écrit dans <projet>/__guard-system-100s/, ignoré par git)
Internet : distribué comme plugin Claude Code depuis GitHub (claude plugin marketplace add 100sluca/guard-system-100s)

Projet : scanner de secrets et de code à risque + garde avant écriture, commit et push, pour tous les projets 100S.
Last update : version 0.3.0 ; récap créé (SIN-5, Kevin Mitnick), relu et lanceur .sh retesté (SIN-7, Linus 2)
Last update date : 2026_12_24
Next update : à définir (pistes sécurité dans le commentaire de SIN-5 : faux positifs sur lui-même, garde qui laisse passer en cas d'erreur)
À ne pas oublier : le scanner sort en code 1 sur son propre dépôt : 4 bloquants + 1 important, tous des faux positifs (ses propres motifs dans regles.mjs, audit.mjs, register.tsx et l'exemple de references/01-secrets.md) ; le .bat n'a pas encore été testé sous Windows
