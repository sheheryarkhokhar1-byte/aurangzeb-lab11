pipeline {
    agent any
    environment {
        IMAGE_NAME = "hw-java-app"
        CONTAINER_NAME = "hw-java-container"
    }
    stages {
        stage('Build') {
            steps {
                echo "Building Docker image ${IMAGE_NAME}:${BUILD_NUMBER}..."
                sh """
                    docker build -t "${IMAGE_NAME}:${BUILD_NUMBER}" -t "${IMAGE_NAME}:latest" .
                """
            }
        }
        stage('Automation Tests') {
            steps {
                echo 'Running automated verification test on HW...'
                sh """
                    OUTPUT=\$(docker run --rm "${IMAGE_NAME}:${BUILD_NUMBER}")
                    echo "Program output: \$OUTPUT"
                    echo "\$OUTPUT" | grep -q "Hello, World - for jenkins- for example-333"
                """
            }
        }
        stage('Code Quality') {
            steps {
                echo 'Running strict Java compiler lint check...'
                sh """
                    javac -Xlint:all -Werror -d /tmp HW.java
                """
            }
        }
        stage('Deploy to Local Docker') {
            steps {
                echo "Deploying ${IMAGE_NAME}:${BUILD_NUMBER} to local Docker container..."
                sh """
                    docker rm -f "${CONTAINER_NAME}" 2>/dev/null || true
                    docker run -d \
                        --name "${CONTAINER_NAME}" \
                        --restart unless-stopped \
                        "${IMAGE_NAME}:${BUILD_NUMBER}"
                """
            }
        }
    }
    post {
        success {
            echo "Pipeline succeeded. Inspect logs with: docker logs ${CONTAINER_NAME}"
        }
        failure {
            echo "Pipeline failed. Check Jenkins console output for details."
        }
    }
}
