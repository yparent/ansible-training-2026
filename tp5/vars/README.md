# Ce répertoire accueillera votre fichier secrets.yml chiffré.
# Il est intentionnellement vide dans le dépôt.
#
# À créer :
#   ansible-vault create vars/secrets.yml
#
# Contenu attendu dans secrets.yml :
#   ---
#   admin_password: "Adm1n$ecure2026"
#   db_password:    "Db$ecure2026!"
#   api_key:        "sk-test-formation-2026"
#
# NE JAMAIS commiter ~/.vault_pass dans Git.
# Le fichier vars/secrets.yml chiffré PEUT être commité.
