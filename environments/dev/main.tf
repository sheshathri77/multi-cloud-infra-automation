
# --------------------------------------------------
# Dev Environment Marker
# --------------------------------------------------

resource "terraform_data" "environment_marker" {
  input = var.environment
}

# --------------------------------------------------
# AWS Networking Module
# --------------------------------------------------

module "aws_network" {
  source = "../../modules/aws-network"

  environment = var.environment
  vpc_cidr    = "10.0.0.0/16"

  availability_zones = [
    "ap-southeast-2a",
    "ap-southeast-2b"
  ]

  public_subnet_cidrs = [
    "10.0.0.0/20",
    "10.0.16.0/20"
  ]

  private_subnet_cidrs = [
    "10.0.32.0/20",
    "10.0.48.0/20"
  ]

  tags = {
    Project = "multi-cloud-infra-automation"
  }
}
