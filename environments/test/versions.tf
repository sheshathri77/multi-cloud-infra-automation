
terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 5.0"
    }
  }

  backend "s3" {
    bucket       = "multi-cloud-infra-tfstate-126052243093-ap-southeast-2"
    key          = "test/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "aws" {
  region = "ap-southeast-2"

  default_tags {
    tags = {
      Project     = "multi-cloud-infra-automation"
      Environment = "test"
      ManagedBy   = "Terraform"
    }
  }
}
