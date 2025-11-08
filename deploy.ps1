# Start Minikube
minikube start

# Set Docker environment
# minikube -p minikube docker-env | Invoke-Expression

# Build the Docker images
echo "Building Docker images..."
cd C:\Learning\EndSemCidc\bloodbanking-system\frontend
docker build -t your-docker-registry/bloodbank-frontend:latest .
cd C:\Learning\EndSemCidc\bloodbanking-system\backend
docker build -t your-docker-registry/bloodbank-backend:latest .

# Push the images to a registry
echo "Pushing images to registry..."
docker push your-docker-registry/bloodbank-frontend:latest
docker push your-docker-registry/bloodbank-backend:latest

# Deploy to Kubernetes
echo "Deploying to Kubernetes..."
cd C:\Learning\EndSemCidc\bloodbanking-system\ansible
ansible-playbook playbook.yml

echo "Deployment complete!"
echo "You can access the frontend by running 'minikube service frontend-service'"
