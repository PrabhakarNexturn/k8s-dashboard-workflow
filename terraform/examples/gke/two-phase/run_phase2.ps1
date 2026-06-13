param(
  [string]$KubeconfigPath = "phase1/kubeconfig"
)

Write-Host "Running Terraform phase2 for GKE (deploy grafana + dashboards)"
Push-Location -Path (Join-Path $PSScriptRoot "phase2")
terraform init
terraform apply -var "kubeconfig_path=$KubeconfigPath" -auto-approve
Pop-Location
