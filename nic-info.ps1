
Write-Host "Network information"
Write-Host "--------------------"

Write-Host "IP address:"
ipconfig

Write-Host "Network adapters:"
Get-NetAdapter

Write-Host "DNS information:"
Get-DnsClientServerAddress
