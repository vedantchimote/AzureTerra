output "website_url" {
  description = "Primary endpoint URL for the static website"
  value       = azurerm_storage_account.website.primary_web_endpoint
}

output "storage_account_name" {
  description = "Name of the storage account"
  value       = azurerm_storage_account.website.name
}

output "resource_group_name" {
  description = "Name of the resource group"
  value       = azurerm_resource_group.main.name
}

output "primary_web_host" {
  description = "Primary web host for the static website"
  value       = azurerm_storage_account.website.primary_web_host
}

output "location" {
  description = "Azure region where resources are deployed"
  value       = azurerm_resource_group.main.location
}
