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

At this point, you can't connect to the application in a web browser without a `Service` resource (`service.yaml`):

```bash
$ kubectl apply -f k8s/
deployment.apps/runner unchanged
service/runner created
```

Connect the runner pod to port on the local machine:
```bash
$ kubectl port-forward service/runner 9999:8080
Forwarding from 127.0.0.1:9999 -> 8080
Forwarding from [::1]:9999 -> 8080
```

Teardown:
```bash
kubectl delete -f deployment.yaml
minikube stop
```
