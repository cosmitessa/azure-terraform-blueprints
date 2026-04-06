output "virtual_network_name" {
    description = "Name of virtual network"
    value = azurerm_virtual_network.vnet.name
}

output "subnet_name" {
    description = "Name of subnet"
    value = azurerm_subnet.subnet.name
}

output "network_security_group_name" {
    description = "Name of network security group"
    value = azurerm_network_security_group.nsg.name
}

output "virtual_network_id" {
    description = "ID of virtual network"
    value = azurerm_virtual_network.vnet.id
}

output "subnet_id" {
    description = "ID of subnet"
    value = azurerm_subnet.subnet.id
}

output "network_security_group_id" {
    description = "ID of network security group"
    value = azurerm_network_security_group.nsg.id
}