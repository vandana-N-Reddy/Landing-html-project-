pipeline {
agent any
environment {
DOCKERHUB_CREDENTIALS = credentials('dockerhub-creds') // Configure
credentials in Jenkins
IMAGE = "vandana05/landing"
TAG = "${env.BUILD_NUMBER}"
KUBECONFIG_CREDENTIALS = credentials('kubeconfig') // optional:
kubeconfig as secret text
}
stages {
stage('Checkout') {
steps {
checkout scm
}
}
stage('Build Docker Image') {
steps {
sh "docker build -t ${IMAGE}:${TAG} ."
sh "docker tag ${IMAGE}:${TAG} ${IMAGE}:latest"
}
}
stage('Login & Push') {
steps {
sh """
 echo "${DOCKERHUB_CREDENTIALS_PSW}" | docker login -u "$
{DOCKERHUB_CREDENTIALS_USR}" --password-stdin
 docker push ${IMAGE}:${TAG}
 docker push ${IMAGE}:latest
 """
}
}
stage('Deploy to Kubernetes') {
steps {
// If using a kubeconfig credential, write it to disk and use
kubectl.
sh '''
 if [ -n "${KUBECONFIG_CREDENTIALS}" ]; then
echo "${KUBECONFIG_CREDENTIALS}" > kubeconfig
 export KUBECONFIG=$PWD/kubeconfig
 fi
 # Update the image in the deployment
 kubectl set image deployment/landing-page landing-page=$
{IMAGE}:latest --record || kubectl apply -f k8s/
 '''
}
}
}
post {
success {
echo "Pipeline finished successfully."
}
failure {
echo "Pipeline failed."
}
}
}
