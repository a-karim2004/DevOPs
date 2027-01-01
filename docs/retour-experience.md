# Retour d'expérience

J'ai d'abord installé kubectl et Minikube, mais Minikube a refusé de démarrer (DRV_UNSUPPORTED_OS) car mon Mac est un Intel. Un test avec kubectl m'a montré qu'un cluster Kubernetes de Docker Desktop fonctionnait déjà : je l'ai utilisé. Le NodePort n'était pas joignable depuis localhost, car le nœud tourne dans un conteneur ; j'ai utilisé kubectl port-forward.

Ma première mise à jour n'a rien changé : le rollout status affichait « successfully rolled out » alors que l'image était toujours 1.0.0. J'ai appris à vérifier l'image réelle avec kubectl get deployment -o jsonpath, puis à utiliser kubectl set image. Le rollback a aussi demandé de cibler la bonne révision avec --to-revision, car j'avais fait deux modifications séparées.

Avec Terraform, le téléchargement a été coupé ; je l'ai repris avec curl -C -. J'ai ensuite créé un namespace monitoring avec init, plan, apply puis destroy.

Le défi de dépannage m'a montré la bonne méthode : get pods, puis describe pour lire les Events, puis logs. Je retiens que le déclaratif rend les changements traçables et reproductibles, et qu'il faut toujours vérifier l'état réel du cluster.
