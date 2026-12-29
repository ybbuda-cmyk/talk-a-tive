<<<<<<< HEAD
#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
NAMESPACE="talk-a-tive-pair1"
SECRET_NAME="talk-a-tive-secrets"

cd "$ROOT_DIR"

for command in docker minikube kubectl openssl; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$command" >&2
    exit 1
  fi
done

minikube status

docker build -t talk-a-tive-backend:v1 -f backend/dockerfile backend
docker build -t talk-a-tive-frontend:v1 -f frontend/dockerfile .
docker pull mongo:7

minikube image load talk-a-tive-backend:v1
minikube image load talk-a-tive-frontend:v1
minikube image load mongo:7

kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

secret="$(kubectl get secret "$SECRET_NAME" -n "$NAMESPACE" --ignore-not-found -o name)"
if [[ -z "$secret" ]]; then
  jwt_secret="$(openssl rand -hex 32)"
  kubectl create secret generic "$SECRET_NAME" \
    --namespace "$NAMESPACE" \
    --from-literal="JWT_SECRET=$jwt_secret"
  unset jwt_secret
else
  secret_value="$(kubectl get secret "$SECRET_NAME" -n "$NAMESPACE" -o jsonpath='{.data.JWT_SECRET}')"
  if [[ -z "$secret_value" ]]; then
    printf 'Secret %s exists but does not contain JWT_SECRET\n' "$SECRET_NAME" >&2
    exit 1
  fi
fi

kubectl apply -f k8s/app.yaml
kubectl rollout status deployment/mongodb -n "$NAMESPACE" --timeout=300s
kubectl rollout status deployment/backend -n "$NAMESPACE" --timeout=300s
kubectl rollout status deployment/frontend -n "$NAMESPACE" --timeout=300s

kubectl get deployments,pods,services,pvc -n "$NAMESPACE"
printf '\nOpen another terminal and run:\n'
printf 'kubectl port-forward -n %s service/frontend 8080:8080\n' "$NAMESPACE"
printf 'Then browse to http://localhost:8080\n'
=======
#!/usr/bin/env bash
set -Eeuo pipefail

ROOT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
NAMESPACE="talk-a-tive-pair1"
SECRET_NAME="talk-a-tive-secrets"

cd "$ROOT_DIR"

for command in docker minikube kubectl openssl; do
  if ! command -v "$command" >/dev/null 2>&1; then
    printf 'Required command not found: %s\n' "$command" >&2
    exit 1
  fi
done

minikube status

docker build -t talk-a-tive-backend:v1 -f backend/dockerfile backend
docker build -t talk-a-tive-frontend:v1 -f frontend/dockerfile .
docker pull mongo:7

minikube image load talk-a-tive-backend:v1
minikube image load talk-a-tive-frontend:v1
minikube image load mongo:7

kubectl create namespace "$NAMESPACE" --dry-run=client -o yaml | kubectl apply -f -

secret="$(kubectl get secret "$SECRET_NAME" -n "$NAMESPACE" --ignore-not-found -o name)"
if [[ -z "$secret" ]]; then
  jwt_secret="$(openssl rand -hex 32)"
  kubectl create secret generic "$SECRET_NAME" \
    --namespace "$NAMESPACE" \
    --from-literal="JWT_SECRET=$jwt_secret"
  unset jwt_secret
else
  secret_value="$(kubectl get secret "$SECRET_NAME" -n "$NAMESPACE" -o jsonpath='{.data.JWT_SECRET}')"
  if [[ -z "$secret_value" ]]; then
    printf 'Secret %s exists but does not contain JWT_SECRET\n' "$SECRET_NAME" >&2
    exit 1
  fi
fi

kubectl apply -f k8s/
kubectl rollout status deployment/mongodb -n "$NAMESPACE" --timeout=300s
kubectl rollout status deployment/backend -n "$NAMESPACE" --timeout=300s
kubectl rollout status deployment/frontend -n "$NAMESPACE" --timeout=300s

kubectl get deployments,pods,services,pvc -n "$NAMESPACE"
printf '\nOpen another terminal and run:\n'
printf 'kubectl port-forward -n %s service/frontend 8080:3000\n' "$NAMESPACE"
printf 'Then browse to http://localhost:8080\n'
>>>>>>> master
