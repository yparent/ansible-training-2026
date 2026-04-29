# TP 6 — Templates Jinja2

**Durée :** 45 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Fichiers fournis

| Fichier | À faire |
|---|---|
| `group_vars/all.yml` | Prêt — variables pour les templates |
| `templates/nginx.conf.j2` | Compléter les `___________` |
| `templates/rapport.html.j2` | Compléter les `___________` |
| `tp6.yml` | Prêt — déploie nginx.conf |
| `rapport.yml` | Compléter les `___________` |

## Partie A — nginx.conf adaptatif

```bash
cd ~/exercices/tp6

# Voir le diff AVANT d'appliquer
ansible-playbook tp6.yml --check --diff

# Appliquer
ansible-playbook tp6.yml
```

**Points à compléter dans `nginx.conf.j2` :**
- `worker_processes` → utiliser `ansible_processor_vcpus` comme défaut
- `worker_connections` → utiliser la variable définie dans `group_vars/all.yml`
- La boucle `{% for vhost in ___ %}` → itérer sur `virtual_hosts`
- `server_name` → utiliser `vhost.name`

## Partie B — Rapport HTML

```bash
# Compléter rapport.yml puis générer le rapport
ansible-playbook rapport.yml

# Ouvrir le rapport
# Dans code-server : clic droit sur ~/rapport-YYYY-MM-DD.html → Ouvrir avec → Aperçu
```

**Points à compléter dans `rapport.html.j2` :**
- La date de génération (`ansible_date_time.___`)
- Le groupe à itérer (`groups["___"]`)
- La distribution (`hostvars[host].ansible_distribution`)
- La RAM (`hostvars[host].ansible_memtotal_mb`)

**Points à compléter dans `rapport.yml` :**
- `hosts:` du play de collecte
- `gather_facts:` — doit être `true`
- `connection:` du play localhost

## Filtres Jinja2 à utiliser

```
{{ variable | default(valeur) }}
{{ variable | upper }}
{{ liste | length }}
{{ liste | join(", ") }}
{{ liste | map("extract", hostvars, "fact") | map("int") | sum }}
```
