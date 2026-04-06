variable "resource_group_name" {
    description = "Name of resource group"
    type        = string
}

variable "location" {
    description = "Azure region for the resources"
    type        = string
}

variable "tags" {
    description = "Tags for the resources"
    type        = map(string)
}

variable "monitoring_name" {
    description = "Name of the monitoring resource"
    type = string
}

variable "log_analytics_workspace_id" {
    description = "ID of the Log Analytics workspace for Application Insights"
    type        = string
}

variable "container_app_environment_name" {
    description = "Name of the Container App Environment"
    type        = string
}

variable "container_name" {
    description = "Name of the Container App"
    type        = string
}

variable "identity_id" {
    description = "User Assigned Managed Identity ID for the Container App"
    type        = string
    sensitive = true
}

variable "key_vault_url" {
    description = "URL of the Key Vault to access secrets"
    type        = string
}

variable "queue_name" {
    description = "Name of the Service Bus queue for autoscaling"
    type        = string
}

variable "service_bus_connection_string" {
    description = "Connection string for the Service Bus namespace"
    type        = string
    sensitive   = true
}

variable "container_registry_name" {
    description = "Name of the Azure Container Registry"
    type        = string
}