Title: Add GitHub Actions workflows and Terraform examples for cluster dashboards

Summary
-------
This branch adds GitHub Actions workflows to deploy Grafana and apply dashboard manifests to AKS, EKS, and GKE, plus Terraform modules and examples that provision clusters and demonstrate post-provision dashboard deployment.

Files changed (high level)
- `.github/workflows/deploy-dashboards-aks.yml`
- `.github/workflows/deploy-dashboards-eks.yml`
- `.github/workflows/deploy-dashboards-gke.yml`
- `terraform/modules/grafana/*`
- `terraform/modules/aks-cluster/*`
- `terraform/examples/*`
- `charts/grafana-values.yaml`
- `k8s/dashboards/sample-dashboard.json`

How to push this branch and open a PR locally
------------------------------------------------
If you have `git` and `gh` (GitHub CLI) installed, run:

```powershell
git checkout -b add/dashboards-workflows
git add .
git commit -m "Add dashboards workflows and Terraform examples"
git push -u origin add/dashboards-workflows
gh pr create --title "Add dashboards workflows and Terraform examples" --body-file .github/prs/0001-deploy-dashboards-workflows.md --assignee @me
```

If you don't have `gh`, push the branch and open a PR in the GitHub web UI:

```powershell
git checkout -b add/dashboards-workflows
git add .
git commit -m "Add dashboards workflows and Terraform examples"
git push -u origin add/dashboards-workflows
# then open the repo in your browser and create a PR
```

Notes
-----
- This branch includes `local-exec` steps in Terraform examples to run cloud CLIs (`az`, `aws`, `gcloud`) to fetch kubeconfig and deploy Helm charts. Consider a two-phase Terraform apply to avoid `local-exec` where possible.
- See `.github/workflows/*` for CI examples and `terraform/modules/grafana` for the Helm-based Grafana module.

Reviewers: @devops @platform
