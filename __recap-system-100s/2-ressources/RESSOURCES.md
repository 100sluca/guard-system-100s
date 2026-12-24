# Ressources du projet guard-system-100s

> Mis à jour le 24/12/2026 · **aucune valeur secrète ici** : seulement les noms, les formats, les comptes et où tout trouver.
> Source : lecture du dépôt au commit `b54d18e` (24/12/2026, Kevin Mitnick, smoke test SIN-5).

Le projet n'utilise **aucun compte payant, aucune clé d'API, aucune variable d'environnement** :
c'est un plugin Claude Code et un script Node sans dépendance npm. Les `process.env.…` présents dans
`plugin/skills/guard-system-100s/references/*.md` et `plugin/hooks/register.test.tsx` sont des
exemples pédagogiques ou de test, pas des variables lues par le projet.

## 1. Comptes

| Fournisseur | Compte | Organisation / projet / ID | Sert à | Lien console |
|---|---|---|---|---|
| GitHub | `100sluca` | dépôt `100sluca/guard-system-100s` | Code, distribution du plugin (marketplace Claude Code) | https://github.com/100sluca/guard-system-100s |

## 2. Services et adresses

| Source | Ressource | Adresse | À quoi ça sert | Projet | État |
|---|---|---|---|---|---|
| GitHub | Marketplace Claude Code | `claude plugin marketplace add 100sluca/guard-system-100s` | Installer le plugin | `.claude-plugin/marketplace.json` | actif |
| npm registry | `npm audit` | registre npm public | Vulnérabilités des dépendances du projet scanné (désactivable : `--sans-reseau`) | `audit.mjs` | appelé seulement sur un projet avec `package.json` |

**Services écartés :** aucun connu.

## 3. Variables d'environnement

Aucune lue par le projet (vérifié : `grep process.env` dans `plugin/`, 24/12/2026).

## 4. Clés d'API et fournisseurs

Aucune.

## 5. Jetons, accès et scopes

| Fournisseur | Jeton ou accès | Scopes et droits | Utilisé par | Stocké où | Expiration | Lien |
|---|---|---|---|---|---|---|
| GitHub | Accès en écriture au dépôt (contributeurs) | push de branches, PR ; merge par Luca | développeurs / agents 100S | hors dépôt (compte de chaque contributeur) | à préciser | https://github.com/100sluca/guard-system-100s/settings/access |

## 6. API publiques sans clé

| Source | Adresse | Usage | Projet |
|---|---|---|---|
| npm | registre npm (via `npm audit`) | audit des dépendances du projet scanné | `audit.mjs` |

## 7. Ports locaux

Aucun : pas de serveur local (rien à inscrire au registre des ports 100S).

| Port | Service | Commande |
|---|---|---|
| – | – | – |

## Outils facultatifs (détectés, pas fournis)

`gitleaks`, `semgrep`, `osv-scanner` : utilisés par le scanner s'ils sont installés (`/guard-system-100s -installer`). Absents de l'environnement du smoke test le 24/12/2026.
