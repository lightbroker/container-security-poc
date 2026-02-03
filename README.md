# container-security-poc

Setup:
```bash
docker login -u [username]
docker tag runner lightbroker/runner:beta
docker push lightbroker/runner:beta
minikube start
# kubectl run runner --image=lightbroker/runner:beta --port=8080 --labels app=runner
kubectl apply -f deployment.yaml 
kubectl get pods
```

Teardown:
```bash
kubectl delete -f deployment.yaml
minikube stop
```
