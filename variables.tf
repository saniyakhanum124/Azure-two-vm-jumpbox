
variable "location" {
  description = "Azure region for the resources"
  type        = string
  default     = "Central India"
}

variable "resource_group_name" {
  description = "Name of the Azure resource group"
  type        = string
  default     = "rg-two-vm-jumpbox"
}

variable "admin_source_ip" {
  description = "Public IPv4 address allowed to access RDP"
  type        = string

  validation {
    condition     = can(cidrhost(var.admin_source_ip, 0))
    error_message = "Enter a valid IPv4 CIDR address ending in /32."
  }
}

variable "admin_username" {
  description = "Windows VM administrator username"
  type        = string
  default     = "azureuser"
}

variable "admin_password" {
  description = "Windows VM administrator password"
  type        = string
  sensitive   = true
}


variable "windows_vm_size" {
  description = "VM size for the Windows jump box"
  type        = string
  default     = "Standard_B2ats_v2"
}

variable "linux_vm_size" {
  description = "VM size for the private Ubuntu server"
  type        = string
  default     = "Standard_B2ats_v2"
}
