// Defines a declarative pipeline
pipeline {
    // Run this pipeline on any available agent (the Jenkins server itself)
    agent any

    // Define environment variables, like the Docker image tag
    environment {
        IMAGE_NAME = 'kimberly-nangira/system-reporter'
        IMAGE_TAG = 'v2' // Use v2 to distinguish it from the previous manual build
    }

    stages {
        stage('Checkout Code') {
            steps {
                // Clones the code from the current workspace (since this is a new job)
                checkout scm
            }
        }

 stage('Build Docker Image') {
            steps {
                // This command executes 'docker build' inside the Jenkins container,
                // which works because we mounted the Docker socket in the container run command.
                sh "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
            }
        }
    }
}
stage('Deploy to Kubernetes') {
            steps {
                script {
                    // 1. Point kubectl to the Minikube environment (essential!)
                    sh "minikube kubectl -- set image deployment/system-reporter-deployment system-reporter=${IMAGE_NAME}:${IMAGE_TAG}"

                    // 2. Wait for the deployment rollout to complete
                    sh "minikube kubectl -- rollout status deployment/system-reporter-deployment"
                }
            }
        }
    }
}

