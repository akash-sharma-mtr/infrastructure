rgs = {
  rg1 = {
    name     = "rg-akash-dev"
    location = "centralindia"
  }
}

vnets = {
  vnet1 = {
    vnet_name           = "vnet-akash-dev"
    resource_group_name = "rg-akash-dev"
    location            = "centralindia"
    address_space       = ["10.0.0.0/16"]
  }
}

subnets = {
  subnet1 = {
    subnet_name          = "frontend-subnet"
    resource_group_name  = "rg-akash-dev"
    virtual_network_name = "vnet-akash-dev"
    address_prefixes     = ["10.0.1.0/24"]
  },
  subnet2 = {
    subnet_name          = "backend-subnet"
    resource_group_name  = "rg-akash-dev"
    virtual_network_name = "vnet-akash-dev"
    address_prefixes     = ["10.0.2.0/24"]
  },
  subnet3 = {
    subnet_name          = "database-subnet"
    resource_group_name  = "rg-akash-dev"
    virtual_network_name = "vnet-akash-dev"
    address_prefixes     = ["10.0.3.0/24"]
  }
}

public_ips = {
  pip1 = {
    name            = "frontend-pip"
    resource_group_name = "rg-akash-dev"
    location            = "centralindia"
    allocation_method   = "Static"
  },
  pip2 = {
    name            = "backend-pip"
    resource_group_name = "rg-akash-dev"
    location            = "centralindia"
    allocation_method   = "Static"
  },
  pip3 = {
    name            = "database-pip"
    resource_group_name = "rg-akash-dev"
    location            = "centralindia"
    allocation_method   = "Static"
  }
}

vms = {
  vm1 = {
    vm_name              = "frontend-vm"
    resource_group_name  = "rg-akash-dev"
    location             = "centralindia"
    nic_name             = "frontend-nic"
    subnet_name          = "frontend-subnet"
    virtual_network_name = "vnet-akash-dev"
    pip_name             = "frontend-pip"
    vm_size              = "Standard_B1s"
    username             = "devopsadmin"
    password             = "Devops@123"
  },
  vm2 = {
    vm_name              = "backend-vm"
    resource_group_name  = "rg-akash-dev"
    location             = "centralindia"
    nic_name             = "backend-nic"
    subnet_name          = "backend-subnet"
    virtual_network_name = "vnet-akash-dev"
    pip_name             = "backend-pip"
    vm_size              = "Standard_B1s"
    username             = "devopsadmin"
    password             = "Devops@123"
  },
  vm3 = {
    vm_name              = "database-vm"
    resource_group_name  = "rg-akash-dev"
    location             = "centralindia"
    nic_name             = "database-nic"
    subnet_name          = "database-subnet"
    virtual_network_name = "vnet-akash-dev"
    pip_name             = "database-pip"
    vm_size              = "Standard_B1s"
    username             = "devopsadmin"
    password             = "Devops@123"
  }
}
