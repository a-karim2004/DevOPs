# Atelier Kubernetes et IaC (semaine 4)

Application PHP/Apache de la semaine 3 déployée sur le cluster Kubernetes de Docker Desktop.

## Contenu
- `namespace.yaml`, `config.yaml` : namespace `atelier` et ConfigMap
- `deployment.yaml`, `service.yaml` : application (2 réplicas) et Service NodePort
- `terraform/main.tf`, `terraform/plan.txt` : namespace `monitoring` créé par Terraform
- `manifest-piege.yaml`, `manifest-corrige.yaml` : défi de dépannage
- `docs/` : procédure et retour d'expérience
- `preuves/` : captures

## Secret
Le Secret `app-secret` est créé en ligne de commande avec une valeur fictive. Aucun secret n'est dans les fichiers :
`kubectl create secret generic app-secret -n atelier --from-literal=DB_PASSWORD=<valeur-fictive>`

## Déploiement
    kubectl apply -f namespace.yaml -f config.yaml
    kubectl create secret generic app-secret -n atelier --from-literal=DB_PASSWORD=<valeur-fictive>
    kubectl apply -f deployment.yaml -f service.yaml
    kubectl rollout status deployment/php-app -n atelier
    kubectl port-forward -n atelier svc/php-app 8081:80

Puis ouvrir http://localhost:8081

## Nettoyage
    kubectl delete namespace atelier
    cd terraform && terraform destroy
