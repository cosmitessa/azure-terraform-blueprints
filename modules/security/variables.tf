variable "akv_name" {
    description = "Name of the Key Vault"
    type        = string
}

variable "location" {
    description = "Location of the Key Vault"
    type        = string
}

variable "resource_group_name" {
    description = "Name of the Resource Group"
    type        = string
}

variable "tenant_id" {
    description = "Tenant ID for the Key Vault"
    type        = string
}

variable "uai_name" {
    description = "Name of the User Assigned Identity"
    type        = string
}

variable "monitoring_name" {
    description = "Name of the monitoring resource"
    type = string
}

variable "log_analytics_workspace_id" {
    description = "ID of the Log Analytics workspace"
    type = string
}