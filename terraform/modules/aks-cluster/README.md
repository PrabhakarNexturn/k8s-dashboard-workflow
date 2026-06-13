# AKS cluster module

Creates an Azure Resource Group and an AKS cluster.

Variables: `resource_group_name`, `cluster_name`, `location`, `node_count`, `node_vm_size`.

Outputs include `kube_admin_config_raw` which you can use to configure `kubectl`.
