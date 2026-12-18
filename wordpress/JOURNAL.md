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

## Erreur 6 : mauvais nom de ressource
Message : `There is no managed resource "wordpress" "web" definition in the root module.`
Cause : dans `outputs.tf`, j'ai écrit `wordpress.web`. Il faut le type, puis le nom.
Correction : `opennebula_virtual_machine.wordpress`.

## Erreur 7 : git refuse le dépôt
Message : `fatal : propriétaire douteux détecté dans le dépôt à '/opt/depot'`
Cause : j'étais connectée en `debian`, alors que le dépôt appartient à root.
Correction : passer en root avec `sudo -i`.

## Erreur 8 : disque plein
Message : `No space left on device`
Cause : J'ai voulu installer VS Code remote SSH pour éditer plus facilement les fichiers que par nano.  VS Code s'installe dans `/home`, qui ne fait que 81 Mo.
Correction : déplacer son dossier dans `/opt` et faire un lien.

## Erreur 9 : nom de variable réservé
Message : `[WARNING]: Found variable using reserved name 'port'.`
Cause : j'ai appelé une variable `port` dans le playbook, mais Ansible utilise déjà ce nom.
Correction : la renommer `port_public`.

## Question : un seul modèle ou cinq ?
Un seul modèle qui lance `deployer.sh` est plus simple : un clic, et pas d'erreur d'ordre.
Mais `deployer.sh` applique avec `-auto-approve` : personne ne valide la création.
Avec cinq modèles, on lit le plan avant de valider, et on peut relancer une seule étape.
On voit aussi tout de suite quelle étape a échoué, et chaque modèle n'a que les secrets utiles.
En échange, il faut lancer cinq tâches dans le bon ordre. Je garde les cinq modèles pour déployer, et `wp-relance-tout` pour remettre en état un site déjà validé.
