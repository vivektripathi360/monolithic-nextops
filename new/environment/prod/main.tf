module "prod_rg" {
  source         = "../../module/rg"
  resource_group = var.resource_group

}

module "prod_vnet" {
  depends_on = [module.prod_rg]
  source     = "../../module/vnet"
  vnet       = var.vnet6

}

module "prod_subnet" {
  depends_on = [module.prod_vnet]
  source     = "../../module/subnet"
  subnet     = var.subnet

}


module "prod_pip" {
  depends_on = [module.prod_rg]
  source     = "../../module/pip"
  pip        = var.pip
}


module "prod_vm" {
  depends_on = [module.prod_rg, module.prod_vnet, module.prod_subnet]
  source     = "../../module/vm"
  vm         = var.vm

}