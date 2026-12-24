module "rg" {
  source         = "../../module/rg"
  resource_group = var.resource_group

}

module "vnet" {
  depends_on = [module.rg]
  source     = "../../module/vnet"
  vnet       = var.vnet6

}

module "subnet" {
  depends_on = [module.vnet]
  source     = "../../module/subnet"
  subnet     = var.subnet

}


module "pip" {
  depends_on = [module.rg]
  source     = "../../module/pip"
  pip        = var.pip
}


module "vm" {
  depends_on = [module.rg, module.vnet, module.subnet]
  source     = "../../module/vm"
  vm         = var.vm

}