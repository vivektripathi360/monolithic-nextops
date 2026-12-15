resource "azurerm_resource_group" "rg" {
  for_each = var.resource_group
  name     = each.value.resource_group
  location = each.value.location
}
