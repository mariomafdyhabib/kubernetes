#!/bin/bash

echo "✅ deleteing all manifests..."
kubectl delete -f namespace.yaml
kubectl delete -f frontend.yaml
kubectl delete -f mongodb.yaml
kubectl delete -f mongo-express.yaml
kubectl delete -f NetworkPolicy.yaml
kubectl delete -f configmap.yaml
kubectl delete -f pv.yaml
kubectl delete -f mongodeploy.yaml

minikube stop