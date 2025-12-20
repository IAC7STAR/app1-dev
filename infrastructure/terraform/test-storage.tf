resource "azurerm_resource_group" "app1_dev" {
  name     = "rg-app1-dev"
  location = var.location
}

resource "azurerm_storage_account" "test" {
  name                     = "${var.prefix}teststorage"
  resource_group_name      = azurerm_resource_group.app1_dev.name
  location                 = azurerm_resource_group.app1_dev.location
  account_tier             = "Standard"
  account_replication_type = "LRS"
}