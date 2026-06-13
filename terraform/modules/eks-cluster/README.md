# EKS Cluster Module

Wrapper around `terraform-aws-modules/eks/aws` to provision an EKS cluster and node groups.

Inputs:
- `cluster_name`, `cluster_version`, `vpc_id`, `subnets`, `node_groups`, `tags`

Outputs:
- `cluster_id`, `cluster_endpoint`
