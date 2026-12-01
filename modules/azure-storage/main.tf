resource "azurerm_storage_account" "main" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  min_tls_version                 = "TLS1_2"
  allow_nested_items_to_be_public = false

  tags = {
    Environment = var.environment
    Project     = "multi-cloud-infra-automation"
  }
}

resource "azurerm_storage_container" "main" {
  name                  = "multicloud-data"
  storage_account_id    = azurerm_storage_account.main.id
  container_access_type = "private"
}