
resource "azurerm_resource_group" "rg_project01" {
  name     = var.resource_group_name
  location = var.location
  
}

# Public key loaded from a terraform-generated private key, using the PEM (RFC 1421) format
resource "tls_private_key" "vmss_ssh" {
  algorithm = "RSA"
  rsa_bits  = 4096
}

output "vmss_private_key" {
  value     = tls_private_key.vmss_ssh.private_key_pem
  sensitive = true
}

resource "azurerm_orchestrated_virtual_machine_scale_set" "vmss_project01" {
  name                = "vmss-project01"
  location            = azurerm_resource_group.rg_project01.location
  resource_group_name = azurerm_resource_group.rg_project01.name
  sku_name            = "Standard_D2s_v4"
  instances           = 2
  platform_fault_domain_count = 1
  zones               =  ["1"]

user_data_base64 = base64encode(file("user-data.sh") )

 os_profile {
    linux_configuration {
      disable_password_authentication = true
      admin_username                  = "azureuser"
      admin_ssh_key {
        username   = "azureuser"
        public_key = tls_private_key.vmss_ssh.public_key_openssh
      }
    }
    
  }

  

source_image_reference {
  publisher = "Canonical"
  offer     = "0001-com-ubuntu-server-focal"
  sku       = "20_04-lts-gen2"
  version   = "latest"
  }

  os_disk {
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
  }

  network_interface {
    name    = "vmss-nic"
    primary = true

    ip_configuration {
      name                                   = "vmss-ip-config"
      primary                                = true
      subnet_id                              = azurerm_subnet.subnet1_project01.id
      load_balancer_backend_address_pool_ids = [azurerm_lb_backend_address_pool.lb_backend_pool_project01.id]
    }
  }
  
boot_diagnostics {
    storage_account_uri = ""
  }
  # Ignore changes to the instances property, so that the VMSS is not recreated when the number of instances is changed
  lifecycle {
    ignore_changes = [
      instances
    ]
  }
}