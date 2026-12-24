resource_group = {
  rg = {
    resource_group = "prod_rg1"
    location       = "eastus"
  }
}


vnet6 = {
  vnet7 = {
    vnet_name      = "prod_vnet_name"
    resource_group = "prod_rg1"
    location       = "eastus"
    address_space  = ["10.0.0.0/16"]
  }
}


subnet = {
  subnet1 = {
    subnet_name      = "prod_subnet9"
    resource_group   = "prod_rg1"
    vnet_name        = "prod_vnet_name"
    address_prefixes = ["10.0.1.0/24"]

  }
}

pip = {
  ip = {
    pip_name          = "prod_public_ip"
    resource_group    = "prod_rg1"
    location          = "eastus"
    allocation_method = "Static"
  }
}

vm = {
  vms = {
    vm_name        = "front-vm"
    location       = "eastus"
    resource_group = "prod_rg1"
    vm_size        = "Standard_DS1_v2"
    nic-name       = "nic1"
    admin_username = "testadmin"
    admin_password = "Password1234!"
    subnet_name    = "prod_subnet9"
    vnet_name      = "prod_vnet_name"
    pip_name       = "prod_public_ip"

  }
}
