#Container App Environment for hosting Container Apps
resource "azurerm_container_app_environment" "ace" {
  name                = var.container_app_environment_name
  resource_group_name = var.resource_group_name
  location            = var.location
  log_analytics_workspace_id = var.log_analytics_workspace_id
  tags                = var.tags
}

#Container App with autoscaling based on Service Bus queue length and diagnostics enabled
resource "azurerm_container_app" "app" {
    name                = var.container_name
    resource_group_name = var.resource_group_name
    container_app_environment_id = azurerm_container_app_environment.ace.id
    tags                = var.tags
    revision_mode = "Single" # Set revision mode to Single to ensure only one active revision at a time

    identity {
        type = "UserAssigned"
        identity_ids = [var.identity_id]
    }

    template {
        container {
            name   = "helloworld"
            image  = "mcr.microsoft.com/azuredocs/containerapps-helloworld:latest"
            cpu    = 0.25
            memory = "0.5Gi"

            env {
                name  = "KEY_VAULT_URL"
                value = var.key_vault_url
            }
        }

        min_replicas = 0
        max_replicas = 5

        custom_scale_rule {
            name = "queue-based-autoscaling"
            custom_rule_type = "azure-servicebus"
            metadata = {
                queueName    = var.queue_name
                connection = var.service_bus_connection_string
                messageCount = "10"
      }
    }
  }
        }

resource "azurerm_monitor_diagnostic_setting" "app_diagnostics" {
    name               = var.monitoring_name
    target_resource_id = azurerm_container_app.app.id
    log_analytics_workspace_id = var.log_analytics_workspace_id

    enabled_log {
        category = "ContainerAppConsoleLogs"
    }

    enabled_log {
        category = "ContainerAppFileLogs"
        }
    
    }

#Container Registry to store container images (optional, can be used if you want to push custom images instead of using public ones)
resource "azurerm_container_registry" "acr" {
    name                = var.container_registry_name
    resource_group_name = var.resource_group_name
    location            = var.location
    sku                 = "Basic"
    admin_enabled       = true
    tags                = var.tags
}


