Write-Host "Running Terraform phase1 for EKS (create cluster and kubeconfig)"
Push-Location -Path (Join-Path $PSScriptRoot "phase1")
terraform init
terraform apply -auto-approve
Pop-Location
