resource "azurerm_resource_group" "main" {
  name     = "rg-wordpress-dev"
  location = "francecentral"
}

module "network" {
  source = "./modules/network"

  resource_group_name = azurerm_resource_group.main.name
  location            = azurerm_resource_group.main.location
  vnet_name           = "vnet-wordpress-dev"
  vnet_address_space  = ["10.10.0.0/16"]
}

resource "random_string" "suffix" {
  length  = 6
  lower   = true
  upper   = false
  numeric = true
  special = false
}

resource "random_password" "mysql_password" {
  length           = 20
  special          = true
  override_special = "-_!"
  min_upper        = 1
  min_lower        = 1
  min_numeric      = 1
  min_special      = 1
}
module "keyvault" {
  source = "./modules/keyvault"

  resource_group_name  = azurerm_resource_group.main.name
  location             = azurerm_resource_group.main.location
  name                 = "kv-wp-dev-${random_string.suffix.result}"
  mysql_admin_password = random_password.mysql_password.result
}

module "database" {
  source = "./modules/database"

  resource_group_name    = azurerm_resource_group.main.name
  location               = azurerm_resource_group.main.location
  server_name            = "mysql-wp-dev-${random_string.suffix.result}"
  administrator_login    = "mysqladminun"
  administrator_password = random_password.mysql_password.result
  delegated_subnet_id    = module.network.subnet_ids["data"]
  virtual_network_id     = module.network.vnet_id
  sku_name               = "B_Standard_B1ms"
  mysql_version          = "8.0.21"
  storage_size_gb        = 20
}

module "compute" {
  source = "./modules/compute"

  resource_group_name  = azurerm_resource_group.main.name
  location             = azurerm_resource_group.main.location
  vm_name              = "vm-wp-dev"
  vm_size              = "Standard_D2s_v3"
  admin_username       = "wpadmin"
  admin_ssh_public_key = file("~/.ssh/wp_key.pub")
  subnet_id            = module.network.subnet_ids["web"]
  key_vault_id         = module.keyvault.key_vault_id
}