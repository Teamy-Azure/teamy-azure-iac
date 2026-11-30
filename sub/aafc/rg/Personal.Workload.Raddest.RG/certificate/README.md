# Raddest bull-run certificate and route

Owns the namespace HTTP01 Issuer, host-specific HTTPS and HTTP fallback Ingresses,
and an exact-path HTTP redirect Ingress/Middleware for `raddest.ca/bull-run`. Runtime creates the
`raddest-website` namespace and `frontend` ClusterIP Service first. Shared
cert-manager and Traefik CRDs/admission must be ready before planning this root.

Supply `TF_VAR_kube_config_path` as an absolute private kubeconfig path and verify
its fixed `Personal-AKS` context. `TF_VAR_acme_server` retains the staging versus
production workflow: staging is the default, while the production ACME URL selects
`letsencrypt-prod` and its separate account-key Secret. A staging certificate is
not trusted public TLS.

HTTP01 validates the host through `/.well-known/acme-challenge/`, not through
`/bull-run`. The public hostname and port 80 must reach Personal Traefik before
issuance can complete. Cert-manager creates its own temporary solver Ingress;
the longer solver path takes precedence over the host's HTTP fallback. The
application's exact `/bull-run` redirect does not match that challenge. No route
sets an explicit priority that could override the solver.
Verify issuance, the redirect and the HTML response before public acceptance.

The HTTPS route uses `websecure`, with certificate Secret `raddest-ca-tls`. The
host-specific HTTPS and HTTP fallback routes cover `/` so this host cannot reach
the shared hostless NGINX hello route. NGINX returns 404 outside exact `/bull-run`,
including `/` and `/bull-run/`. Only exact `/bull-run` redirects from HTTP to HTTPS.
The fallback has no redirect middleware. These rules do not match subdomains;
the certificate covers only `raddest.ca`. DNS and retained zone ownership remain
separate. Check unrelated paths on both ports during acceptance.
