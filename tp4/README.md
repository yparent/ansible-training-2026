# TP 4 — Structures de contrôle

**Durée :** 30 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Objectif

Réécrire le playbook du TP3 avec **un seul play** `hosts: all_nodes`
qui s'adapte automatiquement à l'OS via `when:`, `loop:` et `set_fact:`.

## Fichier à compléter

```
tp4/webserver_v2.yml   ← Tous les ___________ à remplir
```

## Rappel des structures

```yaml
# when: — condition
when: ansible_os_family == "Debian"

# loop: — boucle
loop: [curl, wget, git, tree]

# set_fact: — variable calculée
set_fact:
  web_service: "{{ 'nginx' if ansible_os_family == 'Debian' else 'httpd' }}"
```

## Commandes

```bash
cd ~/exercices/tp4

ansible-playbook --syntax-check webserver_v2.yml
ansible-playbook webserver_v2.yml
ansible-playbook webserver_v2.yml   # 2ème passage → 0 changed
```

## Résultat attendu

- 1 seul play ciblant `all_nodes`
- nginx démarré sur node-ubuntu, httpd sur node-rocky
- `web_service` calculé automatiquement selon l'OS
- 0 `changed` au 2ème passage
