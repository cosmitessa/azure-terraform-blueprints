#Virtual Network
resource "azurerm_virtual_network" "vnet" {
    name = var.vnet_name
    location = var.location
    resource_group_name = var.resource_group_name
    address_space = [var.address_space]
    tags = var.tags
  
}

#Subnet
resource "azurerm_subnet" "subnet" {
    name = var.subnet_name
    resource_group_name = var.resource_group_name
    virtual_network_name = azurerm_virtual_network.vnet.name
    address_prefixes = cidrsubnets(var.address_space, 8, 0) #8 is the number of bits to add to the address space for the subnet, and 0 is the index of the subnet.

    # delegation means that we are delegating the management of this subnet to a specific service, in this case, Azure Container Apps.
    delegation {
      name = "containerapps-delegation"
      
      service_delegation { # This delegation allows Azure Container Apps to manage the subnet and deploy container apps into it
      name    = "Microsoft.App/environments"
      actions = ["Microsoft.Network/virtualNetworks/subnets/join/action"]
        }
    }
}

#Network Security Group
resource "azurerm_network_security_group" "nsg" {
    name = var.nsg_name
    location = var.location
    resource_group_name = var.resource_group_name
    tags = var.tags
    
    dynamic "security_rule" {
        for_each = local.rules
        content {
        name = security_rule.key
        priority = security_rule.value.priority
        direction = security_rule.value.direction
        access = security_rule.value.access
        protocol = security_rule.value.protocol
        source_port_range = security_rule.value.source_port_range
        destination_port_range = security_rule.value.destination_port_range
        source_address_prefix = security_rule.value.source_address_prefix
        destination_address_prefix = security_rule.value.destination_address_prefix
        }
    }
}

#Associate NSG with Subnet
resource "azurerm_subnet_network_security_group_association" "subnet_nsg_association" {
    subnet_id = azurerm_subnet.subnet.id
    network_security_group_id = azurerm_network_security_group.nsg.id
}

#Public IP Address
resource "azurerm_public_ip" "public_ip" {
    name = var.public_ip_name
    location = var.location
    resource_group_name = var.resource_group_name
    allocation_method = "Static"
    sku = "Standard"
    tags = var.tags
}

#Route Table
resource "azurerm_route_table" "route_table" {
    name = var.route_table_name
    location = var.location
    resource_group_name = var.resource_group_name
    tags = var.tags

    route {
        name = var.route_name
        next_hop_type = var.next_hop_type
        address_prefix = var.address_prefix
    }
}

#Associate Route Table with Subnet
resource "azurerm_subnet_route_table_association" "subnet_route_table_association" {
    subnet_id = azurerm_subnet.subnet.id
    route_table_id = azurerm_route_table.route_table.id
}

#NAT Gateway
resource "azurerm_nat_gateway" "nat_gateway" {
    name = var.nat_gateway_name
    location = var.location
    resource_group_name = var.resource_group_name
    sku_name = "Standard"
    tags = var.tags
}

#Associate NAT Gateway with Subnet
resource "azurerm_subnet_nat_gateway_association" "subnet_nat_gateway_association" {
    subnet_id = azurerm_subnet.subnet.id
    nat_gateway_id = azurerm_nat_gateway.nat_gateway.id
}

#Asscociate Public IP with NAT Gateway
resource "azurerm_nat_gateway_public_ip_association" "nat_gateway_public_ip_association" {
    nat_gateway_id = azurerm_nat_gateway.nat_gateway.id
    public_ip_address_id = azurerm_public_ip.public_ip.id
}

#Monitoring for Virtual Network to capture NSG flow logs and metrics
resource "azurerm_monitor_diagnostic_setting" "diagnostic_setting" {
    name = var.monitoring_name
    target_resource_id = azurerm_virtual_network.vnet.id
    log_analytics_workspace_id = var.log_analytics_workspace_id

     dynamic enabled_log {
        for_each = local.rules
        content {
            category = enabled_log.value
        }
    }
        enabled_metric {
        category = "AllMetrics"
        }
}