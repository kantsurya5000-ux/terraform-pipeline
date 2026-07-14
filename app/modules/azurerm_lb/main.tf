resource "azurerm_lb" "lb1" {
  for_each = var.lbs
  name                = each.value.name
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  sku                 = each.value.sku

 frontend_ip_configuration {
    name                 = each.value.frontend_ip_configuration.name
    subnet_id            = each.value.frontend_ip_configuration.subnet_id   
    public_ip_address_id = azurerm_public_ip.example.id
  } 
  }

variable "lbs" {
  
}