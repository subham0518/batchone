resource "azurerm_virtual_network" "subham" {
    for_each = var.child_vnet
  name                = each.value.vnet_name
  location            = each.value.vnet_location
  resource_group_name = each.value.vnet_rg
  address_space       = each.value.vnet_adress_space
}
