terraform {
  backend "s3" {
    bucket         = "banking-terraform-state-prod"
    key            = "prod/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-lock-prod"
    encrypt        = true
  }
}