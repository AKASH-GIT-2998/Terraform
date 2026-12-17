terraform {
  required_version = "~> 1.7"
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }

    random = {
      source  = "hashicorp/random"
      version = "~> 3.0"
    }
  }
  backend "s3" {
    bucket = "terraform-state-bucket-17"
    key    = "01-backends/state.tfstate"
    region = "ap-southeast-1"
  }
}

provider "aws" {
  region = "eu-west-1"
}