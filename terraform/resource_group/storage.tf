resource azurerm_storage_account "storage" {
    name = "simmastorage24"
    resource_group_name = data.azurerm_resource_group.rg2.name
    location = data.azurerm_resource_group.rg2.location
    account_tier = "Standard"
    account_replication_type = "GRS"
    tags = {
        environment = "development"
    }
}

