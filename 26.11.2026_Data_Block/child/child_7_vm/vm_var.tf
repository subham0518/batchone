variable "child_vm" {
  type = map(object({
    vm_name           = string
    vm_rg             = string
    vm_location       = string
    vm_size           = string
    vm_admin_username = string
    vm_admin_password = string

    nic_name = string

    caching              = string
    storage_account_type = string

    publisher = string
    offer     = string
    sku       = string
    version   = string

  }))
}
