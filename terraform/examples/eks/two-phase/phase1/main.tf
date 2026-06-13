provider "aws" {
  region = var.aws_region
}

module "eks_cluster" {
  source = "../../../../modules/eks-cluster"

  cluster_name    = var.cluster_name
  cluster_version = var.cluster_version
  vpc_id          = var.vpc_id
  subnets         = var.subnets
  node_groups     = var.node_groups
}

resource "local_file" "kubeconfig" {
  content  = templatefile("${path.module}/templates/eks_kubeconfig.tpl", {
    endpoint = module.eks_cluster.cluster_endpoint
    ca       = module.eks_cluster.kubeconfig_cluster_certificate_authority_data
    name     = module.eks_cluster.cluster_id
    region   = var.aws_region
  })
  filename = "${path.module}/kubeconfig"
}

output "kubeconfig_path" {
  value = local_file.kubeconfig.filename
}
