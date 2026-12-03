resource "azurerm_public_ip" "subham" {
    for_each = var.child_pip
  name                = each.value.pip_name
  resource_group_name = each.value.pip_rg
  location            = each.value.pip_location
  allocation_method   = each.value.pip_allocation_method

  tags = each.value.tag
}
