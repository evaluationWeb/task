## Installation et configuration du projet
[![E2E avec MySQL, PHP et Cypress](https://github.com/evaluationWeb/task/actions/workflows/cypress.yml/badge.svg?branch=feat%2Fdocker)](https://github.com/evaluationWeb/task/actions/workflows/cypress.yml)

Ce site est un projet d'exercice de cours d'une TODO List en PHP POO.
Le repository contient les corrections de celui-ci.

*Attention si vous voulez l'ancienne version cloner la branche legacy*

*Ou alors récupérer la **release v1** :*

https://github.com/evaluationWeb/task/archive/refs/tags/v1.zip

*Le code actuel est basé sur la dernière **release v5** :*

https://github.com/evaluationWeb/task/archive/refs/tags/v5.zip

**Prérequis** :
- PHP 8.2 +,
- Apache,
- BDD Mysql ou MariaDB,
- composer 2.7 +,
- Framework CSS pico css (*falcultatif*),

Lien de téléchargement de Pico CSS :
[pico css](https://picocss.com/)

### 1 Cloner le repository.
### 2 Créer à la racine un fichier **env.php**
avec une struture similaire :
```php
<?php
    const BDD_LOGIN = "mon login de BDD";
    const BDD_PASSWORD = "mon password de BDD";
    const BDD_SERVER = "mon url serveur de BDD";
    const BDD_NAME = "mon nom de BDD";
    const BASE_URL = "/dossier_du_projet"
```
Remplacer par vos propres valeurs (BDD et racine du projet)

### 3 Editer le fichier `.htaccess` et remplacer le chemin par votre dossier racine
dans **RewriteBase /dossier**
C'est le dossier racine de votre projet dans `htdocs` ou `www`

### 4 Saisir la commande suivante dans un terminal :
```sh
composer install
```
### 5 Mise en place de l'envoi d'email

Saisir la commande suivante pour télécharger `phpmailer` (si elle n'est pas déja installée)
```sh
composer require phpmailer/phpmailer
```

### 6 Editer la configuration du projet `env.php` comme ci-dessous :
```php
    const SMTP_SERVER = "url du serveur SMTP";
    const SMTP_PORT = "numéro de port du serveur SMTP par ex :485 ou 587";
    const SMTP_SECURITY = "Sécurité SMTP du serveur par ex :  tls ou ssl";
    const SMTP_LOGIN = "login du compte email";
    const SMTP_PASSWORD = "password du compte email";
```

**NB** : Faites des recherches pour la configuration adaptée à votre **service de messagerie Email**.

### 7 si votre configuration est valide vous pouvez tester l'envoi d'un email avec : 

**La route suivante** : 

http://localhost/dossier_de_votre_projet/test/email

Elle va envoyer un email à votre boite (config SMTP)
Vous pourez voir les logs de l'envoi du mail 
de la configuration de :

```php
$this->mail->SMTPDebug = SMTP::DEBUG_SERVER;
```
Dans la méthode `config()` du service
Si vous voulez désactiver les logs passer la valeur à :
`SMTP::DEBUG_OFF`
### 8 Update du système de routing avec les classes `Router` / `Route`

### 9 Créer une nouvelle route dans `index.php`

## Mise à jour majeure :

Mise en place d'un Système de gestion des autorisations `Grants` dans la déclaration des `routes`

**Exemple** :
```php
//le constructeur prend les paramètres suivants :
//1 le chemin de la route (après http://localhost/dossier_projet)
//2 la méthode HTTP (GET pour affichage, POST récupération des données d'un formulaire)
//3 Le nom du controller (sans Controller à la fin : Home pour HomeController dans l'exemple)
//4 le nom de la méthode du controller (sans les parenthéses home pour home() dans l'exemple)
//5 tableau des droits de la route (Exemple : ["ROLE_PUBLIC", "ROLE_USER"])
$router->addRoute(new Route('/', 'GET', 'Home', 'home', ["ROLE_PUBLIC","ROLE_ADMIN"]));
```
