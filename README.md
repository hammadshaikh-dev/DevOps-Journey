Scalable Web Server Deployment on Kubernetes (K8s)

## 📌 Project Overview
This project demonstrates the process of containerizing a simple web application using **Docker** and deploying it onto a **Kubernetes** cluster. The goal was to practice container orchestration, manage replicas for high availability, and troubleshoot real-world deployment errors.

## 🛠 Tech Stack
* **Web Server:** Nginx (Alpine-based)
* **Containerization:** Docker
* **Orchestration:** Kubernetes (K8s)
* **Environment:** KillerCoda / Minikube

## 🚀 Implementation Workflow

### 1. Application Setup
Created a simple HTML index file to serve as the web application's home page.
```bash
echo "<h1>DevOps Project 1: Docker & K8s</h1>" > index.html
2. Dockerization
Authored a Dockerfile to package the application with an Nginx lightweight server and built the local container image.

Dockerfile
FROM nginx:alpine
COPY index.html /usr/share/nginx/html/index.html
Build Command:

Bash
docker build -t my-first-app:v1 .
3. Kubernetes Orchestration
Defined a deployment.yaml manifest to manage 3 replicas of the web application, ensuring the system is scalable and resilient.

YAML
apiVersion: apps/v1
kind: Deployment
metadata:
  name: web-deployment
spec:
  replicas: 3
  selector:
    matchLabels:
      app: my-web
  template:
    metadata:
      labels:
        app: my-web
    spec:
      containers:
      - name: nginx-container
        image: my-first-app:v1
        imagePullPolicy: IfNotPresent
        ports:
        - containerPort: 80
🛡 Technical Challenge: Solving Image Pull Issues
During the deployment, I faced a common Kubernetes challenge that allowed me to practice deep troubleshooting.

Problem: The Pods stuck in ErrImageNeverPull and ErrImagePull status.
<img width="600" alt="Kubernetes Error" src="https://github.com/user-attachments/assets/43ed6edc-d904-431f-b0bc-fd55053f04d6" />

Analysis:
Kubernetes was unable to fetch the local Docker image because the node's container runtime did not have direct access to the local Docker daemon's image registry.

Solution & Key Learnings:

Troubleshooting Steps: Attempted to modify the imagePullPolicy and manually load the image into the control-plane node.

Outcome: Identified that in a production environment, a central Container Registry (like Docker Hub or ECR) is essential for nodes to pull images reliably.

Growth: This exercise significantly improved my understanding of Kubernetes networking and image management lifecycle.
