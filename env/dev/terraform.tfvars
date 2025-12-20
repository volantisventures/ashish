rgs = {
  rg1 = {
    name       = "ashish-rg"
    location   = "East US"
    managed_by = "terraform"
    tags = {
      env = "dev"
    }
  }
}

vnets = {
  vnet1 = {
    name                = "dev-vnet"
    location            = "East US"
    resource_group_name = "ashish-rg"
    address_space       = ["10.0.0.0/16"]
    dns_servers         = ["8.8.8.8", "8.8.4.4"]
    tags = {
      environment = "production"
    }

    subnets = [
      {
        name              = "dev-subnet"
        address_prefixes  = ["10.0.1.0/24"]
        service_endpoints = ["Microsoft.Storage"]
      },
      {
        name                                      = "db-subnet"
        address_prefixes                          = ["10.0.2.0/24"]
        private_endpoint_network_policies_enabled = false
      }
    ]
  }
}

container_registery = {
  container1 = {
    name                = "devcontainer1010"
    resource_group_name = "todo-dev-rg"
    location            = "East US"
    sku                 = "Standard"
    admin_enabled       = false
  }
}

key_vault = {
  key_vault1 = {
    name                        = "dev-keyvault-0001"
    location                    = "East US"
    resource_group_name         = "ashish-rg"
    enabled_for_disk_encryption = false
    soft_delete_retention_days  = 7
    purge_protection_enabled    = false

    sku_name = "standard"
    access_policy = {
      access_policy1 = {
        key_permissions = [
          "Get",
        ]

        secret_permissions = [
          "Get", "Set", "Delete", "List",
        ]

        storage_permissions = [
          "Get",
        ]

      }
    }
  }
}

key_secret = {
  key_secret1 = {
    sec_name            = "username"
    sec_value           = "devuseradmin"
    kv_name             = "dev-keyvault-0001"
    resource_group_name = "todo-dev-rg"



  }
  key_secret2 = {
    sec_name            = "password"
    sec_value           = "Ankit@998870"
    kv_name             = "dev-keyvault-0001"
    resource_group_name = "todo-dev-rg"

  }
}

sql_servers = {
  dev-sql = {
    name                = "dev-sql-server1010"
    resource_group_name = "ashish-rg"
    location            = "East Us"
    version             = "12.0"
    admin_username      = "sqladmin"
    admin_password      = "Dev@998899"
    environment         = "dev"
    owner               = "Ashish"
    tags = {
      project = "todo-app"
      team    = "devops"
    }
} }

# prod-sql = {
#   name                = "prod-sql-server"
#   resource_group_name = "todo-prod-rg"
#   location            = "East US"
#   admin_username      = "sqladmin"
#   admin_password      = "Prod@12345"
#   environment         = "prod"
#   owner               = "Ankit"
#   tags = {
#     project = "todo-app"
#     team    = "production"
#   }
# }

sql_db_name = {
  devdb1 = {
    name        = "todoapp-dev-db1"
    server_id   = "/subscriptions/f5462578-ed0d-4878-93ea-2462f9a3dac4/resourceGroups/ashish-rg/providers/Microsoft.Sql/servers/dev-sql-server1010"
    sku_name    = "S0"
    max_size_gb = 5
  }

  devdb2 = {
    name         = "todoapp-dev-db2"
    server_id    = "/subscriptions/fa3325aa-2291-472e-9d80-68f554038ffc/resourceGroups/todo-dev-rg/providers/Microsoft.Sql/servers/dev-sql-server1010"
    license_type = "LicenseIncluded"
    collation    = "SQL_Latin1_General_CP1_CI_AS"
  }
}





pip = {
  pip1 = {
    name                = "dev-public-ip3"
    resource_group_name = "ashish-rg"
    location            = "East US"
    allocation_method   = "Static"
    sku                 = "Standard"
    ip_version          = "IPv4"
    zones               = ["1", "2", "3"]
    environment         = "Production"
    dns_settings = {
      domain_name_label = "myapp-dev-03"
    }
    tags = {
      owner = "Ashish"
      team  = "DevOps"
    }
  }

  # pip2 = {
  #   name                = "dev-public-ip3"
  #   resource_group_name = "todo-dev-rg"
  #   location            = "East Us"
  #   allocation_method   = "Static"
  #   environment         = "Development"
  # }
}
nsg = {
  nsg1 = {
    name                = "dev-nsg"
    location            = "East US"
    resource_group_name = "ashish-rg"
    tags = {
      environment = "Dev"
      owner       = "Ashish"
    }
    security_rule = [
      {
        name                       = "allow-http"
        priority                   = 100
        direction                  = "Inbound"
        access                     = "Allow"
        protocol                   = "Tcp"
        source_port_range          = "*"
        destination_port_range     = "80"
        source_address_prefix      = "*"
        destination_address_prefix = "*"
        description                = "Allow HTTP traffic"
      }
    ]
  }
}


vms = {
  vm1 = {
    nic_name             = "dev-nic-vm1"
    location             = "East US"
    resource_group_name  = "ashish-rg"
    virtual_network_name = "dev-vnet"
    subnet_name          = "dev-subnet"
    pip_name             = "dev-public-ip3"
    vm_name              = "dev-vm"
    size                 = "Standard_D2s_v3"
    # admin_username       = "asdev1234"
    # admin_password       = "Pass@778899"
    key_vault               = "dev-keyvault-0001"
    vm_username_secret_name = "username"
    vm_password_secret_name = "password"


    source_image_reference = {
      publisher = "Canonical"
      offer     = "0001-com-ubuntu-server-jammy"
      sku       = "22_04-lts"
      version   = "latest"
    }

} 
}