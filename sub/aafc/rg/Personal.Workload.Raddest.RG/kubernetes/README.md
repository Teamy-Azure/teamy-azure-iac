# Raddest website runtime

Creates the namespace, storage Secret, NGINX ConfigMap, Deployment and ClusterIP
Service on Personal-AKS. The existing Blob CSI driver mounts the private
`personalraddestwebsite/webcontent` container read-only. The `storage_account`
sibling owns the account and container. The [content root](../storage_account_content/)
uploads the site. This root reads the storage account key for the Kubernetes Secret.
Protect its state and plan files.

`apply.ps1` uses the repository's ignored Personal-AKS kubeconfig by default.
Set `TF_VAR_kube_config_path` to use another kubeconfig. The provider selects
the `Personal-AKS` context.
Deploy the RG and storage siblings and upload the build before rolling out NGINX.

NGINX serves the mounted `index.html` at the exact path `/bull-run`. Readiness
requests that same path. The built site's linked files are served under
`/chunks/`. Other paths, including `/` and `/bull-run/`, return 404.
ConfigMap changes alter the Pod template hash so NGINX reloads on rollout.

The upload root writes directly to Azure Blob Storage. The BlobFuse2 mount
disables kernel caching and revalidates file data and metadata immediately.
Stale file sizes can cause NGINX to truncate a newly uploaded page. NGINX sends
`Cache-Control: no-cache` so clients can reuse unchanged pages after validation.

Verify the mounted page and its linked review page through the private Service
after rollout. Check their content types and verify unrelated paths return 404.
The certificate sibling owns public routing. This root creates no Ingress,
public IP, DNS record, certificate, resource group or storage account.
