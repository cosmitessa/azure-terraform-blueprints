#Key Vault
resource "azurerm_key_vault" "akv" {
    name = var.akv_name
    location = var.location
    resource_group_name = var.resource_group_name
    tenant_id = var.tenant_id
    sku_name = "standard"
    soft_delete_retention_days = 7
    purge_protection_enabled = true #Enable purge protection to prevent accidental deletion of the Key Vault

    access_policy {
        tenant_id = var.tenant_id
        object_id = azurerm_user_assigned_identity.uai.object_id

        key_permissions = [
            "get",
            "list",
            "create",
            "update",
            "delete",
            "backup",
            "restore",
            "recover"
        ]

        secret_permissions = [
            "get",
            "list",
            "set",
            "delete",
            "backup",
            "restore",
            "recover"
        ]

        certificate_permissions = [
            "get",
            "list",
            "create",
            "update",
            "delete",
            "backup",
            "restore",
            "recover"
        ]
    } 
}

#User Assigned Identity
resource "azurerm_user_assigned_identity" "uai" {
    name = var.uai_name
    location = var.location
    resource_group_name = var.resource_group_name
}

#Role Assignment for User Assigned Identity to access Key Vault
resource "azurerm_role_assignment" "uai_role_assignment" {
    scope = azurerm_key_vault.akv.id
    role_definition_name = "Key Vault Secrets User"
    principal_id = azurerm_user_assigned_identity.uai.principal_id
}

#Monitoring for Virtual Network to capture NSG flow logs and metrics
resource "azurerm_monitor_diagnostic_setting" "diagnostic_setting" {
    name = var.monitoring_name
    target_resource_id = azurerm_key_vault.akv.id
    log_analytics_workspace_id = var.log_analytics_workspace_id

    enabled_log {
    category = "AuditEvent"
  }

  enabled_metric {
    category = "AllMetrics"
  }
     
}
