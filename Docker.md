## Récupération du projet avec docker

### 1 Cloner le projet 
```sh
git clone --branch feat/docker --single-branch https://github.com/evaluationWeb/task.git
cd task
```

### 2 Créer un fichier `.env` avec vos valeurs:
```dotenv
MYSQL_ROOT_PASSWORD=
MYSQL_DATABASE=
MYSQL_USER=
MYSQL_PASSWORD=
# optionnelle
DOMAIN="http://localhost:8080"
SMTP_SERVER="url du serveur SMTP"
SMTP_PORT="numéro de port du serveur SMTP par ex :485 ou 587"
SMTP_SECURITY="Sécurité SMTP du serveur par ex :  tls ou ssl"
SMTP_LOGIN="login du compte email"
SMTP_PASSWORD="password du compte email"
```

### 3 