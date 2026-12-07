output "vm_id" {
  description = "ID of the virtual machine."
  value       = azurerm_linux_virtual_machine.this.id
}

output "public_ip_address" {
  description = "Public IP address of the web server."
  value       = azurerm_public_ip.this.ip_address
}
