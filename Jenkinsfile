pipeline {
    agent any

    stages {
        stage('Deploy') {
            steps {
                withCredentials([
                    [$class: 'AmazonWebServicesCredentialsBinding',
                     credentialsId: 'aws-terraform']
                ]) {

                    bat 'terraform init -reconfigure -migrate-state -force-copy'
                    bat 'terraform plan'
                    bat 'terraform apply -auto-approve'
                }
            }
        }
    }
}