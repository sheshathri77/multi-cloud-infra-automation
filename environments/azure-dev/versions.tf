terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 4.0"
    }
  }

  backend "s3" {
    bucket       = "multi-cloud-infra-tfstate-126052243093-ap-southeast-2"
    key          = "azure-dev/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}

provider "azurerm" {
  features {}
  subscription_id                 = "90027452-da19-475d-b077-6afad13c85ed"
  resource_provider_registrations = "none"
}
