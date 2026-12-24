# Fabrication du projet guard-system-100s

> Mis à jour le 24/12/2026 · code au commit `b54d18e` · **de quoi le projet est fait, et pourquoi**.
> Ce qu'il *utilise* (comptes, services, clés, variables) est dans [RESSOURCES.md](../2-ressources/RESSOURCES.md).
> Comment il *marche* est dans les cartes : [4-archi/](../4-archi/).

## En bref

- **3 morceaux.** Le garde (`plugin/hooks/register.tsx`), chargé par Claude Code, contrôle chaque écriture (Write, Edit, NotebookEdit) et chaque `git add/commit/push` lancé dans le shell ; le scanner (`plugin/skills/guard-system-100s/audit.mjs` + `regles.mjs`) tourne en ligne de commande ou appelé par le garde ; le skill (`SKILL.md`, `references/` en 15 domaines, `NOTIONS.md`) guide Claude pour les revues.
- **Les données.** Aucune base. Chaque projet scanné reçoit un dossier `__guard-system-100s/` (rapport, journal, mode), ignoré par git.
- **L'IA.** Aucun appel d'API d'IA dans le code. Le plugin s'appuie sur Claude Code (hooks, règles ajoutées au prompt, relance de Claude) : c'est Claude, dans la session de l'utilisateur, qui fait les revues.

## 1. La stack

Aucune dépendance npm déclarée (pas de `package.json`) ; vérifié le 24/12/2026 en lisant les `import` des fichiers.

### Front

| Rôle | Techno | Version | Licence | Où |
|---|---|---|---|---|
| Bandeau au-dessus de la saisie | API de plugins Claude Code (`claude-code`) | celle de Claude Code installé | propriétaire Anthropic | `plugin/hooks/register.tsx` |

### Back

| Rôle | Techno | Version | Licence | Où |
|---|---|---|---|---|
| Scanner | Node.js, modules intégrés (`node:child_process`, `node:fs`, `node:path`, `node:url`) | Node 20+ demandé (testé ici avec v24.24.0) | MIT (Node.js) | `plugin/skills/guard-system-100s/audit.mjs` |
| Motifs de détection | JavaScript (ESM) + types `.d.mts` | – | MIT (ce dépôt) | `plugin/skills/guard-system-100s/regles.mjs` |
| Garde / hooks | TypeScript (TSX) chargé par Claude Code | – | MIT (ce dépôt) | `plugin/hooks/register.tsx`, `hooks.json` |
| Tests du garde | `claude-code/testing` | celle de Claude Code | propriétaire Anthropic | `plugin/hooks/register.test.tsx` |

### Données, hébergement, livraison

| Rôle | Techno | Où |
|---|---|---|
| Distribution | Marketplace de plugins Claude Code sur GitHub | `.claude-plugin/marketplace.json`, `plugin/.claude-plugin/plugin.json` (v0.3.0) |
| Audit des dépendances du projet scanné | `npm audit` (facultatif, `--sans-reseau` pour l'éviter) | `audit.mjs` |

### Outils de fabrication

| Outil | Sert à |
|---|---|
| git | historique, contrôle `--staged` / `--push` / `--historique` |
| gitleaks, semgrep, osv-scanner (facultatifs) | contrôles en plus s'ils sont installés |

## 2. Les décisions

Seules les décisions lisibles dans le dépôt sont notées ; le reste est à préciser par l'auteur.

| Date | Décision | Pourquoi | Écarté | Trace |
|---|---|---|---|---|
| 27/10/2026 | Scanner sans aucune dépendance npm (modules Node intégrés) | Installable partout sans `npm install` ; rien à auditer côté chaîne d'approvisionnement | – | `audit.mjs` l. 23-26 |
| 27/10/2026 | `__guard-system-100s/` ignoré par git | Le rapport liste les points faibles du projet | – | `.gitignore` |
| 27/10/2026 | Distribution en plugin Claude Code via GitHub | Garde actif dans toutes les sessions, installation en deux commandes | – | `README.md` « Installer », commit `b54d18e` |

## 3. Les inspirations

Aucune reprise de code tiers repérée dans le dépôt (recherche de « inspiré », « d'après », « repris de », URL de dépôts tiers, 24/12/2026). Les références OWASP citées dans `references/` sont des renvois de lecture, pas du code copié.

| Source | Lien | Ce qu'on a repris | Licence | Ce que ça impose |
|---|---|---|---|---|
| – | – | – | – | – |

## 4. Les cartes

Pas encore de carte : les pièces 4 (Floorplan, Archify) et 5 (Remotion) attendent une session Claude Code avec le plugin recap-system-100s.

| Carte | Ce qu'elle montre | Code |
|---|---|---|
| – | – | – |

## 5. À faire

- Faire les cartes de `4-archi/` (`/recap-system-100s -a`) dans une session avec le plugin.
- Préciser les décisions passées (auteur du dépôt).
- Tester le lanceur `.bat` sous Windows (le `.sh` a été testé le 24/12/2026 sous WSL, Node v24.24.0).
