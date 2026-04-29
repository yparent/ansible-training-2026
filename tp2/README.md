# TP 2 — Commandes Ad Hoc

**Durée :** 45 min | **Machines :** contrôleur → node-ubuntu + node-rocky

## Syntaxe générale

```bash
ansible <PATTERN> -m <MODULE> -a "<ARGUMENTS>" [OPTIONS]
```

| Option | Signification | Exemple |
|---|---|---|
| `-m MODULE` | Module à utiliser | `-m ping` `-m apt` `-m copy` |
| `-a "ARGS"` | Arguments du module | `-a "name=nginx state=present"` |
| `-b` | Sudo (become root) | `-b` |
| `-o` | Une ligne par host | `-o` |
| `--check` | Simuler sans modifier | `--check --diff` |

---

## Exercice 1 — Uptime système

Affichez l'uptime de TOUS les nœuds, une ligne par nœud.

```bash
# À compléter :
ansible all -m command -a "________" -o
```

---

## Exercice 2 — Identifier les OS

```bash
# À compléter :
ansible all -m setup -a "filter=ansible_________"
```

Résultats attendus :
- `node-ubuntu` → `ansible_os_family: "Debian"`
- `node-rocky`  → `ansible_os_family: "RedHat"`

---

## Exercice 3 — Installation ciblée selon l'OS

Installez `htop` avec le module SPÉCIFIQUE à chaque OS.

```bash
# Ubuntu — à compléter :
ansible nodes_ubuntu -m _____ -a "name=htop state=present __________" -b

# Rocky Linux — à compléter :
ansible nodes_rocky  -m _____ -a "name=htop state=present" -b
```

---

## Exercice 4 — Créer un fichier avec contenu inline

```bash
# Créer /tmp/formation-ansible.txt avec votre prénom
ansible all -m copy -a "content='Ansible 2026 — VotrePrenom' dest=/tmp/formation-ansible.txt"

# Vérifier
ansible all -m command -a "cat /tmp/formation-ansible.txt"
```

---

## Exercice 5 — Créer une arborescence

```bash
# À compléter — créer /opt/monapp/ + logs/ + config/
ansible all -m file -a "path=/opt/monapp state=_________ mode=0755 owner=ansible" -b
ansible all -m file -a "path=/opt/monapp/_____ state=directory mode=0755 owner=ansible" -b
ansible all -m file -a "path=/opt/monapp/_____ state=directory mode=0755 owner=ansible" -b
```

---

## Exercice 6 — Installer et démarrer un serveur web

```bash
# Installation
ansible nodes_ubuntu -m apt -a "name=_____ state=present update_cache=yes" -b
ansible nodes_rocky  -m dnf -a "name=_____ state=present" -b

# Démarrage + activation au boot
ansible nodes_ubuntu -m service -a "name=_____ state=_______ enabled=___" -b
ansible nodes_rocky  -m service -a "name=_____ state=_______ enabled=___" -b
```

---

## Exercice 7 — Vérifier les services

```bash
ansible nodes_ubuntu -m command -a "systemctl is-active _____"
ansible nodes_rocky  -m command -a "systemctl is-active _____"
```

---

## Exercice 8 — Informations RAM

```bash
ansible all -m setup -a "filter=ansible_____________"
```

---

## Exercice 9 — Créer un utilisateur

```bash
# Ubuntu → groupe "sudo" | Rocky → groupe "wheel"
ansible nodes_ubuntu -m user -a "name=webdev shell=/bin/bash groups=_____ append=yes" -b
ansible nodes_rocky  -m user -a "name=webdev shell=/bin/bash groups=_____ append=yes" -b
```

---

## Exercice 10 — Suppression idempotente

```bash
# Supprimer le fichier créé en exercice 4
ansible all -m file -a "path=/tmp/formation-ansible.txt state=_______"

# Rejouer : que se passe-t-il ?
ansible all -m file -a "path=/tmp/formation-ansible.txt state=absent"
```

---

## Bonus

```bash
# 5 processus les plus gourmands en CPU
# Indice : module shell + ps aux + sort + head
ansible all -m shell -a "___________________________"
```
