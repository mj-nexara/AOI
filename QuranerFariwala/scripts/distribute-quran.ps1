# distribute-quran.ps1
# Purpose: Log and validate Quran distribution metadata
# Location: AOI/QuranerFariwala/scripts/

$logPath = "$PSScriptRoot\..\distribution-log.csv"
$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$recipient = Read-Host "Enter recipient name"
$location = Read-Host "Enter distribution location"
$notes = Read-Host "Any notes (optional)"

$entry = "$timestamp,$recipient,$location,$notes"
Add-Content -Path $logPath -Value $entry
Write-Host "📜 Distribution logged successfully."
