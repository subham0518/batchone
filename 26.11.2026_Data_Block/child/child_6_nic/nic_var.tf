variable "child_nic" {
  type = map(object({
    nic_name     = string
    nic_location = string
    nic_rg       = string

    subnet_name = string
    vnet_name   = string
    subnet_rg   = string

    pip_name = string
    pip_rg   = string

    nsg_name = string

    x = map(object({
      name                          = string
      private_ip_address_allocation = string
    }))

  }))
}
