pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                git branch: 'main',
                    url: 'https://github.com/sai0946/pern-stack-todo-deployment.git'
            }
        }

        stage('Build Backend') {
            steps {
                sh 'docker build -t saighaware01/pern-backend:$BUILD_NUMBER .'
            }
        }

        stage('Build Frontend') {
            steps {
                sh 'docker build -t saighaware01/pern-frontend:$BUILD_NUMBER ./client'
            }
        }

    }
}
