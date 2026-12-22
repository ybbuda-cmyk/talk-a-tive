# Stage B: Deploy to Minikube

From the project root in Ubuntu, with Docker, Minikube, and kubectl installed and Minikube running, run:

```bash
bash k8s/deploy.sh
```

The script builds and loads the project images, creates the project namespace and a local `JWT_SECRET` if needed, applies the Kubernetes manifests, and waits for the Deployments to become ready. It does not delete PVCs.

Then run the printed `kubectl port-forward` command in a second terminal and open `http://localhost:8080`.

The MongoDB image is pinned to `mongo:7`, matching the existing project deployment and data format. MongoDB 5 and later require an AVX-capable CPU. Ensure AVX is available to the Minikube node before deployment.
