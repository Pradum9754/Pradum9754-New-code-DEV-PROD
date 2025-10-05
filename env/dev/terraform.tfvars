rgs-pm = {
  rg1 = {
    name     = "rg001-dev"
    location = "SouthIndia"
  }
}

stg-pm = {
  stg1 = {
    name                     = "stg8983w894widev1"
    location                 = "SouthIndia"
    resource_group_name      = "rg001-dev"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet-pm = {
  todo-vnet-dev = {
    name                = "todo-vnet-dev"
    resource_group_name = "rg001-dev"
    location            = "SouthIndia"
    address_space       = ["10.0.0.0/16"]
  }

}


subnet-pv = {
  subnet1-dev = {
    subnet_name          = "subnet1-dev"
    resource_group_name  = "rg001-dev"
    virtual_network_name = "todo-vnet-dev"
    address_prefixes     = ["10.0.0.0/24"]
  }
  subnet2-dev = {
    subnet_name          = "subnet2-dev"
    resource_group_name  = "rg001-dev"
    virtual_network_name = "todo-vnet-dev"
    address_prefixes     = ["10.0.1.0/24"]
  }
}


vm-pv = {
  frontend-vm-dev = {
    vm_name              = "frontend-vm-dev"
    resource_group_name  = "rg001-dev"
    location             = "SouthIndia"
    size                 = "Standard_f2"
    admin_username       = "vikram"
    admin_password = "placeholder"
    nic_name             = "frontend_nic-dev"
    subnet_name          = "subnet1-dev"
    virtual_network_name = "todo-vnet-dev"
    nic_location         = "SouthIndia"
    nsg_name             = "frontend-nsg-dev"
    nsg_location         = "SouthIndia"

  }
  backend-vm-dev = {
    vm_name              = "backend-vm-dev"
    resource_group_name  = "rg001-dev"
    location             = "SouthIndia"
    size                 = "Standard_f2"
    admin_username       = "vikram"
    admin_password = "placeholder"
    nic_name             = "backend_nic-dev"
    subnet_name          = "subnet2-dev"
    virtual_network_name = "todo-vnet-dev"
    nic_location         = "SouthIndia"
    nsg_name             = "backend-nsg-dev"
    nsg_location         = "SouthIndia"

  }
}