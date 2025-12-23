resource "azurerm_resource_group" "tformResourceGroup4" {
  for_each = var.environments
  name     = "FK-RG-DAY4-${upper(each.key)}"
  location = var.location
}

resource "azurerm_virtual_network" "tformVirtualNetwork4" {
  for_each            = var.environments
  name                = "vNet-${each.key}"
  resource_group_name = azurerm_resource_group.tformResourceGroup4[each.key].name
  location            = azurerm_resource_group.tformResourceGroup4[each.key].location
  address_space       = ["10.${each.key == "dev" ? 1 : each.key == "qa" ? 2 : 3}.0.0/16"]
}

resource "azurerm_subnet" "tformSubnet4" {
  for_each             = var.environments
  name                 = "subnet-${each.key}"
  address_prefixes     = ["10.${each.key == "dev" ? 1 : each.key == "qa" ? 2 : 3}.1.0/24"]
  resource_group_name  = azurerm_resource_group.tformResourceGroup4[each.key].name
  virtual_network_name = azurerm_virtual_network.tformVirtualNetwork4[each.key].name
}

resource "azurerm_public_ip" "tformPublicIp4" {
  for_each            = var.environments
  name                = "public-ip-${each.key}"
  resource_group_name = azurerm_resource_group.tformResourceGroup4[each.key].name
  location            = azurerm_resource_group.tformResourceGroup4[each.key].location
  allocation_method   = "Static"
}

resource "azurerm_network_interface" "tformNetworkInterface4" {
  for_each            = var.environments
  name                = "nic-${each.key}"
  resource_group_name = azurerm_resource_group.tformResourceGroup4[each.key].name
  location            = azurerm_resource_group.tformResourceGroup4[each.key].location
  ip_configuration {
    name                          = "ipconfig-${each.key}"
    subnet_id                     = azurerm_subnet.tformSubnet4[each.key].id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.tformPublicIp4[each.key].id
  }

}

resource "azurerm_linux_virtual_machine" "tformLinuxVm4" {
  for_each                        = var.environments
  name                            = "vm-${each.key}"
  resource_group_name             = azurerm_resource_group.tformResourceGroup4[each.key].name
  location                        = azurerm_resource_group.tformResourceGroup4[each.key].location
  size                            = each.value
  admin_username                  = var.adminUserName
  admin_password                  = var.adminPassword
  disable_password_authentication = false
  source_image_reference {
    publisher = "Canonical"
    offer     = "ubuntu-24_04-lts"
    sku       = "server"
    version   = "latest"
  }
  network_interface_ids = [
    azurerm_network_interface.tformNetworkInterface4[each.key].id
  ]
  os_disk {
    name                 = "osdisk-${each.key}"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }
}