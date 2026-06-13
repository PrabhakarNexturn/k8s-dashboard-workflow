provider "azurerm" {
  features = {}
}

module "aks" {
  source              = "../../modules/aks-cluster"
  resource_group_name = var.resource_group_name
  cluster_name        = var.cluster_name
  location            = var.location
  node_count          = var.node_count
  node_vm_size        = var.node_vm_size
}

resource "null_resource" "deploy_grafana" {
  provisioner "local-exec" {
    command = <<EOT
az aks get-credentials --resource-group ${module.aks.resource_group_name} --name ${module.aks.cluster_name} --overwrite-existing
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm upgrade --install grafana grafana/grafana --namespace monitoring --create-namespace -f ../../charts/grafana-values.yaml
kubectl apply -f ../../k8s/dashboards/
EOT
  }

  depends_on = [module.aks]
}
