> ⚠️ **Version corrigée** — Tous les squelettes sont complétés.
> Nœuds : `node1` (Ubuntu 24.04) et `node2` (Rocky Linux 9.4).
> Ne pas distribuer aux stagiaires avant la fin de la formation.

# ⚡ Ansible 2026 — Formation 2 jours — CORRIGÉ COMPLET

Dépôt de travail pour la formation **Ansible 2026** (ansible 10.x / ansible-core 2.17).

## Votre environnement — 3 machines par stagiaire

| Machine | Rôle | OS | Accès |
|---|---|---|---|
| `ansible-ctrl-XX` | Contrôleur Ansible + IDE | Ubuntu 24.04 | https://labXX.formation-ansible.fr |
| `node1` | Nœud géré | Ubuntu 24.04 | SSH depuis le contrôleur uniquement |
| `node2` | Nœud géré | Rocky Linux 9.4 | SSH depuis le contrôleur uniquement |

## Premiers pas

```bash
# 1. Cloner ce dépôt sur le contrôleur
git clone https://github.com/[org]/ansible-training-2026.git ~/exercices
cd ~/exercices

# 2. Vérifier Ansible
ansible --version

# 3. Vérifier la connectivité
ansible all -m ping
```

## Structure du dépôt

```
.
├── ansible.cfg          ← Configuration Ansible partagée
├── inventory/
│   └── hosts.ini        ← Inventaire statique (vos 2 nœuds)
├── group_vars/
│   └── all.yml          ← Variables communes
├── tp1/                 ← TP 1 — Premier contact
├── tp2/                 ← TP 2 — Commandes Ad Hoc
├── tp3/                 ← TP 3 — Playbook YAML complet
├── tp4/                 ← TP 4 — Structures de contrôle
├── tp5/                 ← TP 5 — Ansible Vault
├── tp6/                 ← TP 6 — Templates Jinja2
├── tp7/                 ← TP 7 — Inventaire Dynamique
├── tp8_roles/           ← TP 8 — Rôles Ansible
└── tp_final/            ← TP Final — Stack LAMP
```

## Progression pédagogique

| TP | Compétence | Durée |
|---|---|---|
| TP 1 | Premier contact, ping, ansible.cfg | 30 min |
| TP 2 | Commandes ad hoc (10 exercices) | 45 min |
| TP 3 | Playbook YAML, handlers, tags, idempotence | 90 min |
| TP 4 | `when`, `loop`, `set_fact`, `include_tasks` | 30 min |
| TP 5 | Ansible Vault, chiffrement AES-256 | 30 min |
| TP 6 | Templates Jinja2, filtres, rapport HTML | 45 min |
| TP 7 | Inventaire dynamique OVH/OpenStack | 20 min |
| TP 8 | Rôles : structure, defaults, handlers | 45 min |
| TP Final | Projet LAMP intégratif | 90 min |

## Règle numéro 1

```
Vous travaillez TOUJOURS depuis le contrôleur.
Ansible va vers les nœuds, pas l'inverse.
```

---
Formation Ansible 2026 — Yohan Parent — VY Formation / ysycloud
