provider "aws" {
  region = var.aws_region
}

module "eks_cluster" {
  source = "../../modules/eks-cluster"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  vpc_id          = var.vpc_id
  subnets         = var.subnets
  node_groups     = var.node_groups
}

resource "null_resource" "deploy_grafana" {
  provisioner "local-exec" {
    command = <<EOT
aws eks update-kubeconfig --name ${module.eks_cluster.cluster_id} --region ${var.aws_region}
helm repo add grafana https://grafana.github.io/helm-charts
helm repo update
helm upgrade --install grafana grafana/grafana --namespace monitoring --create-namespace -f ../../charts/grafana-values.yaml
kubectl apply -f ../../k8s/dashboards/
EOT
  }

  depends_on = [module.eks_cluster]
}
