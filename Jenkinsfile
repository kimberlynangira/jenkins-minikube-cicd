pipeline {
    agent any
    environment {
        IMAGE_NAME = 'kimberly-nangira/system-reporter'
        IMAGE_TAG = 'v2' 
    }
    stages {
        stage('Checkout Code') {
            steps {
                checkout scm
            }
        }
        stage('Build Docker Image') {
            steps {
                sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
            }
        }
        stage('Deploy to Kubernetes') {
            steps {
                script {
                    echo "=== KUBERNETES DEPLOYMENT DIAGNOSTICS ==="
                    
                    // Step 1: Check if minikube command exists
                    sh 'which minikube || echo "ERROR: minikube command not found"'
                    
                    // Step 2: Check minikube status
                    sh 'minikube status || echo "WARNING: minikube not running or not accessible"'
                    
                    // Step 3: Try to start minikube (in case it's stopped)
                    sh 'minikube start --driver=docker || echo "WARNING: Could not start minikube"'
                    
                    // Step 4: Check if kubectl works through minikube
                    sh 'minikube kubectl -- version --client || echo "ERROR: kubectl not working"'
                    
                    // Step 5: Check cluster connectivity
                    sh 'minikube kubectl -- get nodes || echo "ERROR: Cannot connect to cluster"'
                    
                    // Step 6: List all deployments
                    sh 'minikube kubectl -- get deployments -A || echo "ERROR: Cannot list deployments"'
                    
                    // Step 7: Check if our specific deployment exists
                    sh 'minikube kubectl -- get deployment system-reporter-deployment || echo "INFO: Deployment does not exist yet"'
                    
                    echo "=== END DIAGNOSTICS ==="
                }
            }
        }
    }
}
