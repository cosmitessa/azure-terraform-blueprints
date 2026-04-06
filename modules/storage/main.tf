#Storage Account
resource "azurerm_storage_account" "sa" {
    name                     = var.storage_account_name
    resource_group_name      = var.resource_group_name
    location                 = var.location
    account_tier             = "Standard"
    account_replication_type = "LRS"
    tags = var.tags
}

#Storage Container
resource "azurerm_storage_container" "sc" {
    name                  = var.storage_container_name
    storage_account_id = azurerm_storage_account.sa.id
    container_access_type = "private"

}

#Monitoring for Storage Account
resource "azurerm_monitor_diagnostic_setting" "diagnostic_setting" {
    name = var.monitoring_name
    target_resource_id = azurerm_storage_account.sa.id
    log_analytics_workspace_id = var.log_analytics_workspace_id

    enabled_log {
            category = ["StorageRead", "StorageWrite", "StorageDelete"]
        }

    
    enabled_metric {
        category = "AllMetrics"
        }
}