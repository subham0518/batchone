resource "azurerm_resource_group" "subham" {
    for_each = var.child_rg
  name     = each.value.rg_name
  location = each.value.rg_location
}
