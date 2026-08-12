# PERN Stack Todo – DevOps & Cloud Deployment

A full-stack **PERN Stack Todo application** deployed using an end-to-end DevOps and Cloud workflow.

The project covers local testing, Docker containerization, Docker Hub image management, Infrastructure as Code with Terraform, AWS infrastructure provisioning, K3s Kubernetes deployment, Jenkins CI/CD automation, GitHub Webhooks, domain and HTTPS configuration, and monitoring with Prometheus and Grafana.

> **Note:** The original PERN Todo application was used as the base project. The DevOps, Cloud, Docker, Terraform, Kubernetes, Jenkins CI/CD, monitoring, and deployment implementation were carried out as part of this project.

---

## 🚀 Project Architecture

```text
Developer
   │
   ▼
GitHub Repository
   │
   │ Push Event
   ▼
GitHub Webhook
   │
   ▼
Jenkins Server
3.225.152.54
   │
   ├── Pull Source Code
   ├── Build Backend Image
   ├── Build Frontend Image
   ├── Push Images to Docker Hub
   │
   └──────────── SSH Deployment ────────────┐
                                            ▼
                                    K3s Kubernetes Server
                                      100.62.161.59
                                            │
                         ┌──────────────────┼──────────────────┐
                         ▼                  ▼                  ▼
                    Frontend            Backend           Kubernetes
                   Deployment          Deployment         Networking
                                            │
                                            ▼
                                      PostgreSQL / RDS
                                            │
                                            ▼
                              Prometheus + Grafana Monitoring
```

---

## 🛠️ Tech Stack

### Application
- PostgreSQL
- Express.js
- React.js
- Node.js

### DevOps & Cloud
- Docker
- Docker Hub
- Docker Compose
- Terraform
- AWS EC2
- AWS RDS
- AWS Networking
- AWS Security Groups
- K3s
- Kubernetes
- Jenkins
- GitHub Webhooks
- Prometheus
- Grafana
- NGINX Ingress
- HTTPS

---

## 📸 Project Screenshots

### 1️⃣ Docker – Backend Containerization

The backend application was containerized using Docker. The Docker image was built and tested before moving to the cloud deployment phase.

**Backend Docker Build**
![Backend Docker Build](./screenshots/01-docker-backend-build.jpeg)

**Successful Backend Docker Build**
![Successful Backend Docker Build](./screenshots/02-docker-backend-build-success.jpeg)

**Docker Image Push**

The Docker image was pushed to Docker Hub so that it could later be pulled by the Kubernetes cluster.

![Docker Image Push](./screenshots/03-docker-image-push.jpeg)

### 2️⃣ Local API Testing

Before deploying the application to the cloud, the API was tested locally to verify that the backend application was working correctly.

![Local API Testing](./screenshots/04-local-api-testing.jpeg)

### 3️⃣ Infrastructure as Code with Terraform

Terraform was used to provision the required AWS infrastructure.

The infrastructure setup included resources required for:
- Jenkins server
- K3s server
- Database provisioning
- Networking
- Security Groups
- Cloud infrastructure configuration

**Terraform Configuration**

![Terraform Configuration](./screenshots/05-terraform-configuration.jpeg)

Terraform Initialization
```bash
terraform init
```
![Terraform Init Success](./screenshots/06-terraform-init-success.jpeg)

Terraform Plan
```bash
terraform plan
```
![Terraform Plan](./screenshots/07-terraform-plan.jpeg)

Terraform Apply
```bash
terraform apply
```
![Terraform Apply Summary](./screenshots/08-terraform-apply-summary.jpeg)

### 4️⃣ AWS Infrastructure

AWS infrastructure was provisioned using Terraform.

Separate EC2 instances were used for the Jenkins CI/CD server and the K3s Kubernetes server.

**AWS EC2 Instances**
![AWS EC2 Instances](./screenshots/09-aws-ec2-instances.jpeg)

**Database Provisioning**
![Terraform RDS Provisioning](./screenshots/10-terraform-rds-provisioning.jpeg)

---

## 🔄 Jenkins CI/CD

Jenkins was configured as the CI/CD server.

**Jenkins Server IP:** `3.225.152.54`

The Jenkins pipeline performs the following tasks automatically:
1. Pulls the latest source code from GitHub.
2. Builds the backend Docker image.
3. Builds the frontend Docker image.
4. Tags images using the Jenkins build number.
5. Pushes Docker images to Docker Hub.
6. Connects to the K3s server through SSH.
7. Updates the Kubernetes backend deployment.
8. Updates the Kubernetes frontend deployment.
9. Waits for Kubernetes rollouts to complete.
10. Displays the deployment status.

**Jenkins Dashboard**
![Jenkins Dashboard](./screenshots/11-jenkins-dashboard.jpeg)

---

## ☸️ K3s Kubernetes Deployment

The application was deployed on a K3s Kubernetes server.

**K3s Server IP:** `100.62.161.59`

K3s was used as a lightweight Kubernetes distribution for deploying and managing the application.

**K3s Server Setup**
![K3s Server Setup](./screenshots/12-k3s-server-setup.jpeg)

**K3s Installation**
![K3s Installation](./screenshots/13-k3s-installation.jpeg)

### Kubernetes Application Components

The application deployment includes:
- Frontend Deployment
- Backend Deployment
- Kubernetes Services
- NGINX Ingress
- Application Pods
- Namespace for application resources

**Backend Deployment**
![Kubernetes Backend Deployment](./screenshots/14-kubernetes-backend-deployment.jpeg)

**Backend Service**
![Kubernetes Backend Service](./screenshots/15-kubernetes-backend-service.jpeg)

**Ingress Deployment**
![Kubernetes Ingress Deployment](./screenshots/16-kubernetes-ingress-deployment.jpeg)

### Application Running on Kubernetes

After deploying the Kubernetes resources, the PERN Todo application was successfully running on the K3s cluster.

![Kubernetes Application Preview](./screenshots/17-kubernetes-application-preview.jpeg)

**Kubernetes Pods Status**
![Kubernetes Pods Status](./screenshots/18-kubernetes-pods-status.jpeg)

Useful command:
```bash
kubectl get pods -n pern-app
```

---

## 🌐 Networking and Domain Configuration

AWS networking was configured to provide the required connectivity for the infrastructure and application.

This included:
- Security Groups
- Required inbound traffic rules
- Server connectivity
- Elastic IP configuration
- Domain DNS configuration
- Kubernetes ingress routing

**AWS Elastic IP**
![AWS Elastic IP](./screenshots/19-aws-elastic-ip.jpeg)

**Domain DNS Configuration**
![Domain DNS Configuration](./screenshots/20-domain-dns-configuration.jpeg)

**Application Through Domain**
![Domain Application Preview](./screenshots/21-domain-application-preview.jpeg)

---

## 🔒 HTTPS Configuration

HTTPS was configured for secure access to the deployed application through the Kubernetes ingress setup.

![HTTPS Ingress Configuration](./screenshots/22-https-ingress-configuration.jpeg)

**Final Application Access**
![Final Application Domain](./screenshots/23-final-application-domain.jpeg)

---

## 🔔 GitHub Repository and Webhook CI/CD

The project source code and DevOps configuration were pushed to GitHub.

The repository contains the application along with deployment-related configuration such as:
- Dockerfiles
- Terraform Configuration
- Kubernetes Manifests
- Jenkinsfile
- Docker Compose Configuration
- README Documentation

**GitHub Repository**
![GitHub Repository First Commit](./screenshots/24-github-repository-first-commit.jpeg)

GitHub Webhooks were configured so that a new push can automatically trigger the Jenkins pipeline.

```text
GitHub Push
      │
      ▼
GitHub Webhook
      │
      ▼
Jenkins Pipeline
      │
      ├── Build Backend Image
      ├── Build Frontend Image
      ├── Push to Docker Hub
      │
      ▼
SSH to K3s Server
      │
      ▼
Update Kubernetes Deployments
      │
      ▼
Application Updated
```

**Successful Jenkins Pipeline**
![Jenkins Successful Pipeline](./screenshots/25-jenkins-successful-pipeline.jpeg)

---

## 🏷️ Docker Image Versioning

Jenkins uses its build number for Docker image versioning.

Example:
```text
saighaware01/pern-backend:${BUILD_NUMBER}
saighaware01/pern-frontend:${BUILD_NUMBER}
```

This allows every Jenkins build to produce a separately tagged image version instead of repeatedly using only the `latest` tag.

During deployment, Jenkins updates the Kubernetes deployments with the newly generated image version.

---

## 📊 Monitoring with Prometheus and Grafana

Monitoring was added as the final phase of the project.

The Kubernetes monitoring stack includes:
- Prometheus
- Grafana
- kube-prometheus-stack
- Prometheus Operator
- Alertmanager
- Node Exporter
- kube-state-metrics

**Prometheus Stack Installation**
![Prometheus Stack Installation](./screenshots/26-prometheus-stack-installation.jpeg)

The monitoring setup provides visibility into:
- Kubernetes cluster health
- Nodes
- CPU usage
- Memory usage
- Running pods
- Container resources
- Kubernetes workloads
- Application-related metrics

**Grafana Kubernetes Cluster Monitoring**
![Grafana Cluster Dashboard](./screenshots/27-grafana-cluster-dashboard.jpeg)

Grafana was configured to visualize the collected monitoring data.

The dashboard provides information about Kubernetes cluster resources and workloads.

**Grafana PERN Application Monitoring**
![Grafana PERN App Dashboard](./screenshots/28-grafana-pern-app-dashboard.jpeg)

Application and Kubernetes resources can also be monitored through Grafana dashboards.

---

## 📁 Project Structure

```text
pern-stack-todo/
│
├── client/                       # React Frontend
│   ├── src/
│   ├── public/
│   ├── Dockerfile
│   ├── package.json
│   └── package-lock.json
│
├── server/                       # Node.js / Express Backend
│   ├── db.js
│   ├── index.js
│   ├── Dockerfile
│   ├── package.json
│   └── package-lock.json
│
├── terraform/                    # AWS Infrastructure as Code
│   └── Terraform configuration files
│
├── kubernetes/                   # Kubernetes configuration
│   ├── Namespace
│   ├── Backend Deployment
│   ├── Backend Service
│   ├── Frontend Deployment
│   ├── Frontend Service
│   └── Ingress configuration
│
├── screenshots/                  # Project screenshots
│
├── Dockerfile                    # Backend Docker configuration
├── docker-compose.yml            # Local container orchestration
├── Jenkinsfile                   # Jenkins CI/CD pipeline
├── package.json
└── README.md
```

---

## ⚙️ Useful Commands

### Docker

Build backend:
```bash
docker build -t saighaware01/pern-backend:latest .
```

Build frontend:
```bash
docker build -t saighaware01/pern-frontend:latest ./client
```

Run using Docker Compose:
```bash
docker compose up --build
```

Check running containers:
```bash
docker ps
```

### Terraform

Initialize Terraform:
```bash
terraform init
```

Check the execution plan:
```bash
terraform plan
```

Provision infrastructure:
```bash
terraform apply
```

### Kubernetes

Check nodes:
```bash
kubectl get nodes
```

Check application pods:
```bash
kubectl get pods -n pern-app
```

Check services:
```bash
kubectl get services -n pern-app
```

Check ingress:
```bash
kubectl get ingress -n pern-app
```

Check all resources:
```bash
kubectl get all -n pern-app
```

### Monitoring

Check monitoring pods:
```bash
kubectl get pods -n monitoring
```

Check monitoring services:
```bash
kubectl get svc -n monitoring
```

---

## ⚠️ Major Challenges and Debugging

This project involved several real deployment and infrastructure challenges.

### 1. Jenkins Frontend Build Hanging

The frontend Docker build repeatedly appeared to hang during dependency installation.

The issue was related to the limited resources available on the Jenkins EC2 server.

The problem was investigated by checking:
```bash
free -h
df -h
sudo docker system df
```

The server had very limited memory and storage available.

### 2. Insufficient Disk Space During Docker Build

A Docker build failed with a `no space left on device` error.

The AWS volume had been increased, but the operating system partition had not automatically expanded.

The disk layout was checked using:
```bash
lsblk
```

The root partition still showed approximately 7 GB even though the underlying disk volume had been expanded to 20 GB.

The partition and filesystem were expanded so the additional storage became available to the Jenkins server.

After expanding the filesystem, the pipeline was able to complete successfully.

### 3. Old React/Webpack and Node.js Compatibility Issues

The frontend used an older version of `react-scripts`.

During the build, an OpenSSL error occurred:
```text
ERR_OSSL_EVP_UNSUPPORTED
```

This happened because older Webpack versions can have compatibility issues with newer Node.js and OpenSSL versions.

The dependency and Node.js compatibility issue was debugged and the frontend dependencies were repaired until the production build completed successfully.

### 4. npm ci Dependency Lock File Mismatch

The frontend Docker build also failed because `package.json` and `package-lock.json` were not synchronized.

The error indicated that dependencies were missing from the lock file.

The dependency files were corrected so that the installation process could proceed consistently.

### 5. npm audit fix --force Breaking Dependencies

Running:
```bash
npm audit fix --force
```

caused a major dependency change and removed the expected `react-scripts` setup.

This resulted in:
```text
react-scripts: not found
```

The required frontend dependency was restored and the application dependencies were repaired.

### 6. SSH Key Error in Jenkins

During the Jenkins deployment stage, SSH initially failed with:
```text
Load key: error in libcrypto
Permission denied (publickey)
```

The Jenkins SSH credential configuration and key handling were corrected.

After fixing the credential and key usage, Jenkins was able to connect to the K3s server.

### 7. K3s kubeconfig Permission Denied

After Jenkins successfully connected to the K3s server, Kubernetes commands failed with a permission error when accessing:
```text
/etc/rancher/k3s/k3s.yaml
```

The deployment command was corrected to ensure the Kubernetes commands had the required permissions to access the K3s configuration.

### 8. Jenkins Pipeline Showing Success Despite kubectl Errors

During one deployment attempt, SSH completed successfully, but the remote `kubectl` commands produced permission errors.

The script continued executing and Jenkins incorrectly reported the pipeline as successful.

The deployment process was corrected so Kubernetes deployment failures could be properly detected instead of silently continuing.

### 9. Grafana External Access Issue

Grafana was initially accessed using port forwarding.

The command bound the service to localhost:
```text
127.0.0.1:3000
```

Therefore, opening the server's external IP on port 3000 did not work even after allowing the port through AWS Security Groups.

The access method was corrected so Grafana could be reached properly.

---

## 🎯 What I Learned

This project provided practical experience with:
- Building and testing a full-stack PERN application
- Docker containerization
- Docker image management and versioning
- Docker Hub
- Docker Compose
- Infrastructure as Code with Terraform
- AWS EC2 infrastructure
- AWS RDS provisioning
- AWS networking and Security Groups
- K3s and Kubernetes
- Kubernetes Deployments
- Kubernetes Services
- Kubernetes Ingress
- Jenkins CI/CD
- Automated Docker builds
- Automated image deployment
- SSH-based remote deployment
- GitHub Webhooks
- CI/CD pipeline debugging
- AWS storage expansion and filesystem management
- Debugging Node.js and React dependency issues
- Prometheus monitoring
- Grafana dashboards
- Troubleshooting real-world DevOps infrastructure issues

---

## 👨‍💻 Author

**Sai Ghaware**
DevOps & Cloud Deployment Implementation

---

## 🙏 Credits

This project is based on the original PERN Stack Todo application created by Andrew Bateman (ABateman).

- **Original Repository:** [AndrewJBateman/pern-stack-todo](https://github.com/AndrewJBateman/pern-stack-todo)
- **Original Author:** Andrew Bateman (ABateman)
- **Contact:** gomezbateman@yahoo.com

The original application was used as the base application.

The following work was implemented as part of the DevOps and Cloud deployment project:
- Dockerization
- Docker image builds and publishing
- Docker Compose testing
- Terraform infrastructure provisioning
- AWS infrastructure setup
- AWS networking and Security Groups
- K3s/Kubernetes deployment
- Kubernetes Services and Ingress
- Jenkins CI/CD pipeline
- GitHub Webhooks
- SSH-based automated deployment
- Domain and HTTPS configuration
- Prometheus monitoring
- Grafana dashboards
- Debugging and resolving deployment and infrastructure issues, in above code only replace .png extensions with .jpeg that's  it only and give me the markdown file as it above