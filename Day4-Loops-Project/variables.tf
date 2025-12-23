variable "location" {
  type        = string
  description = "Location"
  default     = "canadacentral"
}

variable "environments" {
  type        = map(string)
  description = "All environments"
  default = {
    "dev" = "Standard_D2als_v6"
    "qa"  = "Standard_D2als_v6"
    # "qa"   = "Standard_B1s"
    "prod" = "Standard_D2als_v6"
    # "prod" = "Standard_B2s"
  }
}

variable "adminUserName" {
  type        = string
  description = "VM's username"
  default     = "azureuser"
}

variable "adminPassword" {
  type        = string
  description = "VM's password"
  default     = "Password@12345"
}
