# WordPress automatique

OpenTofu cree la machine, Ansible installe WordPress.

En root, sur la plateforme :

- Tout creer : `./deployer.sh`
- Controler le site : `./controle.sh`
- Tout supprimer : `tofu destroy`

Le titre et les mots de passe sont en haut de `wordpress.yml`.
Le nombre de machines est dans `variables.tf`.
