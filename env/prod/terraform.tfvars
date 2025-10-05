rgs-pm = {
  rg1 = {
    name     = "rg002-prod"
    location = "West US"
  }
}

stg-pm = {
  stg1 = {
    name                     = "stg8983w894prod1"
    location                 = "West US"
    resource_group_name      = "rg002-prod"
    account_tier             = "Standard"
    account_replication_type = "LRS"
  }
}

vnet-pm = {
  todo-vnet1-prod = {
    name                = "todo-vnet1-prod"
    resource_group_name = "rg002-prod"
    location            = "West US"
    address_space       = ["10.0.0.0/16"]
  }

}


subnet-pv = {
  subnet1-prod = {
    subnet_name          = "subnet1-prod"
    resource_group_name  = "rg002-prod"
    virtual_network_name = "todo-vnet1-prod"
    address_prefixes     = ["10.0.0.0/24"]
  }
  subnet2-prod = {
    subnet_name          = "subnet2-prod"
    resource_group_name  = "rg002-prod"
    virtual_network_name = "todo-vnet1-prod"
    address_prefixes     = ["10.0.1.0/24"]
  }
}


vm-pv = {
  frontend-vm1-prod = {
    vm_name              = "frontend-vm1-prod"
    resource_group_name  = "rg002-prod"
    location             = "West US"
    size                 = "Standard_f2"
    admin_username       = "Pradum9754"
    admin_password       = "placeholder"
    nic_name             = "frontend_nic-prod"
    subnet_name          = "subnet1-prod"
    virtual_network_name = "todo-vnet1-prod"
    nic_location         = "West US"
    nsg_name             = "frontend-nsg-prod"
    nsg_location         = "West US"

  }
  backend-vm-dev = {
    vm_name              = "backend-vm1-prod"
    resource_group_name  = "rg002-prod"
    location             = "West US"
    size                 = "Standard_f2"
    admin_username       = "Pradum9754"
    admin_password       = "placeholder"
    nic_name             = "backend_nic-prod"
    subnet_name          = "subnet2-prod"
    virtual_network_name = "todo-vnet1-prod"
    nic_location         = "West US"
    nsg_name             = "backend-nsg-prod"
    nsg_location         = "West US"

  }
}