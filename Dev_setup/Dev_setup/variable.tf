variable "subscription_id" {
    type    = string
    default = "ac253492-221a-48d2-b7ef-7efc7457365e"
}

variable "resource_group_name" {
    type    = string
    default = "rg-tf-project01"
}

variable "location" {
    type    = string
    default = "eastasia"  
}

variable "vnet_name" {
    type    = string
    default = "vnet_tf_project01-eastasia"
}

variable "address_space" {
    type    = list(string)
    default = ["10.2.0.0/16"]
}

variable "subnet1_name" {
    type    = string
    default = "subnet-vnet_project01-eastasia-01"
}

variable "subnet1_address_space" {
    type    = list(string)
    default = ["10.2.1.0/26"]
}

variable "subnet2_name" {
    type    = string
    default = "subnet-vnet_project01-eastasia-02"
}

variable "subnet2_address_space" {
    type    = list(string)
    default = ["10.2.2.0/26"]
}

variable "nsg_name" {
    type    = string
    default = "nsg-tf_project_01"
}

variable "route_table_name" {
    type    = string
    default = "route-table-project-net"
}