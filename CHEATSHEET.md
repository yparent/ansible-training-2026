# ⚡ Cheatsheet Ansible 2026

## Commandes ad hoc essentielles

```bash
# Connectivité
ansible all -m ping
ansible all -m ping -vvv                          # Debug SSH

# Facts
ansible all -m setup
ansible all -m setup -a "filter=ansible_os_family"
ansible all -m setup -a "filter=ansible_distribution*"
ansible all -m setup -a "filter=ansible_memory_mb"

# Commandes
ansible all -m command -a "uptime" -o
ansible all -m shell -a "ps aux | grep nginx"
ansible nodes_ubuntu -m apt -a "name=nginx state=present update_cache=yes" -b
ansible nodes_rocky  -m dnf -a "name=httpd state=present" -b

# Fichiers
ansible all -m copy -a "content='test' dest=/tmp/test.txt"
ansible all -m file -a "path=/opt/app state=directory mode=0755" -b

# Services
ansible all -m service -a "name=nginx state=started enabled=yes" -b

# Inventaire
ansible all --list-hosts
ansible-inventory --list | jq .
ansible-inventory --graph
```

## Playbooks

```bash
ansible-playbook playbook.yml
ansible-playbook playbook.yml --syntax-check
ansible-playbook playbook.yml --check --diff
ansible-playbook playbook.yml --tags "configuration"
ansible-playbook playbook.yml --skip-tags "installation"
ansible-playbook playbook.yml --limit nodes_ubuntu
ansible-playbook playbook.yml -e "port=8080"
ansible-playbook playbook.yml --list-tasks
ansible-playbook playbook.yml -v / -vv / -vvv
```

## Vault

```bash
ansible-vault create vars/secrets.yml
ansible-vault view   vars/secrets.yml
ansible-vault edit   vars/secrets.yml
ansible-vault rekey  vars/secrets.yml
ansible-vault encrypt_string "valeur" --name "ma_var"

# Exécution avec Vault
ansible-playbook site.yml --ask-vault-pass
ansible-playbook site.yml --vault-password-file ~/.vault_pass
```

## Galaxy

```bash
ansible-galaxy role install geerlingguy.nginx
ansible-galaxy collection install community.mysql
ansible-galaxy install -r requirements.yml
ansible-galaxy role list
ansible-galaxy collection list
ansible-galaxy role init roles/monrole
```

## ansible-lint

```bash
ansible-lint playbook.yml
ansible-lint                    # Tout le projet
ansible-lint --list-rules       # Voir toutes les règles
```

## Facts utiles

| Fact | Valeur type Ubuntu | Valeur type Rocky |
|---|---|---|
| `ansible_os_family` | `Debian` | `RedHat` |
| `ansible_distribution` | `Ubuntu` | `Rocky` |
| `ansible_distribution_version` | `24.04` | `9.4` |
| `ansible_pkg_mgr` | `apt` | `dnf` |
| `ansible_default_ipv4.address` | `192.168.100.11` | `192.168.100.21` |
| `ansible_processor_vcpus` | `2` | `1` |
| `ansible_memtotal_mb` | `7168` | `3861` |

## Filtres Jinja2 courants

```jinja2
{{ var | default("valeur") }}
{{ var | default(omit) }}
{{ var | upper }}  {{ var | lower }}
{{ var | trim }}
{{ liste | length }}
{{ liste | join(", ") }}
{{ liste | sort | unique }}
{{ dict | dict2items }}
{{ var | password_hash('sha512') }}
{{ var | b64encode }}
{{ var | int }}  {{ var | string }}
```

## Priorité des variables (du plus bas au plus haut)

```
defaults/       ← Rôle — plus basse priorité
group_vars/all
group_vars/<groupe>
host_vars/<host>
Facts (setup)
vars: du play
vars_files:
vars/ du rôle
set_fact
-e / extra_vars ← Plus haute priorité
```
