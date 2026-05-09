# Azure provider
#terraform {
#    required_providers {
#        azurerm = {
#            source = "hashicorp/azurerm"
#            version = "3.0.0"
#        }
#    } 
#}

# configure Microfist Azure Resource provider
#provider "azurerm" {
#    features {}
#}

# Use Existing resource group

data "azurerm_resource_group" "rg2" {
    name = "TF-RG-dev"
}

# Resources

resource "azurerm_virtual_network" "vnet" {
    name = "terraformvnet"
    location = data.azurerm_resource_group.rg2.location
    resource_group_name = data.azurerm_resource_group.rg2.name
    address_space = ["10.20.0.0/16"] 

subnet {
    name = "subnet-a"
    address_prefix = "10.20.1.0/24"
}

subnet {
    name = "subnet-b"
    address_prefix = "10.20.2.0/24"
}

tags = {
    environment = "development"
}
}
