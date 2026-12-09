# TP – Bilan intermédiaire SISR (Docker, WordPress, Zabbix)

<aside>

**Objectif du TP :** installer une VM Debian minimaliste sur Proxmox, y installer Docker et Docker Compose avec un script bash, déployer WordPress et Zabbix dans des conteneurs avec du mapping de ports, puis pousser le projet sur GitHub avec un README qui explique son utilisation.
Prérequis : Linux, Bash, Virtualisation, Docker, Git.

</aside>

## 1. Installer une VM minimaliste sur Proxmox (Distribution de votre choix)

Distribution choisie : **Debian 12**, sans interface graphique. Une VM minimaliste consomme moins de ressources et expose moins de services. Docker n'a besoin que d'un système de base.

### Création de la VM dans Proxmox

<img width="764" height="310" alt="image" src="https://github.com/user-attachments/assets/251ab796-9d71-44d9-89d8-347039c71db3" />


résultat de systemctl status ssh et de ip a

<img width="820" height="226" alt="image 2" src="https://github.com/user-attachments/assets/196676ad-3f35-4857-840d-32c35bc2b3d2" />
<img width="492" height="49" alt="image 5" src="https://github.com/user-attachments/assets/9ac5c7c9-d771-42ac-ad9b-26eafe66b09d" />

---

## 2. Proposer un script bash `install_docker.sh` permettant l'installation de docker et docker-compose sur votre VM

### Connexion en SSH à la VM

 connexion SSH depuis le terminal du poste et passage en root:
 
 <img width="650" height="36" alt="image" src="https://github.com/user-attachments/assets/4006b168-941c-4f4f-b902-133def4dc4ca" />

<img width="379" height="36" alt="image" src="https://github.com/user-attachments/assets/b5885a5e-a5a0-48aa-9547-09c4ece409ea" />

### Création du script

On crée un dossier de projet qui contiendra toute la production (script, docker-compose.yml, `README.md`). C'est ce dossier qui sera poussé sur GitHub.

<img width="492" height="49" alt="image 5" src="https://github.com/user-attachments/assets/2e2c636b-ee7f-4daa-9ed6-071bdcbb5221" />
- `mkdir` : crée le dossier du projet.
- `cd` : se place dedans.
- `nano install_docker.sh` : ouvre l'éditeur pour créer le script. Le contenu est collé avec Ctrl+Shift+V (le raccourci pour coller dans un terminal Linux), puis enregistré avec Ctrl+O et Ctrl+X.

Contenu du script :

<img width="515" height="34" alt="image 7" src="https://github.com/user-attachments/assets/cbf6853a-6d89-4681-bcc7-ac661799cf0c" />

### Exécution du script

<img width="515" height="34" alt="image 7" src="https://github.com/user-attachments/assets/6e1ae4b5-d72a-4a93-b0c4-b115e9a5f953" />
- `chmod +x` : donne le droit d'exécution au script.
- `./install_docker.sh` : lance le script.

Version Docker :

<img width="325" height="54" alt="image 8" src="https://github.com/user-attachments/assets/43fd48cd-a2be-4980-9bfa-1d78c6675e47" />


---

## 3. Installer sur votre VM Wordpress ainsi que Zabbix à l'aide de docker, vous exploiterez le mapping de ports (port de votre choix)

On décrit tous les conteneurs dans un seul fichier docker-compose.yml, ce qui permet de tout lancer avec une seule commande.

<img width="462" height="36" alt="image 9" src="https://github.com/user-attachments/assets/390b990b-d156-4397-9d32-ec359af139fe" />


### Contenu du fichier docker-compose.yml

<img width="817" height="766" alt="image 10" src="https://github.com/user-attachments/assets/b6f671b4-3ef5-474d-80ff-06a1eb3b69e1" />

<img width="676" height="188" alt="image 11" src="https://github.com/user-attachments/assets/0aea1672-fcaa-47de-813c-307ceda1dd29" />

- `docker compose up` : télécharge les images et crée les conteneurs décrits dans docker-compose.yml.
- `-d` : lance les conteneurs en arrière-plan (on garde la main sur le terminal).

<img width="1909" height="100" alt="image 12" src="https://github.com/user-attachments/assets/7916a4cd-11e5-470e-bee1-3f44330a3ac0" />

- Liste les conteneurs du projet, leur état (Up) et le mapping des ports (0.0.0.0:8080->80/tcp, 0.0.0.0:8081->8080/tcp).

### Test de WordPress

Dans le navigateur de mon poste : `http://192.168.20.122:8080`. L'assistant d'installation de WordPress s'affiche : on choisit la langue, le titre du site et le compte administrateur.

<img width="820" height="184" alt="image 13" src="https://github.com/user-attachments/assets/f87c603b-a6df-4542-aaa9-7b60cc1094fd" />

tableau de bord WordPress après connexion

<img width="975" height="327" alt="image" src="https://github.com/user-attachments/assets/1a5dce0a-0973-45dd-8c90-f4d3ece6a36f" />


### Test de Zabbix

Dans le navigateur : `http://192.168.20.122:8081`. Connexion avec le compte par défaut **Admin** / **zabbix**. Au premier démarrage, le serveur Zabbix crée sa base : il faut parfois attendre 1 à 2 minutes avant que la page fonctionne.

page de connexion Zabbix 

<img width="734" height="193" alt="image 15" src="https://github.com/user-attachments/assets/f7e0bddc-57b8-4037-98a1-b44bdaf2c0ce" />


Tableau de bord Zabbix après connexion

<img width="1185" height="226" alt="image 16" src="https://github.com/user-attachments/assets/df3dca0d-fb19-4e89-ba13-52fe13468d22" />

---

## 4. Créer un nouveau repository sur votre github dans lequel vous pousserez votre production

**Identique à mon TP Git** (clé SSH ajoutée sur GitHub, `git remote add origin` en SSH, `git push -u origin main`). Ce qui change : le nom du dépôt (tp-bilan-docker au lieu de siosisr), le dossier (/root/tp-bilan-docker) et les fichiers poussés (`install_docker.sh`, docker-compose.yml, `README.md`). Le dépôt doit être **public** pour que le professeur puisse faire un git clone.

### Installation et configuration de Git sur la VM

<img width="689" height="153" alt="image 17" src="https://github.com/user-attachments/assets/b52ebbf4-80ad-439d-b3c6-9c9e700b8516" />


- `apt install -y git` : installe Git (pas présent sur une Debian minimaliste).
- `git config --global user.name / user.email` : nom et mail qui apparaissent dans chaque commit (mettre le mail du compte GitHub).

### Clé SSH pour GitHub

<img width="629" height="122" alt="image 18" src="https://github.com/user-attachments/assets/f58d4e5e-d5df-4a14-b445-1a59652915c5" />


<img width="942" height="53" alt="image 19" src="https://github.com/user-attachments/assets/4e3871ae-bba3-4f25-9711-003c8d5b5104" />
- `ssh-keygen -t ed25519` : crée une paire de clés SSH (privée + publique). On valide les questions avec Entrée.
- `cat ~/.ssh/id_ed25519.pub` : affiche la clé publique, à copier dans GitHub : Settings → SSH and GPG keys → New SSH key.

<img width="868" height="123" alt="image 20" src="https://github.com/user-attachments/assets/a81d287d-d512-47c5-8449-49e468898acd" />


<img width="763" height="36" alt="image 21" src="https://github.com/user-attachments/assets/a177742d-9e2d-4fca-8cbc-a42bb096a6fa" />


- Teste la connexion SSH à GitHub. Répondre `yes` à la première connexion. Le message « Hi … You've successfully authenticated » confirme que la clé fonctionne.

### Création du dépôt sur GitHub

<img width="607" height="166" alt="image 22" src="https://github.com/user-attachments/assets/8d8c18a5-7619-4cef-95cd-943aaeab00a1" />


### Initialisation du dépôt local et push

<img width="650" height="103" alt="image 23" src="https://github.com/user-attachments/assets/b69cd609-f77c-4185-9a02-b54635ac2efe" />

- `git init` : transforme le dossier en dépôt Git.
- `git branch -M main` : nomme la branche principale main.
- `echo … > README.md` : crée le fichier `README.md`, qui sera complété à la partie 5.
- `git add .` : ajoute tous les fichiers du dossier au staging. Le droit d'exécution de `install_docker.sh` est aussi enregistré par Git.
- `git commit -m` : enregistre une version avec un message.
- `git remote add origin` : relie le dépôt local au dépôt GitHub, en SSH.
- `git push -u origin main` : envoie la branche main sur GitHub. `-u` retient origin/main pour les prochains push.

résultat du git push -u origin main

<img width="508" height="50" alt="image 24" src="https://github.com/user-attachments/assets/8eaba87c-a930-427c-91c2-943cd80eaa07" />


page du dépôt sur GitHub avec les 3 fichiers

<img width="847" height="175" alt="image 25" src="https://github.com/user-attachments/assets/88d68942-ebcb-4947-88d4-89078b5927ef" />


---

## 5. Compléter le `README.md` afin de détailler l'utilisation et exploitation de votre projet

```bash
nano README.md
```

On remplace le titre seul par un README complet, organisé en sections :

<img width="1440" height="700" alt="image 26" src="https://github.com/user-attachments/assets/e985754d-9b4c-40c7-bdce-86868d431d3c" />


Le README utilise le format Markdown (`#` pour les titres, blocs de code pour les commandes), qui est affiché en page formatée sur GitHub.

`README.md` affiché sur la page GitHub du dépôt

<img width="545" height="543" alt="image 27" src="https://github.com/user-attachments/assets/273637a3-1c63-44c5-972f-b852a45dc682" />


### Envoi du README sur GitHub

<img width="589" height="84" alt="image 28" src="https://github.com/user-attachments/assets/d738423b-a340-452a-9ae1-075101ef630b" />

- `git add README.md` : ajoute le README modifié au staging.
- `git commit` : enregistre la modification.
- `git push` : envoie sur GitHub (plus besoin de `-u origin main`, déjà retenu au premier push).

résultat du git push

<img width="564" height="169" alt="image 29" src="https://github.com/user-attachments/assets/b76317e0-ef5c-4ca0-8c9f-a55e187114e7" />


### Vérification : récupération du projet via git clone

Pour vérifier que le projet fonctionne comme le professeur va le tester, on suit le README sur une nouvelle VM Debian 12 vierge :

```bash
apt install -y git
git clone https://github.com/userrrr667/tp-bilan-docker.git
cd tp-bilan-docker
./install_docker.sh
docker compose up -d
docker compose ps
```

- `git clone https://…` : télécharge le dépôt public (en HTTPS, pas besoin de clé SSH pour récupérer un dépôt public).
- Les commandes suivantes installent Docker avec le script, puis lancent WordPress et Zabbix.

git clone réussi sur la VM de test

<img width="610" height="207" alt="image 30" src="https://github.com/user-attachments/assets/489a258c-8a1e-4c56-b072-7780321b9c75" />


 docker compose ps sur la VM de test avec les 5 conteneurs Up

<img width="1282" height="207" alt="image 31" src="https://github.com/user-attachments/assets/3f5c893b-cf29-4a0b-bde9-9fcb13534b1c" />


---

## Utilisation et exploitation du projet

### Installation en root sur une VM Debian 12 

```bash
apt update && apt install -y git
git clone https://github.com/userrrr667/tp-bilan-docker.git
cd tp-bilan-docker
./install_docker.sh
docker compose up -d
docker compose ps
```

- `git clone` : récupère le projet depuis GitHub.
- `./install_docker.sh` : installe Docker et Docker Compose (dernière version).
- `docker compose up -d` : télécharge les images et lance les 5 conteneurs en arrière-plan.
- `docker compose ps` : vérifie que les 5 conteneurs sont `Up`.

### Accès

Remplacer `IP_VM` par l'IP de la VM "ip a"

- WordPress : `http://IP de la VM:8080` (le compte admin se crée au premier accès)
- Zabbix : `http://IP de la VM:8081` (identifiant `Admin`, mot de passe `zabbix`)

Mapping des ports : `8080:80` pour WordPress, `8081:8080` pour Zabbix 

Au premier lancement, Zabbix met 1 à 2 minutes à créer sa base avant d'être disponible.

### Commandes utiles (dans le dossier du projet)

- `docker compose ps` : état des conteneurs
- `docker compose logs zabbix-server` : logs d'un service
- `docker compose stop` / `docker compose start` : arrêter / redémarrer les conteneurs
- `docker compose down` : supprimer les conteneurs (les données sont perdues)
- Après un redémarrage de la VM : `docker compose up -d` pour relancer
