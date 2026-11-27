
pipeline {
    agent any

    stages {
        stage('Environment Check') {
            steps {
                echo 'Checking Jenkins environment'
                bat '''
                    python --version
                    python -m pip --version
                    git --version
                    docker --version
                '''
            }
        }

        stage('Install Dependencies') {
            steps {
                bat 'python -m pip install -r requirements.txt'
            }
        }

        stage('Run Unit Tests') {
            steps {
                bat 'python -m unittest discover -s tests -v'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat 'docker build -t devops-capstone-jenkins:latest .'
            }
        }

        stage('Deploy Docker Container') {
            steps {
                bat '''
                    docker rm -f capstone-jenkins-app 2>NUL
                    docker run -d --name capstone-jenkins-app -p 5052:5000 devops-capstone-jenkins:latest
                '''
            }
        }

        stage('Verify Deployment') {
            steps {
                bat '''
                    docker ps --filter "name=capstone-jenkins-app"
                    curl.exe -f http://localhost:5052/health
                '''
            }
        }
    }

    post {
        success {
            echo 'CI/CD Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed. Check the Console Output.'
        }
    }
}

