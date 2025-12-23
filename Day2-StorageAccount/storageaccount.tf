resource "azurerm_storage_account" "tformStorageAccount2" {
  name                     = "fkteraformstorageacc148"
  resource_group_name      = azurerm_resource_group.tformResourceGroup2.name
  location                 = azurerm_resource_group.tformResourceGroup2.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
  blob_properties {
    versioning_enabled = true
  }
}

resource "azurerm_storage_container" "tformStorageContainer2" {
  name               = "fk-teraform-storage-container"
  storage_account_id = azurerm_storage_account.tformStorageAccount2.id
}