module "rg" {
  source = "../../modules/azurerm_resource_group"
  rgs = var.rgs
 
}

module "vnet" {
  source = "../../modules/azurerm_virtual_network"
  vnets = var.vnets
  
}
module "subnet" {
  source = "../../modules/azurerm_subnet"
  
  subnets = var.subnets
}

module "nic" {
  source = "../../modules/azurerm_network_interface"
  nics = var.nics

}

module "vm" {
  source = "../../modules/azurerm_virtual_machine"
  vms = var.vms
}

module "public_ip" {
  source = "../../modules/azurerm_public_ip"
 
  public_ips = var.public_ips
}

module "lb" {
  source = "../../modules/azurerm_lb"
  lbs = var.lbs
}


module "application_gateway" {
  source = "../../modules/azurerm_application_gateway"

  application_gateways  = var.application_gateways
}


module "nat_gateway" {
  source = "../../modules/azurerm_nat_gateway"

  nat_gateways  = var.nat_gateways
}

module "network_security_group" {
  source = "../../modules/azurerm_network_security_group"
  ngs  = var.ngs
}