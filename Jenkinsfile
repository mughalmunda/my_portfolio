pipeline {
    agent any

    environment {
        IMAGE_NAME = "my-portfolio-web"
        CONTAINER_NAME = "my-portfolio-web"
        DOCKER_COMPOSE_FILE = "docker-compose.yml"
    }

    stages {
        stage('Checkout') {
            steps {
                // Git repository se code pull kare
                git branch: 'master', url: 'https://github.com/mehmoodmughal73/my_portfolio.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                script {
                    // Docker image build kare
                    sh "docker-compose -f ${DOCKER_COMPOSE_FILE} up -d"
                }
            }
        }

        stage('Stop & Remove Old Container') {
            steps {
                script {
                    // Agar previous container run ho raha ho to stop kare
                    sh "docker-compose -f ${DOCKER_COMPOSE_FILE} down"
                }
            }
        }

        stage('Deploy') {
            steps {
                script {
                    // Container run kare
                    sh "docker-compose -f ${DOCKER_COMPOSE_FILE} up -d"
                }
            }
        }

        stage('Clean Up') {
            steps {
                // Optional: unused Docker images clean kare
                sh "docker image prune -f"
            }
        }
    }

    post {
        success {
            echo "Deployment Successful!"
        }
        failure {
            echo "Deployment Failed!"
        }
    }
}

