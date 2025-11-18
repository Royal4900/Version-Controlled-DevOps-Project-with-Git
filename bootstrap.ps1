param(
    [switch]$InstallTerraform,
    [switch]$InstallAzureCli
)

Write-Host "[Bootstrap] Starting Windows environment setup"

if ($InstallTerraform) {
    Write-Host "[Bootstrap] Installing Terraform via winget"
    winget install --id Hashicorp.Terraform -e --source winget
}

if ($InstallAzureCli) {
    Write-Host "[Bootstrap] Installing Azure CLI"
    winget install --id Microsoft.AzureCLI -e --source winget
}

Write-Host "[Bootstrap] Installing Pester (PowerShell testing framework)"
Install-Module -Name Pester -Force -Scope CurrentUser

Write-Host "[Bootstrap] Done"
