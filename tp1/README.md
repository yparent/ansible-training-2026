# TP 1 — Premier contact avec Ansible

**Durée :** 30 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Ce que vous allez faire

1. Vérifier l'installation d'Ansible sur le contrôleur
2. Lire et comprendre `ansible.cfg` et `inventory/hosts.ini`
3. Lancer votre premier `ansible all -m ping`
4. Explorer les commandes de diagnostic

## Commandes à exécuter dans l'ordre

```bash
# Étape 3 — Vérifier Ansible
ansible --version

# Étape 4 — Explorer le répertoire
cd ~/exercices
ls -la

# Étape 5 — Lire la configuration
cat ansible.cfg

# Étape 6 — Lire l'inventaire
cat inventory/hosts.ini

# Étape 7 — Lister les hosts
ansible all --list-hosts

# Étape 8 — PREMIER PING
ansible all -m ping

# Étape 9 — Configuration active
ansible-config dump --only-changed

# Étape 10 — Cibler un groupe ou un host
ansible nodes_rocky   -m ping
ansible node-ubuntu   -m ping
```

## Questions de réflexion

Répondez dans votre cahier de TPs avant de regarder la réponse.

1. Pourquoi Ansible est-il installé UNIQUEMENT sur le contrôleur ?
2. Que signifie "agentless" ? Quel protocole Ansible utilise-t-il pour Linux ?
3. `host_key_checking = False` — pourquoi c'est dangereux en production ?
4. Dans quel ordre Ansible cherche-t-il `ansible.cfg` ?
5. Le module `ping` d'Ansible — fait-il un ping réseau ICMP ?

## Bonus

```bash
# Inventaire en JSON
ansible-inventory --list | jq .

# Debug SSH complet
ansible all -m ping -vvv

# Python3 sur les nœuds
ansible all -m command -a "python3 --version"
```
