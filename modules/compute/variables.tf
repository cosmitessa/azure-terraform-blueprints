variable "resource_group_name" {
    description = "Name of resource group"
    type        = string
}

variable "location" {
    description = "Azure region for the resources"
    type        = string
}

variable "service_plan_name" {
    description = "Name of the service plan"
    type        = string
}

variable "tags" {
    description = "Tags for the resources"
    type        = map(string)
}

variable "app_service_name" {
    description = "Name of the app service"
    type        = string
}

variable "linux_web_app_name" {
    description = "Name of the Linux web app"
    type        = string
}

variable "app_insights_name" {
    description = "Name of the Application Insights resource"
    type        = string
}

variable "log_analytics_workspace_id" {
    description = "ID of the Log Analytics workspace for Application Insights"
    type        = string
}