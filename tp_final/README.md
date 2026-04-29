# TP Final — Stack LAMP complète

**Durée :** 90 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Objectif

Déployer une stack LAMP (Linux + Apache/Nginx + MariaDB + PHP) sur les deux nœuds,
de façon sécurisée, idempotente et organisée en rôles.

## Critères de réussite (8 points)

| Critère | Commande de vérification |
|---|---|
| HTTP 200 sur les 2 nœuds | `curl -s -o /dev/null -w "%{http_code}" http://192.168.100.11` |
| Page PHP affiche "DB : OK" | `curl http://192.168.100.11 \| grep DB` |
| MariaDB + utilisateur app_user | `ansible all -m command -a "mysql -u app_user -p... app_db -e exit" -b` |
| Idempotence : 0 changed au 2ème passage | `ansible-playbook site.yml` × 2 |
| secrets.yml chiffré Vault | `cat vars/secrets.yml \| head -1` → `$ANSIBLE_VAULT` |
| 2 rôles présents | `ls roles/` |
| Templates Jinja2 | `ls roles/*/templates/` |
| ansible-lint sans erreur [E] | `ansible-lint site.yml` |

## Démarrage

```bash
cd ~/exercices/tp_final

# 1. Installer les collections
ansible-galaxy install -r requirements.yml

# 2. Créer les secrets (mot de passe : FormationAnsible2026)
ansible-vault create vars/secrets.yml

# 3. Configurer le mot de passe automatique
echo "FormationAnsible2026" > ~/.vault_pass
chmod 600 ~/.vault_pass
# Décommenter vault_password_file dans ansible.cfg

# 4. Compléter les blancs dans :
#    - roles/database/tasks/main.yml
#    - site.yml

# 5. Vérifier la syntaxe
ansible-playbook --syntax-check site.yml

# 6. Dry run
ansible-playbook --check site.yml

# 7. Déployer
ansible-playbook site.yml

# 8. Rejouer (doit afficher 0 changed)
ansible-playbook site.yml

# 9. Tester
curl http://192.168.100.11
curl http://192.168.100.21

# 10. Qualité de code
ansible-lint site.yml
```

## Structure attendue

```
tp_final/
├── site.yml                     ← Chef d'orchestre (court)
├── ansible.cfg
├── requirements.yml
├── inventory/hosts.ini
├── group_vars/
│   ├── all.yml                  ← Variables communes
│   ├── nodes_ubuntu.yml         ← web_package=nginx, php_packages...
│   └── nodes_rocky.yml          ← web_package=httpd, php_packages...
├── vars/
│   └── secrets.yml              ← CHIFFRÉ (à créer avec ansible-vault)
└── roles/
    ├── webserver/               ← Déjà structuré
    └── database/                ← tasks/main.yml à compléter
```
