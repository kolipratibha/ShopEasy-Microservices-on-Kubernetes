# 🛒 ShopEasy — Microservices on Kubernetes

A production-ready microservices application deployed on Kubernetes, built to demonstrate real-world DevOps concepts including service orchestration, auto-scaling, persistent storage, ingress routing, and role-based access control.

---

## 📌 Project Overview

ShopEasy is a mini e-commerce backend built with **Flask** and deployed on **Kubernetes (Minikube)**. It consists of multiple independent microservices that communicate through Kubernetes networking.

---

## 🏗️ Architecture

```
                        [ Ingress - NGINX ]
                               │
              ┌────────────────┼────────────────┐
              │                │                │
       [user-service]  [product-service]  [order-service]
       (Flask App)      (Flask App)        (Flask App)
              │                │                │
              └────────[ postgres-service ]──────┘
                         (StatefulSet)
                               │
                         [ Redis Cache ]
                          (Deployment)
```

---

## 🧰 Tech Stack

| Technology | Purpose |
|---|---|
| **Python + Flask** | Microservice applications |
| **Docker** | Containerization |
| **Kubernetes (Minikube)** | Container orchestration |
| **NGINX Ingress** | API Gateway / Routing |
| **PostgreSQL** | Persistent database (StatefulSet) |
| **HPA** | Auto-scaling |
| **RBAC** | Access control |

---

## 📂 Project Structure

```
shopeasy-k8s/
├── services/
│   ├── user-service/
│   │   ├── app.py
│   │   ├── Dockerfile
│   │   └── requirements.txt
│   ├── product-service/
│   │   ├── app.py
│   │   ├── Dockerfile
│   │   └── requirements.txt
│   └── order-service/
│       ├── app.py
│       ├── Dockerfile
│       └── requirements.txt
│
└── k8s/
    ├── namespaces/
    │   └── namespace.yaml
    ├── configmaps/
    │   └── shopeasy-config.yaml
    ├── secrets/
    │   └── shopeasy-secret.yaml
    ├── deployments/
    │   ├── user-deployment.yaml
    │   ├── product-deployment.yaml
    │   └── order-deployment.yaml
    ├── statefulsets/
    │   └── postgres-statefulset.yaml
    ├── services/
    │   ├── user-service.yaml
    │   ├── product-service.yaml
    │   ├── order-service.yaml
    │   └── postgres-service.yaml
    ├── ingress/
    │   └── shopeasy-ingress.yaml
    ├── jobs/
    │   └── db-migration.yaml
    ├── cronjobs/
    │   └── order-cleanup.yaml
    ├── hpa/
    │   └── product-hpa.yaml
    └── rbac/
        ├── service-account.yaml
        ├── role.yaml
        └── role-binding.yaml
```

---

## ✅ Kubernetes Concepts Covered

| # | Concept | Implementation |
|---|---|---|
| 1 | **Namespaces** | `shopeasy-dev`, `shopeasy-prod`, `monitoring` |
| 2 | **Pods** | Each service runs in its own pod |
| 3 | **Deployments** | user, product, order services |
| 4 | **StatefulSet** | PostgreSQL database |
| 5 | **Services** | ClusterIP for all services |
| 6 | **Ingress** | NGINX routing to all services |
| 7 | **ConfigMaps** | DB config, app environment |
| 8 | **Secrets** | DB credentials (base64) |
| 9 | **PV + PVC** | PostgreSQL persistent storage |
| 10 | **Jobs** | One-time DB migration |
| 11 | **CronJobs** | Scheduled order cleanup |
| 12 | **Resource Limits** | CPU/Memory limits on all pods |
| 13 | **Probes** | Liveness + Readiness health checks |
| 14 | **HPA** | Auto-scaling for product-service |
| 15 | **RBAC** | Developer role with limited access |
| 16 | **Taints/Tolerations** | DB node isolation |
| 17 | **Node Affinity** | Pod placement preference |

---

## 🚀 Prerequisites

| Tool | Version | Purpose |
|---|---|---|
| Docker | 24.x+ | Container runtime |
| Minikube | 1.38.x+ | Local K8s cluster |
| kubectl | 1.31.x+ | K8s CLI |
| Python | 3.10+ | Flask services |

---

## ⚡ Quick Start

### Step 1 — Clone the Repository

```bash
git clone https://github.com/YOUR_USERNAME/shopeasy-k8s.git
cd shopeasy-k8s
```

### Step 2 — Start Minikube

```bash
# Start Docker first
sudo service docker start

# Start Minikube
minikube start --driver=docker --memory=2500mb --cpus=2
```

### Step 3 — Enable Addons

```bash
minikube addons enable ingress
minikube addons enable metrics-server
```

### Step 4 — Build Docker Images

```bash
# Set Minikube Docker environment
eval $(minikube docker-env)

# Build all service images
docker build -t user-service:latest ./services/user-service/
docker build -t product-service:latest ./services/product-service/
docker build -t order-service:latest ./services/order-service/
```

### Step 5 — Deploy Everything

```bash
# Namespaces
kubectl apply -f k8s/namespaces/namespace.yaml

# Config & Secrets
kubectl apply -f k8s/configmaps/shopeasy-config.yaml
kubectl apply -f k8s/secrets/shopeasy-secret.yaml

# Database
kubectl apply -f k8s/statefulsets/postgres-statefulset.yaml

# Services
kubectl apply -f k8s/services/

# Deployments
kubectl apply -f k8s/deployments/

# Ingress
kubectl apply -f k8s/ingress/shopeasy-ingress.yaml

# Jobs & CronJobs
kubectl apply -f k8s/jobs/db-migration.yaml
kubectl apply -f k8s/cronjobs/order-cleanup.yaml

# HPA
kubectl apply -f k8s/hpa/product-hpa.yaml

# RBAC
kubectl apply -f k8s/rbac/
```

### Step 6 — Verify Deployment

```bash
kubectl get pods -n shopeasy-dev
kubectl get services -n shopeasy-dev
kubectl get ingress -n shopeasy-dev
kubectl get hpa -n shopeasy-dev
```

### Step 7 — Access the Application

```bash
# Terminal 1 — Forward Ingress
kubectl port-forward -n ingress-nginx \
  service/ingress-nginx-controller 8090:80

# Terminal 2 — Test APIs
curl http://localhost:8090/users -H "Host: shopeasy.local"
curl http://localhost:8090/products -H "Host: shopeasy.local"
curl http://localhost:8090/orders -H "Host: shopeasy.local"
```

---

## 🌐 API Endpoints

### User Service (`/users`)

| Method | Endpoint | Description |
|---|---|---|
| GET | `/users` | Get all users |
| POST | `/users/register` | Register new user |
| POST | `/users/login` | Login user |
| GET | `/health` | Health check |

### Product Service (`/products`)

| Method | Endpoint | Description |
|---|---|---|
| GET | `/products` | Get all products |
| POST | `/products` | Add new product |
| GET | `/health` | Health check |

### Order Service (`/orders`)

| Method | Endpoint | Description |
|---|---|---|
| GET | `/orders` | Get all orders |
| POST | `/orders` | Place new order |
| GET | `/health` | Health check |

---

## 🔍 Useful kubectl Commands

```bash
# Check all pods
kubectl get pods -n shopeasy-dev

# Check logs of a service
kubectl logs -l app=user-service -n shopeasy-dev

# Check HPA status
kubectl get hpa -n shopeasy-dev

# Check PVC storage
kubectl get pvc -n shopeasy-dev

# Check RBAC roles
kubectl get roles -n shopeasy-dev

# Describe a pod
kubectl describe pod <pod-name> -n shopeasy-dev

# Port forward a service directly
kubectl port-forward service/product-service 8081:80 -n shopeasy-dev
```

---

## 📊 Resource Configuration

| Service | CPU Request | CPU Limit | Memory Request | Memory Limit |
|---|---|---|---|---|
| user-service | 100m | 500m | 64Mi | 256Mi |
| product-service | 100m | 500m | 64Mi | 256Mi |
| order-service | 100m | 500m | 64Mi | 256Mi |
| postgresql | 250m | 500m | 256Mi | 512Mi |

---

## 🔐 RBAC Configuration

```
developer-sa (ServiceAccount)
        ↓
developer-role (Role)
├── get, list, watch → deployments
├── get, list, watch → pods
└── get, list, watch → services
        ↓
developer-binding (RoleBinding)
"developer-sa gets developer-role permissions"
```

---

## 📈 Auto Scaling (HPA)

```
product-service HPA:
├── Min Replicas: 2
├── Max Replicas: 5
└── Scale when CPU > 70%

Normal traffic  → 2 pods
High traffic    → Up to 5 pods (automatic!)
Traffic drops   → Back to 2 pods (automatic!)
```

---

## 🗄️ Persistent Storage

```
PostgreSQL Data:
├── PVC: postgres-storage (1Gi)
├── StorageClass: standard (Minikube)
├── Access Mode: ReadWriteOnce
└── Data survives pod restarts! ✅
```

---

## 👨‍💻 Author

**Pratik** — DevOps Engineer in Training

- Learning Kubernetes through hands-on project building
- Covering all major K8s concepts in one real project

---

## 📝 License

MIT License — feel free to use this project for learning!

---

## 🙏 Acknowledgments

Built as a learning project to cover all major Kubernetes concepts:
Namespaces → Pods → Deployments → StatefulSets → Services → Ingress → ConfigMaps → Secrets → Storage → Jobs → CronJobs → HPA → RBAC → Taints → Node Affinity
