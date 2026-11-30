
terraform {
  required_version = ">= 1.5.0, < 2.0.0"

  backend "s3" {
    bucket       = "multi-cloud-infra-tfstate-126052243093-ap-southeast-2"
    key          = "test/terraform.tfstate"
    region       = "ap-southeast-2"
    encrypt      = true
    use_lockfile = true
  }
}
