# Kubernetes Dashboard (built-in)

This folder contains helper artifacts to deploy the Kubernetes built-in Dashboard (the cluster web UI), not Grafana/Prometheus.

Files
- `admin-user.yaml` — `ServiceAccount` + `ClusterRoleBinding` for an admin token (use for testing only).
- `deploy.sh` — small script that applies the upstream recommended manifest and the admin user.

Quick deploy (with authenticated kubeconfig)

```bash
cd k8s/kubernetes-dashboard
chmod +x deploy.sh
./deploy.sh

# Get a token (kubernetes >= 1.24)
kubectl -n kubernetes-dashboard create token admin-user
```

Security notes
- The `admin-user` ServiceAccount binds `cluster-admin` — this is highly privileged and should only be used for testing.
- For production, create an OIDC-backed user or use RBAC with least privilege and expose the Dashboard via secure ingress with authentication.
- Consider disabling the admin token and enabling read-only roles for regular users.

Accessing the dashboard
- Local proxy (recommended for short-term access): `kubectl proxy` then open `http://localhost:8001/api/v1/namespaces/kubernetes-dashboard/services/https:kubernetes-dashboard:/proxy/`
- Or create a secure Ingress + authentication layer (recommended for long-term access).
