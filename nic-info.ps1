
# Network Information Script

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "       NETWORK INFORMATION" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan

Write-Host "`nCOMPUTER NAME:" -ForegroundColor Yellow
$env:COMPUTERNAME

Write-Host "`nNETWORK ADAPTERS:" -ForegroundColor Yellow
Get-NetAdapter |
    Format-Table Name, InterfaceDescription, Status, MacAddress -AutoSize

Write-Host "`nIP CONFIGURATION:" -ForegroundColor Yellow
Get-NetIPConfiguration |
    Format-List InterfaceAlias, IPv4Address, IPv4DefaultGateway, DNSServer

Write-Host "`nIP ADDRESSES:" -ForegroundColor Yellow
Get-NetIPAddress -AddressFamily IPv4 |
    Format-Table InterfaceAlias, IPAddress, PrefixLength -AutoSize

Write-Host "`nDNS SERVERS:" -ForegroundColor Yellow
Get-DnsClientServerAddress -AddressFamily IPv4 |
    Format-Table InterfaceAlias, ServerAddresses -AutoSize

Write-Host "`nDEFAULT ROUTES:" -ForegroundColor Yellow
Get-NetRoute -DestinationPrefix "0.0.0.0/0" |
    Format-Table InterfaceAlias, NextHop, RouteMetric -AutoSize

Write-Host "`n==================================" -ForegroundColor Green
Write-Host "       INFORMATION COMPLETE" -ForegroundColor Green
Write-Host "==================================" -ForegroundColor Green
