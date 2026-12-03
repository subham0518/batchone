variable "child_vnet" {
  type = map(object({
    vnet_name = string
    vnet_location = string
    vnet_rg = string
    vnet_adress_space = list(string)
  }))
}
