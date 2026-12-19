
pipeline {
    agent any

    stages {

        stage('Build') {
            steps {
                echo 'Building Docker image...'
                sh 'docker build -t jenkins-demo:latest .'
            }
        }

        stage('Test') {
            steps {
                echo 'Checking Docker image...'
                sh 'docker image inspect jenkins-demo:latest'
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
                        jenkins-demo:latest
                '''
            }
        }

        stage('Verify') {
            steps {
                echo 'Checking deployed container...'
                sh 'docker ps --filter name=jenkins-demo-container'
            }
        }
    }

    post {
        success {
            echo 'Deployment completed successfully!'
        }

        failure {
            echo 'Deployment failed!'
        }
    }
}
