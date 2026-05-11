resource "azurerm_virtual_network" "vnet-dev" {
  name                = "${var.prefix}-vnet"
  resource_group_name = data.azurerm_resource_group.rg.name
  location            = data.azurerm_resource_group.rg.location
  address_space       = ["10.30.0.0/16"]

  subnet {
    name           = "${var.prefix}-subnet1"
    address_prefix = "10.30.1.0/24"
  }

  subnet {
    name           = "${var.prefix}-subnet2"
    address_prefix = "10.30.3.0/24"
  }

  tags = {
    environment = var.prefix
  }
}