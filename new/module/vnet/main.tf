resource "azurerm_virtual_network" "vnet2" {
  for_each            = var.vnet
  name                = each.value.vnet_name
  resource_group_name = each.value.resource_group
  location            = each.value.location
  address_space       = each.value.address_space

}
