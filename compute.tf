
# 1. Windows jump box
resource "azurerm_windows_virtual_machine" "jumpbox" {
  name                = "win-jumpbox"
  computer_name       = "win-jumpbox"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  size                = var.windows_vm_size
  admin_username      = var.admin_username
  admin_password      = var.admin_password

  network_interface_ids = [
    azurerm_network_interface.jumpbox_nic.id
  ]

  os_disk {
    name                 = "disk-jumpbox-os"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "MicrosoftWindowsServer"
    offer     = "WindowsServer"
    sku       = "2022-datacenter-azure-edition"
    version   = "latest"
  }
}

# 2. Private Ubuntu server
resource "azurerm_linux_virtual_machine" "private_vm" {
  name                = "linux-private"
  resource_group_name = azurerm_resource_group.rg.name
  location            = var.location
  size                = var.linux_vm_size
  admin_username      = "azureuser"

  network_interface_ids = [
    azurerm_network_interface.private_nic.id
  ]

  admin_password                  = var.admin_password
  disable_password_authentication = false

  os_disk {
    name                 = "disk-private-os"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  source_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts-gen2"
    version   = "latest"
  }
}
