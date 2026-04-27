#!/bin/bash

echo "🚀 Starting ShopEasy Kubernetes Environment..."

echo "🐳 Starting Docker..."
sudo service docker start

echo "☸️ Starting Minikube..."
minikube start --driver=docker --memory=2500mb --cpus=2

echo "🔧 Setting Minikube Docker environment..."
eval $(minikube docker-env)

echo "📂 Moving to project directory..."
cd ~/k8s-projects/shopeasy-k8s

echo "📦 Deploying Kubernetes resources..."

kubectl apply -f k8s/namespaces/namespace.yaml
kubectl apply -f k8s/configmaps/
kubectl apply -f k8s/secrets/
kubectl apply -f k8s/statefulsets/
kubectl apply -f k8s/services/
kubectl apply -f k8s/deployments/
kubectl apply -f k8s/ingress/

echo "✅ Deployment Completed!"

echo "📊 Checking running pods..."
kubectl get pods -n shopeasy-dev

# #!/bin/bash

# echo "🚀 Starting ShopEasy Kubernetes Environment..."

# echo "🐳 Starting Docker..."
# sudo service docker start

# echo "☸️ Starting Minikube..."
# minikube start --driver=docker --memory=2500mb --cpus=2

# echo "🔧 Setting Minikube Docker environment..."
# eval $(minikube docker-env)

# echo "📂 Moving to project directory..."
# cd ~/k8s-projects/shopeasy-k8s

# echo "📦 Deploying Kubernetes resources..."

# kubectl apply -f k8s/namespaces/namespace.yaml
# kubectl apply -f k8s/configmaps/
# kubectl apply -f k8s/secrets/
# kubectl apply -f k8s/statefulsets/
# kubectl apply -f k8s/services/
# kubectl apply -f k8s/deployments/
# kubectl apply -f k8s/ingress/

# echo "✅ Deployment Completed!"

# echo "📊 Checking running pods..."
# kubectl get pods -n shopeasy-dev

# # #!/bin/bash
# # echo "🚀 Starting ShopEasy..."

# # # Docker + Minikube
# # sudo service docker start
# # minikube start --driver=docker --memory=2500mb --cpus=2

# # # Images rebuild
# # eval $(minikube docker-env)
# # cd ~/k8s-projects/shopeasy-k8s/services/user-service && docker build -t user-service:latest . -q
# # cd ~/k8s-projects/shopeasy-k8s/services/product-service && docker build -t product-service:latest . -q
# # cd ~/k8s-projects/shopeasy-k8s/services/order-service && docker build -t order-service:latest . -q

# # # Deploy sab kuch
# # cd ~/k8s-projects/shopeasy-k8s
# # kubectl apply -f k8s/namespaces/namespace.yaml
# # kubectl apply -f k8s/configmaps/
# # kubectl apply -f k8s/secrets/
# # kubectl apply -f k8s/statefulsets/
# # kubectl apply -f k8s/services/
# # kubectl apply -f k8s/deployments/
# # kubectl apply -f k8s/ingress/

# # echo "✅ ShopEasy Ready!"
# # kubectl get pods -n shopeasy-dev


# # # chmod +x ~/k8s-projects/shopeasy-k8s/start-shopeasy.sh

# # # Ab sirf ek command:
# # # bash~/k8s-projects/shopeasy-k8s/start-shopeasy.sh
