# WordPress automatique

OpenTofu cree la machine, Ansible installe WordPress.

En root, sur la plateforme :

- Tout creer : `./deployer.sh`
- Controler le site : `./controle.sh`
- Tout supprimer : `tofu destroy`

Le titre est en haut de `wordpress.yml`.
Les mots de passe ne sont pas dans le depot : ils sont dans Semaphore, et dans `/root/.wordpress-secrets` pour le terminal.

Dans Semaphore, dans l'ordre : `wp-infra`, `wp-inventaire`, `wp-configurer`, `wp-controle`. Pour supprimer : `wp-detruire`.
Le nombre de machines est dans `variables.tf`.
