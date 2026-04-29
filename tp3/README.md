# TP 3 — Mon premier Playbook YAML complet

**Durée :** 90 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Fichiers fournis

| Fichier | Statut | À faire |
|---|---|---|
| `ansible.cfg` | ✅ Prêt | Rien |
| `inventory/hosts.ini` | ✅ Prêt | Rien |
| `vars/webserver.yml` | ✅ Prêt | Adapter les valeurs si besoin |
| `templates/index.html.j2` | ⚠️ Squelette | Compléter les `___________` |
| `webserver.yml` | ⚠️ Squelette | Compléter les `___________` |

## Ordre de travail recommandé

```bash
cd ~/exercices/tp3

# 1. Compléter templates/index.html.j2
#    → Remplacer ___________ par les bons facts Ansible

# 2. Compléter webserver.yml
#    → Remplir hosts:, become:, notify:, enabled:, etc.

# 3. Vérifier la syntaxe YAML
ansible-playbook --syntax-check webserver.yml

# 4. Dry run
ansible-playbook --check --diff webserver.yml

# 5. Exécuter
ansible-playbook webserver.yml

# 6. TEST OBLIGATOIRE — idempotence
ansible-playbook webserver.yml
# → Le 2ème passage doit afficher 0 changed

# 7. Tester les tags
ansible-playbook webserver.yml --tags "configuration"
ansible-playbook webserver.yml --skip-tags "installation"
ansible-playbook webserver.yml --list-tasks
```

## Facts Ansible utiles pour le template

| Variable | Contenu |
|---|---|
| `ansible_hostname` | Nom du serveur |
| `ansible_distribution` | "Ubuntu" ou "Rocky" |
| `ansible_distribution_version` | "24.04" ou "9.4" |
| `ansible_default_ipv4.address` | IP principale |
| `ansible_processor_vcpus` | Nombre de vCPU |
| `ansible_memtotal_mb` | RAM totale en MB |
| `ansible_date_time.date` | Date de déploiement |
