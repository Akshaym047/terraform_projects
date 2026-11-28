resource "azurerm_virtual_network" "vnet_project01" {
  name                = var.vnet_name
  address_space       = var.address_space
  location            = azurerm_resource_group.rg_project01.location
  resource_group_name = azurerm_resource_group.rg_project01.name
  
}

resource "azurerm_subnet" "subnet1_project01" {
    name                 = var.subnet1_name
    resource_group_name = azurerm_resource_group.rg_project01.name
    virtual_network_name = azurerm_virtual_network.vnet_project01.name
    address_prefixes     = var.subnet1_address_space
}


resource "azurerm_subnet" "subnet2_project01" {
    name                 = var.subnet2_name
    resource_group_name = azurerm_resource_group.rg_project01.name
    virtual_network_name = azurerm_virtual_network.vnet_project01.name
    address_prefixes     = var.subnet2_address_space
}

# Create a network security group
resource "azurerm_network_security_group" "nsg_project01" {
    name                = var.nsg_name
    location            = azurerm_resource_group.rg_project01.location
    resource_group_name = azurerm_resource_group.rg_project01.name

    #allow HTTP inbound traffic on port 80
    security_rule {
        name                        = "Allow-HTTP"
        priority                    = 101
        direction                   = "Inbound"
        access                      = "Allow"
        protocol                    = "Tcp"
        source_port_range           = "*"
        destination_port_range      = "80"
        source_address_prefix       = "*"
        destination_address_prefix  = "*"
    }

    #allow https traffic  port 443
    security_rule {
        name                        = "Allow-HTTPS"
        priority                    = 105
        direction                   = "Inbound"
        access                      = "Allow"
        protocol                    = "Tcp"
        source_port_range           = "*"
        destination_port_range      = "443"
        source_address_prefix       = "*"
        destination_address_prefix  = "*"
    }

    #allow SSH inbound traffic on port 22
    security_rule {
        name                        = "Allow-SSH"
        priority                    = 110
        direction                   = "Inbound"
        access                      = "Allow"
        protocol                    = "Tcp"
        source_port_range           = "*"
        destination_port_range      = "22"
        source_address_prefix       = "*"
        destination_address_prefix  = "*"

    }
}

#associate the network security group with the subnets
resource "azurerm_subnet_network_security_group_association" "nsg_association_subnet1" {
    subnet_id                 = azurerm_subnet.subnet1_project01.id
    network_security_group_id = azurerm_network_security_group.nsg_project01.id
}



#this will create a random pet name for the load balancer hostname
resource "random_pet" "lb_hostname" {
}

output "pet_name" {
  value = random_pet.lb_hostname.id
}


# Create a public IP address for the load balancer
resource "azurerm_public_ip" "lb-public_ip_project01" {
    name                = "lb-public-ip-project01"
    location            = azurerm_resource_group.rg_project01.location
    resource_group_name = azurerm_resource_group.rg_project01.name
    allocation_method   = "Static"
    sku                 = "Standard"
    zones              = ["1", "2", "3"]
    domain_name_label = "${azurerm_resource_group.rg_project01.name}-${random_pet.lb_hostname.id}"
}

# Create a load balancer
resource "azurerm_lb" "lb_project01" {
    name                = "lb-project01"
    location            = azurerm_resource_group.rg_project01.location
    resource_group_name = azurerm_resource_group.rg_project01.name
    sku                 = "Standard"

    frontend_ip_configuration {
        name                 = "frontend-ip-config"
        public_ip_address_id = azurerm_public_ip.lb-public_ip_project01.id
    }
}

# Create a health probe for the load balancer
resource "azurerm_lb_backend_address_pool" "lb_backend_pool_project01" {
    name                = "lb-backend-pool-project01"
    loadbalancer_id     = azurerm_lb.lb_project01.id
}

# Create a health probe for the load balancer
resource "azurerm_lb_rule" "lb_rule_http_project01" {
    name                           = "lb-allow-http"
    loadbalancer_id                = azurerm_lb.lb_project01.id
    protocol                       = "Tcp"
    frontend_port                  = 80
    backend_port                   = 80
    frontend_ip_configuration_name = "frontend-ip-config"
    backend_address_pool_ids         = [azurerm_lb_backend_address_pool.lb_backend_pool_project01.id]
    probe_id                      = azurerm_lb_probe.lb_probe_project01.id
}

# Create a health probe for the load balancer to monitor the health of the backend pool
resource "azurerm_lb_probe" "lb_probe_project01" {
    name                = "lb-http-probe"
    loadbalancer_id     = azurerm_lb.lb_project01.id
    protocol            = "Http"
    port                = 80
    request_path        = "/"
    interval_in_seconds = 10
}

# Create a NAT rule for the load balancer to allow SSH access to the backend pool
resource"azurerm_lb_nat_rule" "lb_nat_rule_ssh_project01" {
    name                           = "lb-nat-rule-ssh"
    resource_group_name            = azurerm_resource_group.rg_project01.name
    loadbalancer_id                = azurerm_lb.lb_project01.id
    protocol                       = "Tcp"
    frontend_port_start            = 5000 #create 100 (0-99) vmss scale set port range for ssh access to the backend pool
    frontend_port_end              = 5090
    backend_port                   = 22
    frontend_ip_configuration_name = "frontend-ip-config"
    backend_address_pool_id         = azurerm_lb_backend_address_pool.lb_backend_pool_project01.id
}

resource "azurerm_public_ip" "natgateway_public_ip_project01" {
    name                = "nat-gateway-public-ip-project01"
    location            = azurerm_resource_group.rg_project01.location
    resource_group_name = azurerm_resource_group.rg_project01.name
    allocation_method   = "Static"
    sku                 = "Standard"
    zones              = ["1"]
  
}


# add a NAT gateway to the subnet1 to allow outbound internet access for the VMs in the backend pool
resource "azurerm_nat_gateway" "nat_gateway_project01" {
    name                = "nat-gateway-project01"
    location            = azurerm_resource_group.rg_project01.location
    resource_group_name = azurerm_resource_group.rg_project01.name
    sku_name            = "Standard"
    idle_timeout_in_minutes = 10
    zones              = ["1"]
}

#associate the NAT gateway with the subnet1
resource "azurerm_subnet_nat_gateway_association" "subnet1_nat_gateway_association" {
  subnet_id      = azurerm_subnet.subnet1_project01.id
  nat_gateway_id = azurerm_nat_gateway.nat_gateway_project01.id
}

#associate the NAT gateway with the public IP address
resource "azurerm_nat_gateway_public_ip_association" "nat_gateway_public_ip_association_project01" {
    nat_gateway_id     = azurerm_nat_gateway.nat_gateway_project01.id
    public_ip_address_id = azurerm_public_ip.natgateway_public_ip_project01.id
}
   