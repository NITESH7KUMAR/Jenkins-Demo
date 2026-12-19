
pipeline {
    agent any

    stages {

        stage('Checkout') {
            steps {
                echo 'Source code checked out from GitHub'
            }
        }

        stage('Build') {
            steps {
                echo 'Building Docker image...'
                sh 'docker build -t jenkins-demo:latest .'
            }
        }

        stage('Test') {
            steps {
                echo 'Checking Docker image...'
                sh 'docker images jenkins-demo:latest'
            }
        }
    }

    post {
        success {
            echo 'Docker image built successfully!'
        }

        failure {
            echo 'Docker image build failed!'
        }
    }
}
