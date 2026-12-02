terraform {
  required_version = ">= 1.5.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket         = "cloudpulse-tfstate-672027759360"
    key            = "prod/cloudpulse/terraform.tfstate"
    region         = "us-east-1"
    dynamodb_table = "cloudpulse-tflock"
    encrypt        = true
  }
}

provider "aws" {
  region = var.aws_region

  default_tags {
    tags = {
      Project     = "CloudPulse"
      ManagedBy   = "Terraform"
      Environment = var.environment
    }
  }
}