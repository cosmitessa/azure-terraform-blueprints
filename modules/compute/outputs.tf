output "app_service_id" {
    description = "ID of the app service"
    value       = azurerm_app_service.app_service.id
    }

output "linux_web_app_id" {
    description = "ID of the Linux web app" 
    value = azurerm_linux_web_app.linux_web_app.id
}