#!/bin/bash

echo "🔧 Setting Minikube Docker environment..."
eval $(minikube docker-env)

echo "📦 Building user-service image..."
cd ~/k8s-projects/shopeasy-k8s/services/user-service
docker build -t user-service:latest .

echo "📦 Building product-service image..."
cd ~/k8s-projects/shopeasy-k8s/services/product-service
docker build -t product-service:latest .

echo "📦 Building order-service image..."
cd ~/k8s-projects/shopeasy-k8s/services/order-service
docker build -t order-service:latest .

echo "✅ All Docker images built successfully!"

echo "📋 Available images:"
docker images | grep service


# #!/bin/bash
# echo "Setting Minikube Docker env..."
# eval $(minikube docker-env)

# echo "Building user-service..."
# cd ~/k8s-projects/shopeasy-k8s/services/user-service
# docker build -t user-service:latest .

# echo "Building product-service..."
# cd ~/k8s-projects/shopeasy-k8s/services/product-service
# docker build -t product-service:latest .

# echo "Building order-service..."
# cd ~/k8s-projects/shopeasy-k8s/services/order-service
# docker build -t order-service:latest .

# echo "All images built! ✅"
# docker images | grep service

# # To Activate the file status 
# # chmod +x ~/k8s-projects/shopeasy-k8s/build-all.sh
# # ~/k8s-projects/shopeasy-k8s/build-all.sh


