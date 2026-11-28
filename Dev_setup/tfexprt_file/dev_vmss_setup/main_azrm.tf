terraform {
  required_providers {
    azurerm = {
      source  = "azurerm"
      version = "4.80.0"
    }
  }
}
provider "azurerm" {
  features {}
}
resource "azurerm_managed_disk" "res-1" {
  create_option        = "FromImage"
  disk_iops_read_write = 500
  disk_mbps_read_write = 60
  disk_size_gb         = 30
  hyper_v_generation   = "V2"
  image_reference_id   = "/Subscriptions/caa960eb-9178-4121-8ef4-334452c16146/Providers/Microsoft.Compute/Locations/eastasia/Publishers/canonical/ArtifactTypes/VMImage/Offers/0001-com-ubuntu-server-focal/Skus/20_04-lts-gen2/Versions/20.04.202505200"
  location             = "eastasia"
  name                 = "vmss-project01_71b0e9f0_disk1_0c5553bc06de4d5a90db0cc37c8495d1"
  os_type              = "Linux"
  resource_group_name  = "RG-TF-PROJECT01"
  storage_account_type = "Standard_LRS"
  tags = {
    VirtualMachineProfileTimeCreated = "11/26/2026 8:33:23 AM +00:00"
  }
  zone = "1"
}
resource "azurerm_managed_disk" "res-2" {
  create_option        = "FromImage"
  disk_iops_read_write = 500
  disk_mbps_read_write = 60
  disk_size_gb         = 30
  hyper_v_generation   = "V2"
  image_reference_id   = "/Subscriptions/8c2527c5-8fe0-4aa9-8c9a-7b85d4b27c7f/Providers/Microsoft.Compute/Locations/eastasia/Publishers/canonical/ArtifactTypes/VMImage/Offers/0001-com-ubuntu-server-focal/Skus/20_04-lts-gen2/Versions/20.04.202505200"
  location             = "eastasia"
  name                 = "vmss-project01_78c6789b_disk1_dff53c7df53347bdb3793828787248df"
  os_type              = "Linux"
  resource_group_name  = "RG-TF-PROJECT01"
  storage_account_type = "Standard_LRS"
  tags = {
    VirtualMachineProfileTimeCreated = "11/26/2026 8:33:23 AM +00:00"
  }
  zone = "1"
}
resource "azurerm_orchestrated_virtual_machine_scale_set" "res-1" {
  instances                   = 2
  location                    = "eastasia"
  name                        = "vmss-project01"
  platform_fault_domain_count = 1
  resource_group_name         = "rg-tf-project01"
  sku_name                    = "Standard_D2s_v4"
  zones                       = ["1"]
  boot_diagnostics {
  }
  network_interface {
    name    = "vmss-nic"
    primary = true
    ip_configuration {
      load_balancer_backend_address_pool_ids = ["/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/loadBalancers/lb-project01/backendAddressPools/lb-backend-pool-project01"]
      name                                   = "vmss-ip-config"
      primary                                = true
      subnet_id                              = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/virtualNetworks/vnet_tf_project01-eastasia/subnets/subnet-vnet_project01-eastasia-01"
    }
  }
  os_disk {
    caching              = "ReadWrite"
    disk_size_gb         = 30
    storage_account_type = "Standard_LRS"
  }
  os_profile {
    linux_configuration {
      admin_username       = "azureuser"
      computer_name_prefix = "vmss-project01"
      admin_ssh_key {
        public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n"
        username   = "azureuser"
      }
    }
  }
  source_image_reference {
    offer     = "0001-com-ubuntu-server-focal"
    publisher = "Canonical"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }
}
resource "azurerm_linux_virtual_machine" "res-1" {
  admin_username                  = "azureuser"
  allow_extension_operations      = true
  computer_name                   = "vmss-project01VJMMEO"
  disable_password_authentication = true
  disk_controller_type            = "SCSI"
  location                        = "eastasia"
  name                            = "vmss-project01_71b0e9f0"
  network_interface_ids           = [azurerm_network_interface.res-1.id]
  os_managed_disk_id              = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Compute/disks/vmss-project01_71b0e9f0_disk1_0c5553bc06de4d5a90db0cc37c8495d1"
  patch_assessment_mode           = "ImageDefault"
  patch_mode                      = "ImageDefault"
  provision_vm_agent              = true
  resource_group_name             = "rg-tf-project01"
  size                            = "Standard_D2s_v4"
  tags = {
    VirtualMachineProfileTimeCreated = "11/26/2026 8:33:23 AM +00:00"
  }
  user_data                         = "IyEvYmluL2Jhc2gKYXB0LWdldCB1cGRhdGUgLXkKYXB0LWdldCBpbnN0YWxsIC15IGFwYWNoZTIgcGhwIHBocC1jdXJsIGxpYmFwYWNoZTItbW9kLXBocCBwaHAtbXlzcWwganEKdWZ3IGFsbG93ICdBcGFjaGUgRnVsbCcKCnVzZXJtb2QgLWEgLUcgYXp1cmV1c2VyIGF6dXJldXNlcgoKbWtkaXIgLXAgL3Zhci93d3cvaHRtbApjaG93biAtUiBhenVyZXVzZXI6YXp1cmV1c2VyIC92YXIvd3d3CmNobW9kIDI3NzUgL3Zhci93d3cKZmluZCAvdmFyL3d3dyAtdHlwZSBkIC1leGVjIGNobW9kIDI3NzUge30gXDsKZmluZCAvdmFyL3d3dyAtdHlwZSBmIC1leGVjIGNobW9kIDA2NjQge30gXDsKY2QgL3Zhci93d3cvaHRtbApjdXJsIC1zIC1IIE1ldGFkYXRhOnRydWUgLS1ub3Byb3h5ICIqIiAiaHR0cDovLzE2OS4yNTQuMTY5LjI1NC9tZXRhZGF0YS9pbnN0YW5jZT9hcGktdmVyc2lvbj0yMDIxLTAyLTAxIiB8IGpxID4gaW5kZXguaHRtbApzZWQgLWkgJzFpPHByZT4nIGluZGV4Lmh0bWwKc2VkIC1pICckYTwvcHJlPicgaW5kZXguaHRtbApjdXJsIGh0dHBzOi8vcmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbS9BenVyZS92bS1zY2FsZS1zZXRzL21hc3Rlci90ZXJyYWZvcm0vdGVycmFmb3JtLXR1dG9yaWFsL2FwcC9pbmRleC5waHAgLU8="
  virtual_machine_scale_set_id      = azurerm_orchestrated_virtual_machine_scale_set.res-1.id
  vm_agent_platform_updates_enabled = true
  zone                              = "1"
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n"
    username   = "azureuser"
  }
  boot_diagnostics {
  }
  os_disk {
    caching              = "ReadWrite"
    disk_size_gb         = 30
    name                 = "vmss-project01_71b0e9f0_disk1_0c5553bc06de4d5a90db0cc37c8495d1"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    offer     = "0001-com-ubuntu-server-focal"
    publisher = "Canonical"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }
}
resource "azurerm_linux_virtual_machine" "res-2" {
  admin_username                  = "azureuser"
  allow_extension_operations      = true
  computer_name                   = "vmss-project01XIE26Z"
  disable_password_authentication = true
  disk_controller_type            = "SCSI"
  location                        = "eastasia"
  name                            = "vmss-project01_78c6789b"
  network_interface_ids           = [azurerm_network_interface.res-2.id]
  os_managed_disk_id              = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Compute/disks/vmss-project01_78c6789b_disk1_dff53c7df53347bdb3793828787248df"
  patch_assessment_mode           = "ImageDefault"
  patch_mode                      = "ImageDefault"
  provision_vm_agent              = true
  resource_group_name             = "rg-tf-project01"
  size                            = "Standard_D2s_v4"
  tags = {
    VirtualMachineProfileTimeCreated = "11/26/2026 8:33:23 AM +00:00"
  }
  user_data                         = "IyEvYmluL2Jhc2gKYXB0LWdldCB1cGRhdGUgLXkKYXB0LWdldCBpbnN0YWxsIC15IGFwYWNoZTIgcGhwIHBocC1jdXJsIGxpYmFwYWNoZTItbW9kLXBocCBwaHAtbXlzcWwganEKdWZ3IGFsbG93ICdBcGFjaGUgRnVsbCcKCnVzZXJtb2QgLWEgLUcgYXp1cmV1c2VyIGF6dXJldXNlcgoKbWtkaXIgLXAgL3Zhci93d3cvaHRtbApjaG93biAtUiBhenVyZXVzZXI6YXp1cmV1c2VyIC92YXIvd3d3CmNobW9kIDI3NzUgL3Zhci93d3cKZmluZCAvdmFyL3d3dyAtdHlwZSBkIC1leGVjIGNobW9kIDI3NzUge30gXDsKZmluZCAvdmFyL3d3dyAtdHlwZSBmIC1leGVjIGNobW9kIDA2NjQge30gXDsKY2QgL3Zhci93d3cvaHRtbApjdXJsIC1zIC1IIE1ldGFkYXRhOnRydWUgLS1ub3Byb3h5ICIqIiAiaHR0cDovLzE2OS4yNTQuMTY5LjI1NC9tZXRhZGF0YS9pbnN0YW5jZT9hcGktdmVyc2lvbj0yMDIxLTAyLTAxIiB8IGpxID4gaW5kZXguaHRtbApzZWQgLWkgJzFpPHByZT4nIGluZGV4Lmh0bWwKc2VkIC1pICckYTwvcHJlPicgaW5kZXguaHRtbApjdXJsIGh0dHBzOi8vcmF3LmdpdGh1YnVzZXJjb250ZW50LmNvbS9BenVyZS92bS1zY2FsZS1zZXRzL21hc3Rlci90ZXJyYWZvcm0vdGVycmFmb3JtLXR1dG9yaWFsL2FwcC9pbmRleC5waHAgLU8="
  virtual_machine_scale_set_id      = azurerm_orchestrated_virtual_machine_scale_set.res-1.id
  vm_agent_platform_updates_enabled = true
  zone                              = "1"
  admin_ssh_key {
    public_key = "ssh-rsa AAAAB3NzaC1yc2EAAAADAQABAAACAQDaF0hHt9DKqP1KMxnJ8hx4pxIzZGLsD3jmxAjJKUUdTf/MmoMKvdLfHHJQfw78N12JfoIO3WdS8Qk6KW+pfZVxwDkxgQAXZNjnEwV6pZ9useoODcmdSXaxUvHX8lrM8wtBxczpnZVCPsSHe39WH0QtOuWfU1xfO5Arpa1Jq3nIiIjlpDvWTX/RXlmmHdypnnZIls5vpPIPLAo3Rf/3FrB7H/1nklb9srOXrTvQtZUgrF3d19ioU+m2aRttFoQE1gBw8ILIcpeeVaDza08SfGKFiOx0byJUViXMR9J6zmUbsIF3oKvSyycHBUzTNefueRE4UVh+Nelh6/R/mTYJA3qXYR+gD3NeS+idUZ0+paLKlKyQRpZlk5IZl3C3jHcQ6GTcO7r8KGKttNj4NBfPwbO+CK7xXeCXFjwSawnplhKiqxzMgSVPIu3uaPsCq0XNLaK+3xa59Pgoxj8/ijIbxRSCb3nugzY8N9iYksahZv9696Hs0j3yCeNLatEoHbD7pdSkLX/1jAXvRF0e5Wv8PvBMKjnqQlvvfx5D80jiWRLrhEfL0TwBse/ng2WDzVfsbRuys4mYuub7VOe1zlc8vmkUapmJ7YFAhQKwNvQD4Vd9GNSWx/XVX1kS5NgoUpmG8g7KL5BS7nzuvyMu7fsIzXwGa7bIIT+4varfIALhhImvFQ==\n"
    username   = "azureuser"
  }
  boot_diagnostics {
  }
  os_disk {
    caching              = "ReadWrite"
    disk_size_gb         = 30
    name                 = "vmss-project01_78c6789b_disk1_dff53c7df53347bdb3793828787248df"
    storage_account_type = "Standard_LRS"
  }
  source_image_reference {
    offer     = "0001-com-ubuntu-server-focal"
    publisher = "Canonical"
    sku       = "20_04-lts-gen2"
    version   = "latest"
  }
}
resource "azurerm_lb" "res-1" {
  location            = "eastasia"
  name                = "lb-project01"
  resource_group_name = "rg-tf-project01"
  frontend_ip_configuration {
    name                          = "frontend-ip-config"
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id          = azurerm_public_ip.res-1.id
  }
}
resource "azurerm_nat_gateway" "res-1" {
  idle_timeout_in_minutes = 10
  location                = "eastasia"
  name                    = "nat-gateway-project01"
  resource_group_name     = "rg-tf-project01"
  zones                   = ["1"]
}
resource "azurerm_network_interface" "res-1" {
  location            = "eastasia"
  name                = "vmss-nic-08d3ef02"
  resource_group_name = "rg-tf-project01"
  tags = {
    fastpathenabled = "True"
  }
  ip_configuration {
    name                          = "vmss-ip-config"
    primary                       = true
    private_ip_address            = "10.2.1.4"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/virtualNetworks/vnet_tf_project01-eastasia/subnets/subnet-vnet_project01-eastasia-01"
  }
}
resource "azurerm_network_interface" "res-2" {
  location            = "eastasia"
  name                = "vmss-nic-d944b0ba"
  resource_group_name = "rg-tf-project01"
  tags = {
    fastpathenabled = "True"
  }
  ip_configuration {
    name                          = "vmss-ip-config"
    primary                       = true
    private_ip_address            = "10.2.1.5"
    private_ip_address_allocation = "Dynamic"
    subnet_id                     = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/virtualNetworks/vnet_tf_project01-eastasia/subnets/subnet-vnet_project01-eastasia-01"
  }
}
resource "azurerm_network_security_group" "res-1" {
  location            = "eastasia"
  name                = "nsg-tf_project_01"
  resource_group_name = "rg-tf-project01"
  security_rule = [{
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "22"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "Allow-SSH"
    priority                                   = 110
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
    }, {
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "443"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "Allow-HTTPS"
    priority                                   = 105
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
    }, {
    access                                     = "Allow"
    description                                = ""
    destination_address_prefix                 = "*"
    destination_address_prefixes               = []
    destination_application_security_group_ids = []
    destination_port_range                     = "80"
    destination_port_ranges                    = []
    direction                                  = "Inbound"
    name                                       = "Allow-HTTP"
    priority                                   = 101
    protocol                                   = "Tcp"
    source_address_prefix                      = "*"
    source_address_prefixes                    = []
    source_application_security_group_ids      = []
    source_port_range                          = "*"
    source_port_ranges                         = []
  }]
}
resource "azurerm_public_ip" "res-1" {
  allocation_method   = "Static"
  domain_name_label   = "rg-tf-project01-warm-lamb"
  location            = "eastasia"
  name                = "lb-public-ip-project01"
  resource_group_name = "rg-tf-project01"
  zones               = ["1", "2", "3"]
}
resource "azurerm_public_ip" "res-2" {
  allocation_method   = "Static"
  location            = "eastasia"
  name                = "nat-gateway-public-ip-project01"
  resource_group_name = "rg-tf-project01"
  zones               = ["1"]
}
resource "azurerm_virtual_network" "res-1" {
  address_space       = ["10.2.0.0/16"]
  location            = "eastasia"
  name                = "vnet_tf_project01-eastasia"
  resource_group_name = "rg-tf-project01"
  subnet = [{
    address_prefixes                              = ["10.2.1.0/26"]
    default_outbound_access_enabled               = true
    delegation                                    = []
    id                                            = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/virtualNetworks/vnet_tf_project01-eastasia/subnets/subnet-vnet_project01-eastasia-01"
    name                                          = "subnet-vnet_project01-eastasia-01"
    private_endpoint_network_policies             = "Disabled"
    private_link_service_network_policies_enabled = true
    route_table_id                                = ""
    security_group                                = azurerm_network_security_group.res-1.id
    service_endpoint_policy_ids                   = []
    service_endpoints                             = []
    }, {
    address_prefixes                              = ["10.2.2.0/26"]
    default_outbound_access_enabled               = true
    delegation                                    = []
    id                                            = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/virtualNetworks/vnet_tf_project01-eastasia/subnets/subnet-vnet_project01-eastasia-02"
    name                                          = "subnet-vnet_project01-eastasia-02"
    private_endpoint_network_policies             = "Disabled"
    private_link_service_network_policies_enabled = true
    route_table_id                                = ""
    security_group                                = ""
    service_endpoint_policy_ids                   = []
    service_endpoints                             = []
  }]
}
resource "azurerm_lb_rule" "res-1" {
  backend_address_pool_ids       = ["/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/loadBalancers/lb-project01/backendAddressPools/lb-backend-pool-project01"]
  backend_port                   = 80
  frontend_ip_configuration_name = "frontend-ip-config"
  frontend_port                  = 80
  loadbalancer_id                = azurerm_lb.res-1.id
  name                           = "lb-allow-http"
  probe_id                       = azurerm_lb_probe.res-1.id
  protocol                       = "Tcp"
}
resource "azurerm_lb_probe" "res-1" {
  interval_in_seconds = 10
  loadbalancer_id     = azurerm_lb.res-1.id
  name                = "lb-http-probe"
  port                = 80
  protocol            = "Http"
  request_path        = "/"
}
resource "azurerm_nat_gateway_public_ip_association" "res-1" {
  nat_gateway_id       = azurerm_nat_gateway.res-1.id
  public_ip_address_id = azurerm_public_ip.res-2.id
}
resource "azurerm_network_interface_backend_address_pool_association" "res-1" {
  backend_address_pool_id = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/loadBalancers/lb-project01/backendAddressPools/lb-backend-pool-project01"
  ip_configuration_name   = "vmss-ip-config"
  network_interface_id    = azurerm_network_interface.res-1.id
}
resource "azurerm_network_interface_backend_address_pool_association" "res-2" {
  backend_address_pool_id = "/subscriptions/ac253492-221a-48d2-b7ef-7efc7457365e/resourceGroups/rg-tf-project01/providers/Microsoft.Network/loadBalancers/lb-project01/backendAddressPools/lb-backend-pool-project01"
  ip_configuration_name   = "vmss-ip-config"
  network_interface_id    = azurerm_network_interface.res-2.id
}
