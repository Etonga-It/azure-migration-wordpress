variable "resource_group_name" {
  description = "Name of the resource group where the database resources are created."
  type        = string
}

variable "location" {
  description = "Azure region of the database (for example francecentral)."
  type        = string
}

variable "server_name" {
  description = "Name of the MySQL flexible server, unique across Azure."
  type        = string
}

variable "administrator_login" {
  description = "Administrator login of the MySQL server."
  type        = string
}

variable "administrator_password" {
  description = "Administrator password of the MySQL server."
  type        = string
  sensitive   = true
}

variable "delegated_subnet_id" {
  description = "ID of the subnet delegated to MySQL flexible servers (snet-data)."
  type        = string
}

variable "virtual_network_id" {
  description = "ID of the virtual network linked to the private DNS zone."
  type        = string
}

variable "sku_name" {
  description = "SKU of the server, for example B_Standard_B1ms."
  type        = string
}

variable "mysql_version" {
  description = "MySQL version of the server."
  type        = string
}

variable "storage_size_gb" {
  description = "Storage size in GB."
  type        = number
}

variable "tags" {
  description = "Tags applied to every resource created by this module."
  type        = map(string)
  default     = {}
}