pipeline {
    agent any
    options {
        timestamps()
        disableConcurrentBuilds()
        skipDefaultCheckout(true)
    }
    environment {
        AWS_CREDENTIALS = credentials('aws-credentials')
        AWS_ACCESS_KEY_ID = "${AWS_CREDENTIALS_USR}"
        AWS_SECRET_ACCESS_KEY = "${AWS_CREDENTIALS_PSW}"
    }
    stages {
        stage ("Code") {
            steps {
                checkout scm
            }
        }
        stage("Terraform Init") {
            steps {
                dir ('terraform') {
                bat "terraform init -input=false"
              }
            }
        }
        stage("Terraform Validate") {
            steps {
                dir("terraform") {
                bat "terraform validate"
              }
            }
        }
        stage("Terraform plan") {
            steps {
                dir('terraform') {
                bat "terraform plan  -input=false -out=tfplan"
                }
            }
        }
        stage("Manual Approval"){
            steps {
                input message: "Do you want to approve the instance creation ?",
                ok: "Approve"
            }
        }
        stage("Terraform apply") {
            steps {
                dir('terraform') {
                bat "terraform apply -input=false tfplan"
                }
            }
        }

    }
}