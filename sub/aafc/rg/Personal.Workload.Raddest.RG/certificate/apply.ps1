#Requires -Version 5.1

& (Join-Path $PSScriptRoot '../apply-root.ps1') -Root $PSScriptRoot -Kubernetes -DefaultAcmeServer 'https://acme-v02.api.letsencrypt.org/directory'
exit $LASTEXITCODE
