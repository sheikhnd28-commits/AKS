module "infra" {
  source = "../module"

  rg1  = var.rg_name
  aks1 = var.aks_name
}