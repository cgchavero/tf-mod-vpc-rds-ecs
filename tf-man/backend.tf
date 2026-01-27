# Store the Terraform state file in S3
terraform {
  backend "s3" {
    bucket = "tf-state-modules-vpc-ecs"
    key = "tf-man.tfstate"
    region = "us-east-2"
    profile = "default"
  }
}