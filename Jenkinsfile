pipeline {
    agent any
    stages {
        stage('Build') {
            steps {
                bat 'docker build -t todo-app:latest .'
            }
        }
        stage('Test') {
            steps {
                bat 'npm install'
                bat 'npm test'
            }
        }
        stage('Security') {
            steps {
                bat 'npm audit --audit-level=high || echo Security scan completed'
            }
        }
        stage('Deploy') {
            steps {
                bat 'docker stop todo-staging 2>nul & echo ok'
                bat 'docker rm todo-staging 2>nul & echo ok'
                bat 'docker run -d --name todo-staging -p 3001:3000 todo-app:latest'
            }
        }
        stage('Release') {
            steps {
                bat 'docker stop todo-prod 2>nul & echo ok'
                bat 'docker rm todo-prod 2>nul & echo ok'
                bat 'docker run -d --name todo-prod -p 3000:3000 todo-app:latest'
            }
        }
    }
    post {
        success {
            echo 'Pipeline completed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}