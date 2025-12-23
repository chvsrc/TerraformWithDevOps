# Create Resource Group
resource "azurerm_resource_group" "tformResourceGroup3" {
  location = var.location
  name     = var.resourceGroup
}

resource "azurerm_service_plan" "tformServicePlan3" {
  name                = var.appServicePlan
  resource_group_name = azurerm_resource_group.tformResourceGroup3.name
  location            = azurerm_resource_group.tformResourceGroup3.location
  os_type             = "Linux"
  sku_name            = "B1"
}

resource "azurerm_linux_web_app" "tformLinuxWebApp3" {
  name                = var.webApp
  resource_group_name = azurerm_resource_group.tformResourceGroup3.name
  location            = azurerm_resource_group.tformResourceGroup3.location
  service_plan_id     = azurerm_service_plan.tformServicePlan3.id
  site_config {
    always_on = false
  }
}
