module "resource_group" {
  source      = "../../Modules/azurerm_resource_group"
  rg_name     = var.rg_name
  rg_location = var.rg_location
}

module "virtual_network" {
  source        = "../../Modules/azurerm_virtual_network"
  vnet_name     = var.vnet_name
  vnet_location = var.vnet_location
  subnet_name   = var.subnet_name
  rg_name       = var.rg_name
  address_space = var.address_space
  address_prefixes = var.address_prefixes
}

