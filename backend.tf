terraform {
  backend "azurerm" {
    resource_group_name  = "rgname"
    storage_account_name = "saname"
    container_name       = "containername"
    key                  = "filesave"
  }
}