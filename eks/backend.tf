terraform {
  required_version = "~> 1.14.8"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.49.0"
    }
  }
  backend "s3" {
    bucket = "terra-testing1412"
    region = "us-east-1"
    key    = "labk8s.tfstate"
    #dynamodb_table = "Lock-Files"
    encrypt = true
  }
}

provider "aws" {
  region = var.aws-region
}
