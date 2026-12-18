# Journal

## Erreur 1 : l'état n'était pas ignoré par git
 git check-ignore -v terraform.tfstate` ne renvoyait rien, donc le fichier n'était pas ignoré.
Dans `.gitignore`, j'ai écrit `*/terraform.tfstate` qui ne visait que les sous-dossiers, pas le dossier `wordpress` lui-même.
Écrire `terraform.tfstate` et `terraform.tfstate.backup` sans `*/`.
La commande renvoie maintenant la ligne du `.gitignore` qui s'applique.
