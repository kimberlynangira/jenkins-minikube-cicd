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
                script {
                    // IMPORTANT: For Jenkins to interact with Docker, we must 
                    // mount the Docker socket into the Jenkins container.
                    // Since we didn't do that when running the container, 
                    // we'll print the build command for manual execution 
                    // first, and then optimize the Jenkins setup.

                    echo "--- Docker Build Command (Manual Execution Required) ---"
                    echo "Docker is not available inside the current Jenkins container."
                    echo "Run the following command on your host machine to build the image:"
                    echo "docker build -t ${IMAGE_NAME}:${IMAGE_TAG} ."
                    echo "--------------------------------------------------------"
                }
            }
        }
    }
}
