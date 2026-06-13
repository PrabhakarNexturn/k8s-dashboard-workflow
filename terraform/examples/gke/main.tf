provider "google" {
  project = var.gcp_project
  region  = var.gke_location
}

module "gke_cluster" {
  source       = "../../modules/gke-cluster"
  cluster_name = var.cluster_name
  location     = var.gke_location
  node_count   = var.node_count
  machine_type = var.machine_type
}

resource "null_resource" "deploy_grafana" {
  provisioner "local-exec" {
    command = <<EOT
gcloud container clusters get-credentials ${module.gke_cluster.cluster_name} --zone ${var.gke_location} --project ${var.gcp_project}
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm upgrade --install grafana grafana/grafana --namespace monitoring --create-namespace -f ../../charts/grafana-values.yaml
kubectl apply -f ../../k8s/dashboards/
EOT
  }

  depends_on = [module.gke_cluster]
}
