output "azure_vnet_id" {
  description = "Azure Virtual Network ID"
  value       = module.azure_network.vnet_id
}

output "azure_vnet_name" {
  description = "Azure Virtual Network name"
  value       = module.azure_network.vnet_name
}

output "azure_public_subnet_id" {
  description = "Azure public subnet ID"
  value       = module.azure_network.public_subnet_id
}

output "azure_private_subnet_id" {
  description = "Azure private subnet ID"
  value       = module.azure_network.private_subnet_id
}

output "azure_storage_account_name" {
  description = "Azure storage account name"
  value       = module.azure_storage.storage_account_name
}

output "azure_storage_container_name" {
  description = "Azure storage container name"
  value       = module.azure_storage.container_name
}