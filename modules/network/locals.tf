locals {
    rules = { 
        "allow_https_traffic" = {
            priority = 100
            direction = "Inbound"
            access = "Allow"
            protocol = "Tcp"
            source_port_range = "*"
            destination_port_range = "443"
            source_address_prefix = "*"
            destination_address_prefix = "*"
        }

        "deny_all_internet_traffic" = {
            priority = 4096
            direction = "Inbound"
            access = "Deny"
            protocol = "*"
            source_port_range = "*"
            destination_port_range = "*"
            source_address_prefix = "Internet"
            destination_address_prefix = "*"
        }
    }

    enabled_logs_categories = ["NetworkSecurityGroupEvent", "NetworkSecurityGroupRuleCounter", "NetworkSecurityGroupFlowEvent"]
    
}