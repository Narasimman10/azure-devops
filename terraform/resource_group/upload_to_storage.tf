#data "azurerm_resource_group" "rg2" {
#     name = "TF-RG-dev"    
#}

data "azurerm_storage_account" "storage" {
    name = "simmastorage24"
    resource_group_name = data.azurerm_resource_group.rg2.name
}

resource "azurerm_storage_container" "uploads" {
    name = "uploads"
    storage_account_name = data.azurerm_storage_account.storage.name
    container_access_type = "private"
}

resource "azurerm_storage_blob" "file1" {
    name = "files/vnet_create.json"
    storage_account_name = data.azurerm_storage_account.storage.name
    storage_container_name = azurerm_storage_container.uploads.name
    type = "Block"
    source = "${path.module}/files/vnet_create.json"
    }