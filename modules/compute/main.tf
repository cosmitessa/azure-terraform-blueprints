#App service plan for both app service and linux web app
resource "azurerm_service_plan" "service_plan" {
  name                = var.service_plan_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku_name = "Y1"
  os_type = "Linux"
  tags                = var.tags
}

#App service used for hosting a windows web app
resource "azurerm_app_service" "app_service" {
  name                = var.app_service_name
  location            = var.location
  resource_group_name = var.resource_group_name
  app_service_plan_id = azurerm_service_plan.service_plan.id
  tags                = var.tags

  site_config {
    always_on = true
  }

}

#Linux web app used for hosting a linux web app
resource "azurerm_linux_web_app" "linux_web_app" {
  name                = var.linux_web_app_name
  location            = var.location
  resource_group_name = var.resource_group_name
  service_plan_id = azurerm_service_plan.service_plan.id
  tags                = var.tags

  site_config {
    always_on = true
  }
}

#AppInsights for monitoring the app service and linux web app
resource "azurerm_application_insights" "app_insights" {
  name                = var.app_insights_name
  location            = var.location
  resource_group_name = var.resource_group_name
  application_type     = "web"
  workspace_id = var.log_analytics_workspace_id
  tags                = var.tags
}
