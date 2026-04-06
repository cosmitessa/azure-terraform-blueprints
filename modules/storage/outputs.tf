output "storage_account_id" {
    description = "ID of the Storage Account"
    value       = azurerm_storage_account.sa.id
}

output "storage_container_id" {
    description = "ID of the Storage Container"
    value       = azurerm_storage_container.sc.id
}

