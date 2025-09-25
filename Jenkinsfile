// Defines a declarative pipeline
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
                    sh "minikube kubectl -- set image deployment/system-reporter-deployment system-reporter=${IMAGE_NAME}:${IMAGE_TAG}"
                    sh "minikube kubectl -- rollout status deployment/system-reporter-deployment"
                }
            }
        }
    }
}
