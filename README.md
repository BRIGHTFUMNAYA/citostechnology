# Website App (Node.js, port 3000)

## Run locally / on the server (no Docker)
    npm install
    npm start

## Docker
    docker build -t website-app:latest .
    docker run -d --name website-app -p 3000:3000 --restart unless-stopped website-app:latest
    # or
    docker compose up -d --build

## Kubernetes
    kubectl apply -f k8s/namespace.yaml
    kubectl apply -f k8s/configmap.yaml
    kubectl apply -f k8s/deployment.yaml
    kubectl apply -f k8s/service.yaml
    kubectl apply -f k8s/ingress.yaml
    kubectl -n website get pods

Edit `image:` in k8s/deployment.yaml and `host:` in k8s/ingress.yaml first.
The web app manifest is at public/manifest.webmanifest.
