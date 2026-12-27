# AccuKnox DevOps Trainee Assessment - Wisecow

## Problem 1: Containerisation and Deployment
- Wisecow application source code: wisecow.sh
- Dockerfile for containerising the application
- Kubernetes manifests in k8s folder: deployment.yaml, service.yaml, ingress.yaml
- Ingress provides TLS/HTTPS using cert-manager
- CI/CD: GitHub Actions builds and pushes image to GHCR on every push to main
- Image: ghcr.io/shankarshankar12/accuknox-wisecow-devops:latest

## Run with Docker
docker build -t wisecow .
docker run -p 4499:4499 wisecow

## Deploy on Kubernetes
kubectl apply -f k8s/

## Problem 2: Scripts
- scripts/system-health.sh - monitors CPU, memory, disk, processes. Alerts above 80%
- scripts/app-health-check.sh - checks application UP or DOWN using HTTP status code

## Run Scripts
chmod +x scripts/*.sh
./scripts/system-health.sh
./scripts/app-health-check.sh http://localhost:4499
