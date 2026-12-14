pipeline {
    agent any

    stages {
        stage('Checkout') {
            steps {
                echo 'Checking out BMI Calculator source code'
                checkout scm
            }
        }

        stage('Environment Check') {
            steps {
                sh 'java -version'
                sh 'git --version'
                sh 'docker --version'
            }
        }

        stage('Application Verification') {
            steps {
                sh 'test -f server.js'
                sh 'test -f package.json'
                sh 'test -f Dockerfile'
                echo 'BMI Calculator files verified'
            }
        }

        stage('Docker Build') {
            steps {
                sh 'docker build -t valens-bmi:jenkins .'
            }
        }

        stage('Build Verification') {
            steps {
                sh 'docker image inspect valens-bmi:jenkins'
                echo 'BMI Calculator Docker image built successfully'
            }
        }
    }

    post {
        success {
            echo 'BMI Calculator CI/CD pipeline completed successfully'
        }
        failure {
            echo 'Pipeline failed. Check the stage logs.'
        }
    }
}
