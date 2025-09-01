#!/bin/bash

echo "✅ Applying all manifests..."
kubectl apply -f namespace.yaml
kubectl apply -f frontend.yaml
kubectl apply -f mongodb.yaml
kubectl apply -f mongo-express.yaml
kubectl apply -f NetworkPolicy.yaml
kubectl apply -f configmap.yaml
kubectl apply -f pv.yaml
kubectl apply -f mongodeploy.yaml

echo "⚡ Adding taint to one Minikube node..."
NODE=$(kubectl get nodes --no-headers | awk 'NR==2{print $1}')
kubectl taint nodes $NODE db=NoSchedule:NoSchedule --overwrite

echo "All resources created successfully!"

minikube service mongo-express-service -n mongo-express
minikube service -n fe frontend-service