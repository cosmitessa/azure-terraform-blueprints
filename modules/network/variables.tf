variable "vnet_name" {
    description = "Name of virtual network"
    type = string
}

variable "location" {
    description = "Location of the resource group"
    type = string
}

variable "resource_group_name" {
    description = "Name of the resource group"
    type = string
}

variable "address_space" {
    description = "Address space for the virtual network"
    type = string
}

variable "tags" {
    description = "Tags to be applied to the virtual network"
    type = map(string)
}

variable "subnet_name" {
    description = "Name of the subnet"
    type = string
}

variable "nsg_name" {
    description = "Name of the network security group"
    type = string
}

variable "public_ip_name" {
    description = "Name of the public IP address"
    type = string
}

variable "route_table_name" {
    description = "Name of the route table"
    type = string
}

variable "route_name" {
    description = "Name of the route"
    type = string
}

variable "next_hop_type" {
    description = "Next hop type for the route"
    type = string
}

variable "address_prefix" {
    description = "Address prefix for the route"
    type = string
}

variable "nat_gateway_name" {
    description = "Name of the NAT gateway"
    type = string
}

variable "monitoring_name" {
    description = "Name of the monitoring resource"
    type = string
}

variable "log_analytics_workspace_id" {
    description = "ID of the Log Analytics workspace"
    type = string
}