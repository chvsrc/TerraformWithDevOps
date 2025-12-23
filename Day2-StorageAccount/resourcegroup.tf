# Create Resource Group
resource "azurerm_resource_group" "tformResourceGroup2" {
  location = "canadacentral"
  name     = "FK-RG-DAY2"
  tags = {
    environment       = "Dev"
    resourceGroupType = "FK"
  }
}
