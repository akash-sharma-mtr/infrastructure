module "rgs" {
  source = "../../modules/azurerm_resource_group"
  rgs    = var.rgs
}

module "vnets" {
  depends_on = [module.rgs]
  source = "../../modules/azurerm_virtual_network"
  vnets  = var.vnets
}

module "subnets" {
  depends_on = [module.vnets]
  source  = "../../modules/azurerm_subnet"
  subnets = var.subnets
}

module "pips" {
  depends_on = [module.rgs]
  source     = "../../modules/azurerm_public_ip"
  public_ips = var.public_ips
}

module "vms" {
  depends_on = [module.subnets, module.pips]
  source = "../../modules/azurerm_virtual_machine"
  vms    = var.vms
}