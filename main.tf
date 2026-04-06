data "azurerm_resource_group" "rg" {
  name = "rgname" #name of the resource group named
}

data "azurerm_client_config" "current" {

} #can get the current client configuration, such as subscription ID, tenant ID, and client ID

# sample way of defining a module, in this case, the network module. The source is the path to the module, and the variables can be passed to the module as needed. 
# In this case, we are passing the resource group name and location to the network module.
# module "network" {
#   source = "./modules/network"

#   #resource_group_name = data.azurerm_resource_group.rg.name
#   #location            = data.azurerm_resource_group.rg.location
# }