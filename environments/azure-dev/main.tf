module "azure_network" {
  source = "../../modules/azure-network"

  resource_group_name = var.resource_group_name
  location            = var.location
  environment         = var.environment
  vnet_cidr           = "10.2.0.0/16"
}

module "azure_storage" {
  source = "../../modules/azure-storage"

  resource_group_name  = var.resource_group_name
  location             = var.location
  environment          = var.environment
  storage_account_name = var.storage_account_name
}
