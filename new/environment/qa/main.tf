module "qa_rg" {
  source         = "../../module/rg"
  resource_group = var.resource_group

}

module "qa_vnet" {
  depends_on = [module.qa_rg]
  source     = "../../module/vnet"
  vnet       = var.vnet6

}

module "qa_subnet" {
  depends_on = [module.qa_vnet]
  source     = "../../module/subnet"
  subnet     = var.subnet

}


module "qa_pip" {
  depends_on = [module.qa_rg]
  source     = "../../module/pip"
  pip        = var.pip
}


module "qa_vm" {
  depends_on = [module.qa_rg, module.qa_vnet, module.qa_subnet]
  source     = "../../module/vm"
  vm         = var.vm

}