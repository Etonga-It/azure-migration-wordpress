output "server_name" {
  description = "nom du server"
  value       = azurerm_mysql_flexible_server.this.name
}

output "server_fqdn" {
  description = "Fully qualified domain name of the MySQL flexible server.(addresse complete du server)"
  value       = azurerm_mysql_flexible_server.this.fqdn
}
