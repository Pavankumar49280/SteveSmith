terraform {
  backend "s3" {
    bucket       = "pavan-devops-2027"
    region       = "us-east-2"
    key          = "pavan/terraform.tfstate"
    use_lockfile = true
  }
}