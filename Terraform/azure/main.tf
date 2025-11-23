provider "azurerm" {
  features {}

  subscription_id = "d8984e63-24c6-4e4e-9a03-8afd494948c1"
}
resource "azurerm_resource_group" "rg" {
  name     = "rg-multicloud"
  location = "brazilsouth"
}
