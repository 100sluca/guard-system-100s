# 4-archi

Pas encore de schéma (24/12/2026). Le plan du code (Floorplan) et les schémas (Archify) demandent une session Claude Code avec le plugin recap-system-100s : `/recap-system-100s -a`. Aucun schéma inventé à la main.

Relu le 24/12/2026 (SIN-7, Linus 2) : toujours pas fait, pour trois raisons.
- La pièce 4 ne se refait que sur `-a`, `-v` ou `-final`, et personne ne l'a demandée.
- `carte.mjs` clone au premier usage deux moteurs tiers depuis GitHub (Archify et Floorplan, MIT) : c'est une installation de code téléchargé, qui demande d'abord l'audit de sécurité de `regles-communes-100s`.
- Archify vérifie le dessin dans un vrai navigateur, ce qu'on n'a pas vérifié sur cette machine (agent Paperclip, WSL).
