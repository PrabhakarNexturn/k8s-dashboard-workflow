provider "google" {
  project = var.gcp_project
  region  = var.gke_location
}

module "gke_cluster" {
  source       = "../../../../modules/gke-cluster"
  cluster_name = var.cluster_name
  location     = var.gke_location
  node_count   = var.node_count
  machine_type = var.machine_type
}

resource "local_file" "kubeconfig" {
  content = templatefile("${path.module}/templates/gke_kubeconfig.tpl", {
    endpoint = module.gke_cluster.endpoint
    ca       = module.gke_cluster.cluster_ca_certificate
    name     = module.gke_cluster.name
    project  = var.gcp_project
    zone     = var.gke_location
  })
  filename = "${path.module}/kubeconfig"
}

output "kubeconfig_path" {
  value = local_file.kubeconfig.filename
}
