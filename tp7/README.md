# TP 7 — Inventaire Dynamique OpenStack / OVH

**Durée :** 20 min | **Machines :** contrôleur → API OVH

## Objectif

Remplacer `hosts.ini` par un inventaire qui interroge directement l'API OVH.
Vos VMs apparaissent automatiquement, sans fichier à maintenir.

## Prérequis

```bash
# Authentification OVH
source ~/openrc-ansible-training.sh

# Vérifier l'accès à l'API
openstack server list
# → Vous devez voir vos 3 VMs

# Collection requise
ansible-galaxy collection install openstack.cloud
```

## Fichier à compléter

```
tp7/inventory/openstack.yml   ← Compléter le prefix manquant
```

## Commandes

```bash
cd ~/exercices/tp7

# Tester l'inventaire dynamique
ansible-inventory -i inventory/openstack.yml --list | jq . | head -60
ansible-inventory -i inventory/openstack.yml --graph

# Ping via l'inventaire dynamique (sans hosts.ini)
ansible all -i inventory/openstack.yml -m ping

# Explorer les variables d'un host
ansible-inventory -i inventory/openstack.yml --host ctrl-01 | jq .

# Combiner statique + dynamique
ansible all -i inventory/hosts.ini -i inventory/openstack.yml -m ping
```

## Groupes créés automatiquement

Une fois complété, l'inventaire crée ces groupes :
- `role_controller` — vos contrôleurs
- `role_node` — vos nœuds gérés
- `os_ubuntu` — nœuds Ubuntu
- `os_rocky` — nœuds Rocky Linux
