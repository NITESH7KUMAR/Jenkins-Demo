
pipeline {
    agent any

    stages {

        stage('Build') {
            steps {
                echo 'Starting Jenkins Pipeline'
                echo 'Building Jenkins-Demo project'
                sh 'ls -la'
            }
        }

        stage('Test') {
            steps {
                echo 'Testing HTML file'

                sh '''
                    test -f index.html
                    grep -q "<html" index.html
                    grep -q "</html>" index.html
                '''

                echo 'All HTML tests passed!'
            }
        }

        stage('Archive') {
            steps {
                archiveArtifacts artifacts: 'index.html,style.css',
                                 fingerprint: true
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
