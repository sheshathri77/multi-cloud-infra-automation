variable "resource_group_name" {
  description = "Azure resource group name"
  type        = string
  default     = "rg-multicloud-dev"
}

variable "location" {
  description = "Azure deployment region"
  type        = string
  default     = "australiaeast"
}

variable "environment" {
  description = "Environment name"
  type        = string
  default     = "dev"
}

variable "storage_account_name" {
  description = "Globally unique Azure storage account name"
  type        = string
  default     = "multiclouddevstorage2026"
}
