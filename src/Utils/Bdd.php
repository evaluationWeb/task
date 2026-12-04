<?php

namespace App\Utils;

final readonly class Bdd {

    public function connectBDD() {

        return new \PDO('mysql:host=' . $_ENV["BDD_SERVER"] . ';dbname=' . $_ENV["BDD_NAME"] .'',
            $_ENV["BDD_LOGIN"],
            $_ENV["BDD_PASSWORD"], 
            [\PDO::ATTR_ERRMODE => \PDO::ERRMODE_EXCEPTION]
        );
    }
}
