pipeline {
    agent any

    environment {
        DOCKERHUB_CREDENTIALS = credentials('docker-hubb')
        IMAGE_NAME = "nandan02/java-app"
    }

    stages {
             stage('Clone Repository') {
            steps {
                git branch: 'main', url: 'https://github.com/nanuputtu02/app.git'
            }
        }

        stage('Build Docker Image') {
            steps {
                bat 'docker build -t %IMAGE_NAME% .'
            }
        }

        stage('Login to DockerHub') {
            steps {
                bat 'docker login -u %DOCKERHUB_CREDENTIALS_USR% -p %DOCKERHUB_CREDENTIALS_PSW%'
            }
        }

        stage('Push Docker Image') {
            steps {
                bat 'docker push %IMAGE_NAME%'
            }
        }
    }
}
