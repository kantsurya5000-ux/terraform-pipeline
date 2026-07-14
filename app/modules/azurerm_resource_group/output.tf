output "rg1" {
  value = {
    for k,v in azurerm_resource_group.azurerm_resource_group.rg1 :
      k => {
      name = v.name
      
    }
  }
}
