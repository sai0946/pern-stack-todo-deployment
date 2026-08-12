# PERN Stack Todo – DevOps & Cloud Deployment

A full-stack PERN Todo application deployed using a complete DevOps pipeline with Docker, Terraform, AWS EC2, K3s, Jenkins CI/CD, GitHub Webhooks, Prometheus, and Grafana.

## 🚀 Architecture

```text
Developer
   │
   ▼
GitHub Repository
   │
   │ GitHub Webhook
   ▼
Jenkins CI/CD
   │
   ├── Build Docker Images
   ├── Push to Docker Hub
   │
   ▼
K3s Kubernetes Server
   │
   ├── Backend Deployment
   ├── Frontend Deployment
   └── PostgreSQL Database
   │
   ▼
Monitoring
Prometheus + Grafana
🛠️ Tech Stack
Application
PostgreSQL
Express.js
React.js
Node.js
DevOps & Cloud
Docker
Docker Hub
Terraform
AWS EC2
AWS VPC & Security Groups
K3s Kubernetes
Jenkins
GitHub Webhooks
Prometheus
Grafana
📁 Project Structure
pern-stack-todo/
├── client/                 # React Frontend
│   └── Dockerfile
├── server/                 # Node.js Backend
│   └── Dockerfile
├── kubernetes/             # Kubernetes manifests
│   ├── backend.yaml
│   ├── frontend.yaml
│   ├── postgres.yaml
│   └── namespace.yaml
├── terraform/              # AWS Infrastructure
├── Jenkinsfile             # CI/CD Pipeline
├── docker-compose.yml
└── README.md
🐳 Docker

The application was first tested locally using Docker containers.

Build Images
docker build -t saighaware01/pern-backend:latest .
docker build -t saighaware01/pern-frontend:latest ./client
Run Locally
docker compose up --build

Docker images were pushed to Docker Hub:

saighaware01/pern-backend
saighaware01/pern-frontend
☁️ AWS Infrastructure

AWS infrastructure was provisioned using Terraform.

Infrastructure included:

AWS EC2 for Jenkins
AWS EC2 for K3s
Networking and Security Groups
Required inbound access for Jenkins, Kubernetes, application traffic, and monitoring
Terraform Commands
terraform init
terraform plan
terraform apply
☸️ Kubernetes Deployment

The application was deployed on a K3s Kubernetes server.

Server IP:

100.62.161.59

Components deployed:

Frontend
Backend
PostgreSQL
Kubernetes Services
Namespace: pern-app

Useful commands:

kubectl get nodes
kubectl get pods -n pern-app
kubectl get services -n pern-app
🔄 Jenkins CI/CD Pipeline

Jenkins server:

3.225.152.54

The pipeline automatically:

Pulls source code from GitHub
Builds backend Docker image
Builds frontend Docker image
Tags images using Jenkins build number
Pushes images to Docker Hub
Connects to the K3s server using SSH
Updates Kubernetes deployments
Waits for rollout completion

Image versioning:

saighaware01/pern-backend:${BUILD_NUMBER}
saighaware01/pern-frontend:${BUILD_NUMBER}
🔔 GitHub Webhook

GitHub Webhooks were configured to trigger Jenkins automatically whenever code is pushed to the repository.

GitHub Push
    ↓
Webhook
    ↓
Jenkins Pipeline
    ↓
Build & Push Images
    ↓
Deploy to K3s

This provides automated Continuous Integration and Continuous Deployment.

📊 Monitoring

Kubernetes monitoring was configured using:

Prometheus
Grafana
kube-prometheus-stack

Monitoring includes:

Node resources
CPU usage
Memory usage
Kubernetes pods
Container metrics
Cluster health

Useful command:

kubectl get pods -n monitoring
⚠️ Major Challenges Solved

During the project, several real-world issues were debugged and resolved:

Jenkins frontend build hanging due to limited EC2 resources
Docker build failing because of insufficient disk space
AWS volume expanded and filesystem resized
Old React/Webpack compatibility issues with newer Node.js versions
npm ci lock file dependency mismatch
npm audit fix --force accidentally breaking react-scripts
OpenSSL ERR_OSSL_EVP_UNSUPPORTED error
SSH key error in libcrypto
Jenkins SSH authentication issues
K3s kubeconfig permission denied errors
Grafana external access issue caused by port-forward binding to localhost
🎯 What I Learned

This project provided hands-on experience with:

Containerizing full-stack applications
Infrastructure as Code using Terraform
AWS networking and EC2 deployment
Kubernetes deployments and rollouts
Jenkins CI/CD automation
GitHub Webhooks
Docker Hub image management
SSH-based remote deployment
Kubernetes monitoring using Prometheus and Grafana
Debugging real DevOps infrastructure issues


👨‍💻 Author

Sai Ghaware


## 🙏 Credits

This project is based on the original PERN Stack Todo repository created by **Andrew Bateman (ABateman)**.

- Original Repository: [AndrewJBateman/pern-stack-todo](https://github.com/AndrewJBateman/pern-stack-todo)
- Author: Andrew Bateman (ABateman)
- Email: gomezbateman@yahoo.com

The original application was used as the base project. The Dockerization, AWS infrastructure, Terraform configuration, K3s/Kubernetes deployment, Jenkins CI/CD pipeline, GitHub Webhooks, and Prometheus & Grafana monitoring were implemented as part of my DevOps and Cloud deployment work.
