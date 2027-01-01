# Procédure

## Mise à jour (rolling update)
    kubectl set image deployment/php-app web=abdoulinfini/mon-app-php:1.1.0 -n atelier
    kubectl set env deployment/php-app APP_VERSION=1.1.0 -n atelier
    kubectl rollout status deployment/php-app -n atelier

## Rollback
    kubectl rollout history deployment/php-app -n atelier
    kubectl rollout undo deployment/php-app -n atelier --to-revision=1

## Terraform
    cd terraform
    terraform init && terraform plan && terraform apply
    terraform destroy

## Défi de dépannage
| # | Erreur | Commande révélatrice | Correction |
|---|--------|----------------------|------------|
| 1 | selector `shop-front` différent du label `shopfront` | kubectl apply (refus) | `app: shop-front` |
| 2 | tag `nginx:1.255` inexistant | describe pod (Events) | `nginx:1.25` |
| 3 | limite mémoire 4Mi trop basse | get pods, describe, logs --previous | `128Mi` |
| 4 | `targetPort: 8080` au lieu de 80 | describe svc, curl | `targetPort: 80` |
