#Requires -Version 5.1

& (Join-Path $PSScriptRoot '../apply-root.ps1') -Root $PSScriptRoot -Kubernetes
exit $LASTEXITCODE
