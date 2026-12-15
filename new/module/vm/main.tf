data "azurerm_subnet" "data-subnet" {
  for_each             = var.vm
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.resource_group
}

# data "azurerm_public_ip" "example" {
#   for_each = var.pip
#   name                = each.value.pip_name
#   resource_group_name = each.value.resource_group
# }

resource "azurerm_network_interface" "nic" {
  for_each            = var.vm
  name                = each.value.nic-name
  location            = each.value.location
  resource_group_name = each.value.resource_group

  ip_configuration {
    name                          = "testconfiguration1"
    subnet_id                     = data.azurerm_subnet.data-subnet[each.key].id
    private_ip_address_allocation = "Dynamic"
  }
}

resource "azurerm_virtual_machine" "main" {
  for_each              = var.vm
  name                  = each.value.vm_name
  location              = each.value.location
  resource_group_name   = each.value.resource_group
  network_interface_ids = [azurerm_network_interface.nic[each.key].id]
  vm_size               = each.value.vm_size

  storage_image_reference {
    publisher = "Canonical"
    offer     = "0001-com-ubuntu-server-jammy"
    sku       = "22_04-lts"
    version   = "latest"
  }
  storage_os_disk {
    name              = "myosdisk1"
    caching           = "ReadWrite"
    create_option     = "FromImage"
    managed_disk_type = "Standard_LRS"
  }
  os_profile {
    computer_name  = "hostname"
    admin_username = each.value.admin_username
    admin_password = each.value.admin_password
  }
  os_profile_linux_config {
    disable_password_authentication = false
  }

}
