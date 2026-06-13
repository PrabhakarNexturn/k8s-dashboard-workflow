apiVersion: v1
clusters:
- cluster:
    server: https://${endpoint}
    certificate-authority-data: ${ca}
  name: ${name}
contexts:
- context:
    cluster: ${name}
    user: ${name}
  name: ${name}
current-context: ${name}
kind: Config
preferences: {}
users:
- name: ${name}
  user:
    exec:
      apiVersion: client.authentication.k8s.io/v1beta1
      command: gcloud
      args:
        - auth
        - print-access-token
