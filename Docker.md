## Récupération du projet avec docker

### 1 Cloner le projet 
```sh
git clone --branch feat/docker --single-branch https://github.com/evaluationWeb/task.git
cd task
```

### 2 Créer à la racine du projet un fichier `.env` avec les valeurs `service db` :
```dotenv
MYSQL_ROOT_PASSWORD=root
MYSQL_DATABASE=app
MYSQL_USER=app
MYSQL_PASSWORD=app
```

### 3 Créer à la racine du projet un fichier `.env.dev` avec les valeurs `services app` :
```dotenv
# Configuration de la base de données et du serveur SMTP pour l'environnement de développement
BDD_NAME=app
BDD_LOGIN=app
BDD_PASSWORD=app
BDD_SERVER=db
# projet + email
BASE_URL="/"
DOMAIN="http://localhost:8080"
SMTP_SERVER="url du serveur SMTP"
SMTP_PORT="numéro de port du serveur SMTP par ex :485 ou 587"
SMTP_SECURITY="Sécurité SMTP du serveur par ex :  tls ou ssl"
SMTP_LOGIN="login du compte email"
SMTP_PASSWORD="password du compte email"
```

### 4 builder le projet :
```sh
docker compose up --build -d
```

### 5 accéder à la homepage
http://localhost:8080
