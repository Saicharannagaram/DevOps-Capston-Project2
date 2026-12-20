pipeline {
    agent any

    environment {
        DOCKER_IMAGE = 'saicharannagaram/capstone2-website'
    }

    stages {
        stage('Checkout') {
            steps {
                checkout scm
            }
        }

        stage('Build Docker Image') {
            steps {
                sh 'docker build -t $DOCKER_IMAGE:$BUILD_NUMBER .'
            }
        }

        stage('Push to Docker Hub') {
            steps {
                withCredentials([usernamePassword(
                    credentialsId: 'dockerhub-creds',
                    usernameVariable: 'DOCKER_USER',
                    passwordVariable: 'DOCKER_PASS'
                )]) {
                    sh '''
                        echo "$DOCKER_PASS" | docker login -u "$DOCKER_USER" --password-stdin
                        docker push $DOCKER_IMAGE:$BUILD_NUMBER
                        docker logout
                    '''
                }
            }
        }

        stage('Production Release') {
            when {
                expression {
                    return new Date().format('d', TimeZone.getTimeZone('Asia/Kolkata')) == '25'
                }
            }
            steps {
                sh '''
                    kubectl set image deployment/capstone2-website \
                    website=$DOCKER_IMAGE:$BUILD_NUMBER

                    kubectl rollout status deployment/capstone2-website
                '''
            }
        }
    }
}
