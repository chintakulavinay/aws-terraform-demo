pipeline {
    agent any

    stages {
        stage('Deploy') {
            steps {
                withCredentials([
                    [$class: 'AmazonWebServicesCredentialsBinding',
                     credentialsId: 'aws-terraform']
                ]) {

                    bat 'terraform init -reconfigure'
                    bat 'terraform plan'
                    bat 'terraform apply -auto-approve'
                }
            }
        }
    }
}