# Meridian Connect — Company Intranet Portal

Static website for Use Case 4 (Company Intranet Portal). Built with plain HTML/CSS/JS — no build step needed, so it's simple to containerize and deploy.

## Pages
- `index.html` — Home / news & announcements feed
- `hr-policies.html` — HR policy reference (expandable cards)
- `holidays.html` — Company holiday calendar

## Run locally (no Docker)
Just open `index.html` in a browser, or serve it:
```
python3 -m http.server 8080
```
Then visit http://localhost:8080

## Run with Docker
```
docker build -t intranet-portal .
docker run -d -p 8080:80 --name intranet-portal intranet-portal
```
Then visit http://localhost:8080

## Deploy to Kubernetes (once image is pushed to Docker Hub)
```
kubectl create deployment intranet-portal --image=<your-dockerhub-username>/intranet-portal
kubectl expose deployment intranet-portal --type=NodePort --port=80
kubectl get services
```
