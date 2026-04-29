# TP 8 — Rôles Ansible

**Durée :** 45 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Objectif

Comprendre la structure d'un rôle et utiliser le rôle `webserver` fourni
dans un playbook propre de 15 lignes.

## Structure du rôle fournie

```
roles/webserver/
├── defaults/main.yml     ✅ Prêt — variables modifiables
├── tasks/
│   ├── main.yml          ✅ Prêt — délègue aux sous-fichiers
│   ├── install.yml       ⚠️ Compléter les when:
│   ├── configure.yml     ✅ Prêt
│   └── service.yml       ⚠️ Compléter le set_fact
├── handlers/main.yml     ✅ Prêt
├── templates/
│   └── index.html.j2     ✅ Prêt
└── meta/main.yml         ✅ Prêt
```

## Fichiers à compléter

**`roles/webserver/tasks/install.yml`** — 2 conditions `when:` :
```yaml
when: ansible_os_family == "___________"
```

**`roles/webserver/tasks/service.yml`** — 1 valeur dans `set_fact` :
```yaml
web_service_name: "{{ 'nginx' if ansible_os_family == 'Debian' else '___________' }}"
```

**`site.yml`** — 2 blancs :
```yaml
hosts: ___________
- role: ___________
```

## Commandes

```bash
cd ~/exercices/tp8_roles

# Vérifier la structure du rôle
tree roles/

# Syntaxe
ansible-playbook --syntax-check site.yml

# Exécuter
ansible-playbook site.yml

# Idempotence
ansible-playbook site.yml   # → 0 changed

# Surcharger une variable depuis la CLI
ansible-playbook site.yml -e "webserver_http_port=8080"

# Voir les variables par défaut du rôle
cat roles/webserver/defaults/main.yml
```

## Variables du rôle

Définies dans `roles/webserver/defaults/main.yml`, surchargeable partout :

| Variable | Défaut | Description |
|---|---|---|
| `webserver_http_port` | `80` | Port d'écoute |
| `webserver_doc_root` | `/var/www/html` | Racine des documents |
| `webserver_app_name` | `"Mon Application"` | Titre affiché |
| `webserver_admin_email` | `"admin@example.com"` | Email de contact |
