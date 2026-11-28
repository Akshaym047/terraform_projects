resource "azurerm_monitor_autoscale_setting" "autoscale_rule" {
  name                = "autoscale"
  location            = var.location
  resource_group_name = var.resource_group_name
  target_resource_id  = azurerm_orchestrated_virtual_machine_scale_set.vmss_project01.id
  enabled             = true
  profile {
    name = "autoscale"
    capacity {
      default = 2
      minimum = 1
      maximum = 4
    }
  }
}