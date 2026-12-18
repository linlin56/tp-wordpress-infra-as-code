# Journal

## Erreur 1 : l'état n'était pas ignoré par git
Message : aucun, `git check-ignore -v terraform.tfstate` ne renvoyait rien.
Cause : dans `.gitignore`, j'ai écrit `*/terraform.tfstate`, qui ne visait que les sous-dossiers.
Correction : écrire `terraform.tfstate` et `terraform.tfstate.backup` sans `*/`.

## Erreur 2 : pas de fichier de configuration
Message : `Error: No configuration files`
Cause : j'ai lancé `tofu plan` dans `/opt/depot`, où il n'y a pas de fichier `.tf`.
Correction : aller dans `/opt/depot/wordpress` et créer `main.tf`.

## Erreur 3 : variable non déclarée
Message : `Error: Reference to undeclared input variable`
Cause : `main.tf` est copié de `infra` et utilise `var.nombre`, qui n'existe pas ici.
Correction : créer `variables.tf` avec la variable `nbWp`.

## Erreur 4 : count renommé
Message : `Error: Reference to undeclared resource`
Cause : j'ai remplacé `count` par `nbWp`, mais `count` est un mot réservé d'OpenTofu.
Correction : `count = var.nbWp` et `count.index + 1`.

## Erreur 5 : clé SSH inconnue
Message : `Host key verification failed.`
Cause : `wp-01` est neuve, la plateforme ne connaît pas encore sa clé SSH.
Correction : ajouter `StrictHostKeyChecking=accept-new` dans `inventaire.sh`.
