
output "resource_group_name" {
  description = "Name of the Azure resource group"
  value       = azurerm_resource_group.rg.name
}

output "jumpbox_public_ip" {
  description = "Public IP address of the Windows jump box"
  value       = azurerm_public_ip.jumpbox_public_ip.ip_address
}

output "ubuntu_private_ip" {
  description = "Private IP address of the Ubuntu server"
  value       = azurerm_network_interface.private_nic.private_ip_address
}
