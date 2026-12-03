resource "azurerm_network_interface" "subham" {
  for_each            = var.child_nic
  name                = each.value.nic_name
  location            = each.value.nic_location
  resource_group_name = each.value.nic_rg

  dynamic "ip_configuration" {
    for_each = each.value.x
    content {
      name                          = ip_configuration.value.name
      subnet_id                     = data.azurerm_subnet.subnet_data[each.key].id
      public_ip_address_id          = data.azurerm_public_ip.pip_data[each.key].id
      private_ip_address_allocation = ip_configuration.value.private_ip_address_allocation
    }
  }
}

data "azurerm_subnet" "subnet_data" {
    for_each = var.child_nic
  name                 = each.value.subnet_name
  virtual_network_name = each.value.vnet_name
  resource_group_name  = each.value.subnet_rg
}

data "azurerm_public_ip" "pip_data" {
    for_each = var.child_nic
  name                = each.value.pip_name
  resource_group_name = each.value.pip_rg
}

resource "azurerm_network_interface_security_group_association" "nsg_data" {
    for_each = var.child_nic
  network_interface_id      = azurerm_network_interface.subham[each.key].id
  network_security_group_id = data.azurerm_network_security_group.nsg_data1[each.key].id
}

data "azurerm_network_security_group" "nsg_data1" {
    for_each = var.child_nic  
  name                = each.value.nsg_name
  resource_group_name = each.value.subnet_rg
}
