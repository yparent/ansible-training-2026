# vars/ — Secrets Vault

Ce répertoire doit contenir `secrets.yml`, chiffré avec Ansible Vault.

## Créer le fichier

```bash
ansible-vault create vars/secrets.yml
# Mot de passe Vault : FormationAnsible2026
```

## Contenu attendu

```yaml
---
db_root_password: "R00t$ecure2026!"
db_app_password:  "App$ecure2026!"
db_app_user:      "app_user"
db_name:          "app_db"
```

## Configurer le mot de passe automatique

```bash
echo "FormationAnsible2026" > ~/.vault_pass
chmod 600 ~/.vault_pass
# Puis décommenter dans ansible.cfg :
# vault_password_file = ~/.vault_pass
```

> ⚠️ Ne jamais commiter `~/.vault_pass` dans Git.
> Le fichier `vars/secrets.yml` chiffré PEUT aller dans Git.
