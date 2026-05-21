resource "azurerm_resource_group" "rg" {
  for_each =  var.rg1
  name = each.value.name
  location = each.value.location
}

resource "azurerm_kubernetes_cluster" "aks" {
  for_each = var.aks1

  name                = each.value.name
  depends_on = [ azurerm_resource_group.rg ]
  location            = each.value.location
  resource_group_name = each.value.resource_group_name
  dns_prefix          = "sonuaks1"

  default_node_pool {
    name       = "default"
    node_count = 1
    vm_size    =  "Standard_D2s_v3"
  }

  identity {
    type = "SystemAssigned"
  }
}