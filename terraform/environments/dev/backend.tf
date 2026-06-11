terraform {
  backend "s3" {
    bucket         = "aws-platform-prod-tf-state"
    key            = "dev/networking/terraform.tfstate"
    region         = "ap-south-1"
    dynamodb_table = "terraform-state-lock"
    encrypt        = true
  }
}