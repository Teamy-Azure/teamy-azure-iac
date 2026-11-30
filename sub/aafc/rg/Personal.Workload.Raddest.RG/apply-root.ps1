#Requires -Version 5.1
param(
  [Parameter(Mandatory = $true)]
  [string]$Root,
  [switch]$Kubernetes,
  [string]$DefaultAcmeServer
)

$ErrorActionPreference = 'Stop'

$previousSubscriptionId = $env:ARM_SUBSCRIPTION_ID
$previousKubeConfigPath = $env:TF_VAR_kube_config_path
$previousAcmeServer = $env:TF_VAR_acme_server
try {
  # The Azure backend already supplies the tenant selector.
  Remove-Item Env:ARM_SUBSCRIPTION_ID -ErrorAction SilentlyContinue

  if ($Kubernetes) {
    $kubeConfig = $previousKubeConfigPath
    if ([string]::IsNullOrWhiteSpace($kubeConfig)) {
      $kubeConfig = Join-Path $PSScriptRoot '../../../../ignore/deployments/Personal.Core.AKS.RG/credentials/Personal-AKS.kubeconfig'
    }
    if (-not (Test-Path -LiteralPath $kubeConfig -PathType Leaf)) {
      throw "Personal-AKS kubeconfig not found at $kubeConfig."
    }
    $env:TF_VAR_kube_config_path = (Resolve-Path -LiteralPath $kubeConfig).Path
  }

  if ($DefaultAcmeServer -and [string]::IsNullOrWhiteSpace($previousAcmeServer)) {
    $env:TF_VAR_acme_server = $DefaultAcmeServer
  }

  tofu "-chdir=$Root" init -reconfigure -input=false
  if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

  tofu "-chdir=$Root" apply
  exit $LASTEXITCODE
} finally {
  $env:ARM_SUBSCRIPTION_ID = $previousSubscriptionId
  $env:TF_VAR_kube_config_path = $previousKubeConfigPath
  $env:TF_VAR_acme_server = $previousAcmeServer
}
