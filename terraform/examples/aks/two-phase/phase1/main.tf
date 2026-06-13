provider "azurerm" {
  features = {}
}

module "aks" {
  source              = "../../../../modules/aks-cluster"
  resource_group_name = var.resource_group_name
  cluster_name        = var.cluster_name
  location            = var.location
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
}

resource "local_file" "kubeconfig" {
  content  = module.aks.kube_admin_config_raw
  filename = "${path.module}/kubeconfig"
}

output "kubeconfig_path" {
  value = local_file.kubeconfig.filename
}
