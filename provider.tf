terraform {
  required_providers {
    aws = {
        source = "hashicorp/aws"
        version = "5.84.0"
    }
  }
  backend "s3" {
    bucket         = "expense-project-ec2"
    region         = "us-east-1"
    key            = "Project-expense-ec2"
    dynamodb_table = "expense-project-ec2"
  }
}

provider "aws" {
    region = "us-east-1"
}