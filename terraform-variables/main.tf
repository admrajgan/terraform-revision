resource "azurerm_resource_group" "myRg" {
  name     = var.rg_name
  location = var.rg_location
}
