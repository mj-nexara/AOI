# invoke-module.ps1
# Location: AOI/NexaraSovereign/modules/

param (
    [string]$ModuleName,
    [switch]$DryRun,
    [switch]$LogInvocation
)

Write-Host "🔧 Invoking module: $ModuleName"

if ($DryRun) {
    Write-Host "🧪 Dry run enabled. No changes will be made."
}

if ($LogInvocation) {
    $logPath = "$PSScriptRoot\..\changelog.md"
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
    Add-Content -Path $logPath -Value "## [$timestamp] Invoked module: $ModuleName"
    Write-Host "📜 Invocation logged in changelog."
}
