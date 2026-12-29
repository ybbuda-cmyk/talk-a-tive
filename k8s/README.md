<<<<<<< HEAD
# Stage B: Deploy to Minikube

From the project root in Ubuntu, with Docker, Minikube, and kubectl installed and Minikube running, run:

```bash
bash k8s/deploy.sh
```

The script builds and loads the project images, creates the project namespace and a local `JWT_SECRET` if needed, applies the Kubernetes manifests, and waits for the Deployments to become ready. It does not delete PVCs.

Then run the printed `kubectl port-forward` command in a second terminal and open `http://localhost:8080`.

The MongoDB image is pinned to `mongo:7`, matching the existing project deployment and data format. MongoDB 5 and later require an AVX-capable CPU. Ensure AVX is available to the Minikube node before deployment.
=======
# פריסה ובדיקה ב-Kubernetes

קובצי ה-YAML בתיקייה זו מחולקים לפי סוג משאב:

- `00-namespace.yaml` — מרחב השמות של האפליקציה.
- `10-configmap.yaml` — הגדרות לא רגישות של ה-backend.
- `20-pvc.yaml` — אחסון קבוע ל-MongoDB ולקובצי העלאה.
- `30-deployments.yaml` — Deployments של MongoDB, ה-backend וה-frontend.
- `40-services.yaml` — Services לתקשורת בין הרכיבים ולגישה ל-frontend.

## פריסה מומלצת ב-Minikube

מתיקיית הפרויקט, הפעילו:

```bash
bash k8s/deploy.sh
```

הסקריפט בונה וטוען את תמונות האפליקציה, יוצר Secret מקומי עבור `JWT_SECRET`,
מפעיל את כל המניפסטים וממתין שה-Deployments יהיו מוכנים. הוא אינו מוחק PVCs.

## החלה ידנית של המניפסטים

תחילה יש ליצור את ה-Namespace ואת ה-Secret; אין לשמור ערך JWT אמיתי בקובץ YAML:

```bash
kubectl apply -f k8s/00-namespace.yaml
kubectl create secret generic talk-a-tive-secrets \
  --namespace talk-a-tive-pair1 \
  --from-literal=JWT_SECRET="$(openssl rand -hex 32)"
```

לאחר בניית תמונות היישום וטעינתן לצומת Kubernetes, החילו את שאר הקבצים:

```bash
kubectl apply -f k8s/
```

אפשר להריץ את `kubectl apply` שוב לאחר עדכון מניפסטים.

## אימות

```bash
kubectl get deployments,pods,services -n talk-a-tive-pair1
```

יש לוודא שכל Deployment מציג `READY` של `1/1`, ושה-Pods במצב `Running`
ומציגים `READY` של `1/1`.

כדי לפתוח את האפליקציה המקומית:

```bash
kubectl port-forward -n talk-a-tive-pair1 service/frontend 8080:3000
```

לאחר מכן פתחו את <http://localhost:8080>.

## איתור תקלות

החליפו את `<pod-name>` בשם ה-Pod שמופיע בפקודת `kubectl get pods`:

```bash
kubectl describe pod <pod-name> -n talk-a-tive-pair1
kubectl logs <pod-name> -n talk-a-tive-pair1
```

אם ה-Pod כולל כמה Containers, אפשר להוסיף `-c <container-name>` לפקודת `logs`.
>>>>>>> master
