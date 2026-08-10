pipeline {
    agent any

    environment {
        DOCKERHUB_USER = 'saighaware01'
        BACKEND_IMAGE  = 'saighaware01/pern-backend'
        FRONTEND_IMAGE = 'saighaware01/pern-frontend'
        K3S_HOST = '100.62.161.59'
        K3S_USER = 'ubuntu'
    }

    stages {

        stage('Build Backend') {
            steps {
                sh '''
                    docker build \
                    -t ${BACKEND_IMAGE}:${BUILD_NUMBER} \
                    -t ${BACKEND_IMAGE}:latest \
                    .
                '''
            }
        }

        stage('Build Frontend') {
            steps {
                sh '''
                    docker build \
                    -t ${FRONTEND_IMAGE}:${BUILD_NUMBER} \
                    -t ${FRONTEND_IMAGE}:latest \
                    ./client
                '''
            }
        }

        stage('Docker Hub Login') {
            steps {
                withCredentials([
                    usernamePassword(
                        credentialsId: 'dockerhub',
                        usernameVariable: 'DOCKER_USER',
                        passwordVariable: 'DOCKER_PASSWORD'
                    )
                ]) {
                    sh '''
                        echo "$DOCKER_PASSWORD" | docker login \
                        -u "$DOCKER_USER" \
                        --password-stdin
                    '''
                }
            }
        }

        stage('Push Backend') {
            steps {
                sh '''
                    docker push ${BACKEND_IMAGE}:${BUILD_NUMBER}
                    docker push ${BACKEND_IMAGE}:latest
                '''
            }
        }

        stage('Push Frontend') {
            steps {
                sh '''
                    docker push ${FRONTEND_IMAGE}:${BUILD_NUMBER}
                    docker push ${FRONTEND_IMAGE}:latest
                '''
            }
        }

stage('Deploy to K3s') {
            steps {
                sshagent(['k3s-ssh']) {
                    sh '''
                        ssh -o StrictHostKeyChecking=no \
                            ${K3S_USER}@${K3S_HOST} "
                            
                            kubectl set image deployment/backend \
                                backend=${BACKEND_IMAGE}:${BUILD_NUMBER} \
                                -n pern-app

                            kubectl set image deployment/frontend \
                                frontend=${FRONTEND_IMAGE}:${BUILD_NUMBER} \
                                -n pern-app

                            kubectl rollout status deployment/backend \
                                -n pern-app --timeout=180s

                            kubectl rollout status deployment/frontend \
                                -n pern-app --timeout=180s

                            kubectl get pods -n pern-app
                        "
                    '''
                }
            }
        }
    }

    post {
        always {
            sh 'docker logout || true'
        }

        success {
            echo 'Deployment ${BUILD_NUMBER} completed successfully!'
        }

        failure {
            echo 'Pipeline failed.'
        }
    }
}
