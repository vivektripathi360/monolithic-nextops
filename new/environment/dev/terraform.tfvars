resource_group = {
  rg = {
    resource_group = "rg1"
    location       = "eastus"
  }
}


vnet6 = {
  vnet7 = {
    vnet_name      = "vnet_name"
    resource_group = "rg1"
    location       = "eastus"
    address_space  = ["10.0.0.0/16"]
  }
}


subnet = {
  subnet_frontend = {
    subnet_name      = "subnet_ui"
    resource_group   = "rg1"
    vnet_name        = "vnet_name"
    address_prefixes = ["10.0.1.0/24"]

  }
}

pip = {
  frontend_ip = {
    pip_name          = "public_ip"
    resource_group    = "rg1"
    location          = "eastus"
    allocation_method = "Static"
  }
}

vm = {
 frontend_vms = {
    vm_name        = "front-vm"
    location       = "eastus"
    resource_group = "rg1"
    vm_size        = "Standard_DS1_v2"
    nic-name       = "nic1"
    admin_username = "testadmin"
    admin_password = "Password1234!"
    subnet_name    = "subnet9"
    vnet_name      = "vnet_name"
    pip_name       = "public_ip"

  }
}
