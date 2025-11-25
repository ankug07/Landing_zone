rgs = {
    rg1 = {
    name = "rg_ankit"
    location = "centralus"
    managed_by = "ankit"
    tags       = {
    environment = "dev"
    project     = "infra"
    }  
    }
rg2 = {
    name = "rg_ankit2"
    location = "centralus"
    managed_by = "ankit"
    tags       = {
    environment = "dev"
    project     = "infra"
    }  
    }

}

vnets = {
    vnet1 = {
    vnet_name = "ankit_vnet"
    vnet_location = "centralus"
    rg_name = "rg_ankit"
    address_space = ["10.0.0.0/16"]

    subnet = [{
     name  = "subnet-frontend"
     address_prefixes = ["10.0.1.0/24"]

    }, 
    {
     name  = "subnet-backend"
     address_prefixes = ["10.0.2.0/24"]

    } ]
} }

pip_01 = {
    pip1 = {
    pip_name = "pip_ankit"
    rg_name  = "rg_ankit"
    location = "centralus"
    allocation_method = "Static"
    sku               = "Standard"
    }
}

kv = {
    kv1 = {
    kv_name = "kv2246"
    location = "centralus"
    rg_name  = "rg_ankit"
    enabled_for_disk_encryption = true
    soft_delete_retention_days  = 7
    purge_protection_enabled    = true
    sku_name                    = "standard" 
    }
}

# secret = {
#  secret1 = {
#       key_vault_name       = "kv2246"
#       resource_group_name  = "rg_ankit"
#       secret_name          = "mysecret"
#       value                = "anku@1234"
#     }
# }

nics = {

 nic1 = {
    pip_name  = "pip_ankit"
    resource_group_name = "rg_ankit"
    subnet_name  = "subnet-frontend"
    vnet_name  = "ankit_vnet"
    nic_name   =  "frontend_nic"
    location  = "centralus"

    ip_configuration = {
        ip_configuration1 = {
           ip_configuration_name          =  "internal"
           private_ip_address_allocation  =  "Dynamic"
        }
    }
}
}

vms = {
     vm1 = {
        kv_name = "kv2246"
        resource_group_name = "rg_ankit"
        admin_username  = "vmuser"
        admin_password  = "admin@1234"
        # secret_name = "mysecret"
        nic_name = "frontend_nic"
        vm_name = "frontendVM"
        location =  "centralus"
        size = "Standard_F2"
        disable_password_authentication = false
     }
}