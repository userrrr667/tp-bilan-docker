# TP Bilan SISR : Docker, WordPress et Zabbix

Martin Cuvellier, BTS SIO SISR 2e année.

Installe Docker et Docker Compose sur une VM Debian, puis lance WordPress et Zabbix dans des conteneurs.

## Fichiers

- `install_docker.sh` : installe Docker et Docker Compose (dernière version).
- `docker-compose.yml` : lance WordPress, Zabbix et leurs bases de données.

## Installation (en root)

```bash
apt update && apt install -y git
git clone https://github.com/userrrr667/tp-bilan-docker.git
cd tp-bilan-docker
./install_docker.sh
docker compose up -d
docker compose ps
```

Les 5 conteneurs doivent être `Up`.

## Accès

Remplacer `IP_VM` par l'IP de la VM (`ip a`).

- WordPress : `http://192.168.20.122:8080` (le compte admin se crée au premier accès)
- Zabbix : `http://192.168.20.122:8081` (identifiant `Admin`, mot de passe `zabbix`)

Mapping des ports : `8080:80` pour WordPress, `8081:8080` pour Zabbix (port de la VM : port du conteneur). Les bases de données ne sont pas accessibles depuis l'extérieur.

Au premier lancement, Zabbix met 1 à 2 minutes à créer sa base avant d'être disponible.

## Commandes utiles

- `docker compose ps` : état des conteneurs
- `docker compose logs zabbix-server` : logs d'un service
- `docker compose stop` / `docker compose start` : arrêter / redémarrer
- `docker compose down` : supprimer les conteneurs (les données sont perdues)
