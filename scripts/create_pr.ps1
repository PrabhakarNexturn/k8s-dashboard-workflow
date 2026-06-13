param(
  [string]$BranchName = "add/dashboards-workflows"
)

Write-Host "Creating branch $BranchName and pushing to origin..."
git checkout -b $BranchName
git add .
git commit -m "Add dashboards workflows and Terraform examples"
git push -u origin $BranchName

if (Get-Command gh -ErrorAction SilentlyContinue) {
  gh pr create --title "Add dashboards workflows and Terraform examples" --body-file .github/prs/0001-deploy-dashboards-workflows.md
} else {
  Write-Host "GitHub CLI 'gh' not found. Open a PR via the GitHub web UI."
}
