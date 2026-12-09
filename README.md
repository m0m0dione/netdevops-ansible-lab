# NetDevOps Lab — Automatisation Réseau avec Ansible, Jinja2 & FRRouting

Projet d'Infrastructure as Code (IaC) automatisant le déploiement d'une topologie de routage dynamique **OSPF (Area 0)** multi-routeurs sous **Docker**, la génération dynamique de configurations via **Jinja2** et la sauvegarde versionnée des configurations actives.

## Architecture du Lab
* **Contrôleur :** Ubuntu Server + Ansible + Python (`venv`)
* **Équipements virtuels :** 3 routeurs **FRRouting (FRR)** conteneurisés (`R1`, `R2`, `R3`)
* **Topologie OSPF Area 0 :**
  * `R1` (`1.1.1.1/32`) <---> `10.12.0.0/24` <---> `R2` (`2.2.2.2/32`) <---> `10.23.0.0/24` <---> `R3` (`3.3.3.3/32`)

## Structure du dépôt
* `docker-compose.yml` & `Dockerfile` : Provisionnement des conteneurs FRRouting avec accès SSH.
* `inventory/hosts.yml` : Inventaire des équipements et adresses de management.
* `group_vars/` & `host_vars/` : Modèle de données YAML (Router-ID, Loopbacks, réseaux OSPF).
* `templates/frr.conf.j2` : Template Jinja2 générant la configuration cible FRR.
* `playbooks/deploy_ospf.yml` : Playbook idempotent de déploiement, rechargement à chaud (`frr-reload.py`) et sauvegarde.
* `backups/` : Archives datées des `running-config`.

## Exécution rapide
```bash
docker compose up -d --build
ansible-playbook playbooks/deploy_ospf.yml

