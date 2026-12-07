variable "resource_group_name" {
  description = "Name of the resource group where the VM resources are created."
  type        = string
}

variable "location" {
  description = "Azure region of the VM (for example francecentral)."
  type        = string
}

variable "vm_name" {
  description = "Name of the virtual machine."
  type        = string
}

variable "vm_size" {
  description = "Size of the virtual machine, for example Standard_D2s_v3."
  type        = string
}

variable "admin_username" {
  description = "Administrator username of the VM."
  type        = string
}

variable "admin_ssh_public_key" {
  description = "Public SSH key (content of the .pub file) authorized to connect to the VM."
  type        = string
}

variable "subnet_id" {
  description = "ID of the subnet where the VM network interface is attached (snet-web)."
  type        = string
}

variable "key_vault_id" {
  description = "ID of the key vault the VM identity is allowed to read secrets from."
  type        = string
}

variable "tags" {
  description = "Tags applied to every resource created by this module."
  type        = map(string)
  default     = {}
}