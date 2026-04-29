# TP 5 — Ansible Vault

**Durée :** 30 min | **Machines :** contrôleur (pas d'accès nœuds nécessaire)

## Règle absolue

> Ne jamais commiter un secret en clair dans Git.
> Un credential exposé sur GitHub est compromis en moins de 30 secondes.

## Étapes dans l'ordre

```bash
cd ~/exercices/tp5

# 1. Créer le fichier de secrets chiffré
ansible-vault create vars/secrets.yml
# Mot de passe Vault : FormationAnsible2026
# Dans vim, saisir :
#   ---
#   admin_password: "Adm1n$ecure2026"
#   db_password:    "Db$ecure2026!"
#   api_key:        "sk-test-formation-2026"
# Puis : Échap + :wq

# 2. Vérifier le chiffrement
cat vars/secrets.yml
# → Doit commencer par $ANSIBLE_VAULT;1.1;AES256

# 3. Afficher en clair (sans déchiffrer sur disque)
ansible-vault view vars/secrets.yml

# 4. Créer le fichier mot de passe
echo "FormationAnsible2026" > ~/.vault_pass
chmod 600 ~/.vault_pass

# 5. Décommenter dans ansible.cfg :
#    vault_password_file = ~/.vault_pass

# 6. Compléter site_tp5.yml puis exécuter
ansible-playbook site_tp5.yml

# 7. Chiffrer une variable inline
ansible-vault encrypt_string "MonSecret42!" --name "mon_token"
```

## Commandes Vault à connaître

| Commande | Action |
|---|---|
| `ansible-vault create fichier.yml` | Créer un fichier chiffré |
| `ansible-vault view fichier.yml` | Voir en clair sans modifier |
| `ansible-vault edit fichier.yml` | Modifier |
| `ansible-vault rekey fichier.yml` | Changer le mot de passe |
| `ansible-vault encrypt_string "val" --name "var"` | Variable inline |
