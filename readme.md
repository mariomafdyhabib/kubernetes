part 1

1- Command: kubectl run my-nginx --image=nginx
Output: pod/my-nginx created
explanation: creates a pod called my-nginx

2- Command: kubectl run my-nginx --image=nginx123
Output: pod/my-nginx created
explanation: it will create the pod but won't discover if the pod is working or not

3- Command: kubectl get pods && kubectl describe pod my-nginx
Output:
NAME       READY   STATUS             RESTARTS   AGE
my-nginx   0/1     ImagePullBackOff   0          54s
explanation: nginx123 doesn’t exist on Docker Hub

4- Command: kubectl get pod my-nginx -o wide && kubectl describe pod my-nginx | grep -E "Node:|Image:"
Output: 
NAME       READY   STATUS             RESTARTS   AGE     IP           NODE       NOMINATED NODE   READINESS GATES
my-nginx   0/1     ImagePullBackOff   0          5m36s   10.244.0.5   minikube   <none>           <none>
Node:             minikube/192.168.49.2
    Image:          nginx123
explanation: node= minikube && ip = 10.244.0.5 && image pod = nginx123

5- Command: kubectl delete pod my-nginx
Output: pod "my-nginx" deleted
explanation: Deleted my-nginx pod

6- Command: kubectl apply -f mypod.yaml
Output: pod/my-nginx created
explanation: It creates mypod.yaml inside the same directory

7- Command: kubectl apply -f rs.yaml && kubectl get rs
Output: replicaset.apps/nginx-rs created
NAME       DESIRED   CURRENT   READY   AGE
nginx-rs   3         3         3       13s
explanation: it creates 3 pods with nginx image

8- Command: kubectl scale rs nginx-rs --replicas=5
Output: replicaset.apps/nginx-rs scaled
explanation: it increses the number of pods to 5


9- Command: kubectl delete pod nginx-rs-tshkn
Output: pod "nginx-rs-tshkn" deleted
explanation: it deleted one of replica-set pods but it get replaced immediately 

10- Command: kubectl apply -f rs.yaml (after edit)
Output: replicaset.apps/nginx-rs configured
explanation: edited replcas to 2 then apply the file

11- The issue in labels:
one is frontend and the other is nginx

12- kind: deployment (all lowercase), which is invalid, Kubernetes is case-sensitive .
"Deployment" should be capitalized

13- the issue belongs to apiVersion
Deployment is not part of apiVersion: v1.
It belongs to the apps/v1 API group.

14- kubectl describe deployment [name of the deployment] | grep -i Image

15- Command: kubectl create deployment httpd-frontend --image=httpd:2.4-alpine --replicas=3
Output: deployment.apps/httpd-frontend created
explanation: Created a deployment within the specs inside the command

16- Command: kubectl set image deployment/httpd-frontend httpd=nginx777
Output: deployment.apps/httpd-frontend image updated
explanation: Since nginx777 does not exist, pods will go into ImagePullBackOff.

17- Command: kubectl rollout undo deployment/httpd-frontend
Output: deployment.apps/httpd-frontend rolled back
explanation: All the pods are working with the latest image

18- Created in simple-wep directory

19- Created in simple-wep directory

20- images are provided in simple-wep/photos directory

21- Created in simple-wep directory

22- Command: kubectl apply -f backend-deployment.yaml
kubectl expose deployment backend-deployment --port=8080 --target-port=8080 --name=backend-service
kubectl port-forward service/backend-service 8080:8080
minikube service backend-service
images are provided in simple-wep/photos directory

23- Command: kubectl expose deployment frontend-deployment --type=LoadBalancer --port=80 --target-port=80 --name=frontend-lb

EXTERNAL-IP will remain <pending> forever.
The service exists but cannot be accessed externally.
To access it, you’d use:
minikube service frontend-lb --url (Minikube)
Or change type: LoadBalancer → NodePort.

24- A DaemonSet ensures that a copy of a Pod runs on every node in the cluster.

Commonly used for:
Log collection (e.g., Fluentd, Filebeat)
Monitoring agents (e.g., Prometheus node exporter)
Security agents

file is provided in : simple-wep/nginx-daemonset.yaml

25- Master Node Components (Control Plane)

The Master node (Control Plane) is responsible for managing the cluster and making decisions.

🔹 Components:

API Server (kube-apiserver)
Entry point for all commands (via kubectl, REST API, or controllers).
Validates requests and updates the cluster state in etcd.
Acts as the "front door" of the Kubernetes cluster.

etcd
Distributed key-value store that stores the entire cluster state (pods, deployments, configs).
Provides consistency and fault tolerance.

Controller Manager (kube-controller-manager)
Runs controllers that watch the cluster state and reconcile it to the desired state.
Examples:
Node Controller → checks node health.
ReplicaSet Controller → ensures correct number of pods.
Job Controller → monitors Jobs, restarts failed ones.

Scheduler (kube-scheduler)
Assigns pods to nodes based on resource availability, constraints, and policies.
Ensures efficient workload distribution across nodes.

Cloud Controller Manager (optional in cloud setups)
Integrates Kubernetes with cloud providers (AWS, GCP, Azure).
Handles load balancers, volumes, and node lifecycle management.

26- Worker Node Components

Worker nodes actually run the application workloads (containers).

🔹 Components:

Kubelet
Agent that runs on each worker node.
Communicates with the API Server.
Ensures that pods and containers are running as expected.

Kube-proxy
Handles networking rules.
Ensures that services can communicate with pods.
Manages ClusterIP, NodePort, LoadBalancer rules using iptables or IPVS.

Container Runtime
Software that runs containers (e.g., Docker, containerd, CRI-O).
Pulls images, starts/stops containers.

Pods (Application Workloads)
The smallest deployable unit in Kubernetes.
Runs one or more containers with shared network/storage.

--------------

part2

files are provided in part2 directory

1. Namespace

Namespaces are used to organize and isolate Kubernetes resources within a cluster.
Think of them as virtual clusters inside the same physical cluster.
Use case: Separate environments (e.g., dev, staging, prod) in one cluster.

2. ConfigMap

A ConfigMap is used to store non-confidential configuration data in key-value pairs.
Pods can consume them as environment variables or mounted files.
Use case: Externalize app configs (instead of hardcoding inside images).

3. Secret

Secrets are like ConfigMaps, but for sensitive data (passwords, tokens, keys).
They are Base64 encoded (not encrypted by default).
Use case: Store database credentials securely.

4. Network Policy

A NetworkPolicy controls how Pods communicate with each other and with other endpoints.
By default, all traffic is allowed. Applying policies restricts it.
Use case: Allow only pods to talk to each other.

5. Taint and Toleration

Taints are applied to nodes to repel pods that don’t tolerate them.
Tolerations are added to pods to allow scheduling on tainted nodes.
Use case: Run special workloads (e.g., monitoring, logging) only on dedicated nodes.

6. Volume

Volumes let pods persist data beyond container restarts.
Unlike containers’ ephemeral storage, volumes survive restarts.
Use case: Share files between containers in the same pod or persist logs/data.

-------------------

part3

All files and photos are provided in part3 directory
