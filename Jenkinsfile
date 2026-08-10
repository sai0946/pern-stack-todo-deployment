pipeline {
    agent any

    environment {
        BACKEND_IMAGE  = 'saighaware01/pern-backend'
        FRONTEND_IMAGE = 'saighaware01/pern-frontend'
        K3S_HOST = '100.62.161.59'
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

        stage('Push Images') {
            steps {
                sh '''
                    docker push ${BACKEND_IMAGE}:${BUILD_NUMBER}
                    docker push ${BACKEND_IMAGE}:latest

                    docker push ${FRONTEND_IMAGE}:${BUILD_NUMBER}
                    docker push ${FRONTEND_IMAGE}:latest
                '''
            }
        }

        stage('Deploy to K3s') {
            steps {
                withCredentials([
                    sshUserPrivateKey(
                        credentialsId: 'k3s-ssh',
                        keyFileVariable: 'SSH_KEY',
                        usernameVariable: 'SSH_USER'
                    )
                ]) {
                    sh '''
                        chmod 600 "$SSH_KEY"

                        ssh -o StrictHostKeyChecking=no \
                            -i "$SSH_KEY" \
                            "$SSH_USER@${K3S_HOST}" "
                            
                            echo 'Updating backend...'

                            kubectl set image deployment/backend \
                                backend=${BACKEND_IMAGE}:${BUILD_NUMBER} \
                                -n pern-app

                            echo 'Updating frontend...'

                            kubectl set image deployment/frontend \
                                frontend=${FRONTEND_IMAGE}:${BUILD_NUMBER} \
                                -n pern-app

                            echo 'Waiting for backend rollout...'

                            kubectl rollout status deployment/backend \
                                -n pern-app \
                                --timeout=180s

                            echo 'Waiting for frontend rollout...'

                            kubectl rollout status deployment/frontend \
                                -n pern-app \
                                --timeout=180s

                            echo 'Current pods:'

                            kubectl get pods -n pern-app

                            echo 'Deployment completed successfully!'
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
            echo " CI/CD PIPELINE SUCCESSFUL"
            echo " Build: ${BUILD_NUMBER}"
            echo " Backend: ${BACKEND_IMAGE}:${BUILD_NUMBER}"
            echo " Frontend: ${FRONTEND_IMAGE}:${BUILD_NUMBER}"
            echo " K3s deployment completed"
        }

        failure {
            echo " PIPELINE FAILED"
            
        }
    }
}