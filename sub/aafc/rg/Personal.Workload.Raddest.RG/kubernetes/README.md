# Raddest website runtime

Creates the namespace, storage Secret, NGINX ConfigMap, Deployment and ClusterIP
Service on Personal-AKS. The existing Blob CSI driver mounts the private
`personalraddestwebsite/webcontent` container read-only. The storage sibling owns
the account, container and placeholder blob; this root only reads account metadata
and its key for the Kubernetes Secret. Protect its state and plan files.

Supply an absolute private kubeconfig path through `TF_VAR_kube_config_path`.
Verify that its fixed `Personal-AKS` context resolves to the intended cluster.
Deploy the RG and storage siblings first, including `bull-run.html`.

NGINX serves the mounted `bull-run.html` directly at the exact path `/bull-run`
with an HTML content type. Readiness requests that same path. `/`, `/bull-run/`
and other paths return 404; no prefix rewrite or slash redirect is required.
ConfigMap changes alter the Pod template hash so NGINX reloads on rollout.

Before public routing, verify the mounted page through this private Service,
including its body and content type, and verify unrelated paths remain 404.
The certificate sibling owns public routing. This root creates no Ingress,
public IP, DNS record, certificate, resource group or storage account.
