# Makefile — Raccourcis utiles pour la formation Ansible 2026
# Usage : make <cible>

.PHONY: ping check-config lint-tp3 lint-final clean-cache help

help:
	@echo "Cibles disponibles :"
	@echo "  make ping          — Tester la connectivité vers tous les nœuds"
	@echo "  make check-config  — Afficher la configuration Ansible active"
	@echo "  make facts         — Collecter les facts des nœuds"
	@echo "  make lint-tp3      — Vérifier la qualité de code du TP3"
	@echo "  make lint-final    — Vérifier la qualité de code du TP Final"
	@echo "  make clean-cache   — Vider le cache des facts Ansible"

ping:
	ansible all -m ping

check-config:
	ansible-config dump --only-changed

facts:
	ansible all -m setup -a "filter=ansible_distribution,ansible_os_family,ansible_default_ipv4"

lint-tp3:
	cd tp3 && ansible-lint webserver.yml

lint-final:
	cd tp_final && ansible-lint site.yml

clean-cache:
	rm -rf /tmp/ansible-facts-cache/
	@echo "Cache vidé."
