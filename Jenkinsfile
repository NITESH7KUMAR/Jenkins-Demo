

pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'kumar7nitesh/jenkins-demo'
    }

    stages {
        stage('Build') {
            steps {
                echo 'Building Docker image...'
                sh 'docker build -t $DOCKER_IMAGE:$BUILD_NUMBER .'
                sh 'docker tag $DOCKER_IMAGE:$BUILD_NUMBER $DOCKER_IMAGE:latest'
            }
        }

        stage('Test') {
            steps {
                echo 'Checking Docker image...'
                sh 'docker image inspect $DOCKER_IMAGE:latest'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-credentials',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push "$DOCKER_IMAGE:$BUILD_NUMBER"
                        docker push "$DOCKER_IMAGE:latest"
                        docker logout
                    '''
                }
            }
        }

        stage('Deploy') {
            steps {
                echo 'Deploying website...'
                sh '''
                    docker rm -f jenkins-demo-container || true
                    docker run -d \
                        --name jenkins-demo-container \
                        -p 8081:80 \
                        $DOCKER_IMAGE:latest
                '''
            }
        }

        stage('Verify') {
            steps {
                sh 'docker ps --filter name=jenkins-demo-container'
            }
        }
    }

    post {
        success {
            echo 'Build, Push and Deployment completed successfully!'
        }
        failure {
            echo 'Pipeline failed!'
        }
    }
}
