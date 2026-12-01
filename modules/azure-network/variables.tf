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

variable "vnet_cidr" {
  type    = string
  default = "10.2.0.0/16"
}