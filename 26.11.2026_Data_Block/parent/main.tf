module "rg" {
  source = "../child/child_1_rg"
  child_rg = var.parent_rg
}

module "nsg" {
  depends_on = [ module.rg ]
  source = "../child/child_2_nsg"
  child_nsg = var.parent_nsg
}

module "vnet" {
  depends_on = [ module.nsg ]
  source = "../child/child_3_vnet"
  child_vnet = var.parent_vnet
}

module "subnet" {
  depends_on = [ module.vnet ]
  source = "../child/child_4_subnet"
  child_subnet = var.parent_subnet
}

module "pip" {
  depends_on = [ module.subnet ]
  source = "../child/child_5_pip"
  child_pip = var.parent_pip
}

module "nic" {
  depends_on = [ module.pip ]
  source = "../child/child_6_nic"
  child_nic = var.parent_nic
}

module "vm" {
  depends_on = [ module.nic ]
  source = "../child/child_7_vm"
  child_vm = var.parent_vm
}
