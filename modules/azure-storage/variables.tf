variable "resource_group_name" {
  type = string
}

variable "location" {
  type    = string
  default = "australiaeast"
}

variable "environment" {
  type    = string
  default = "dev"
}

variable "storage_account_name" {
  type = string
}
