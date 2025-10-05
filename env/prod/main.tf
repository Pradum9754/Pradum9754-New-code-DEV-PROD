module "rg-mb" {
  source      = "../../modules/resource-group"
  child-rg-mv = var.rgs-pm
}

module "stg-mb" {
  depends_on  = [module.rg-mb]
  source      = "../../modules/storage_account"
  child-stg-v = var.stg-pm
}

module "vnet-mb" {
  depends_on   = [module.rg-mb]
  source       = "../../modules/virtual-network"
  child-vnet-v = var.vnet-pm

}

module "subnet-pm" {
  depends_on = [module.vnet-mb]
  source     = "../../modules/subnet"
  subnets    = var.subnet-pv
}

module "vm-pm" {
  depends_on = [module.subnet-pm]
  source     = "../../modules/virtual-machine"
  child-vm-v = var.vm-pv
}