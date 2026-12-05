# Windows victim static IP 10.10.10.20 (run in PowerShell Admin AFTER switching to vmbr9)
$a = (Get-NetAdapter | Where-Object Status -eq 'Up' | Select-Object -First 1).Name
Write-Host "Adapter: $a"
Get-NetIPAddress -InterfaceAlias $a -AddressFamily IPv4 -ErrorAction SilentlyContinue | Remove-NetIPAddress -Confirm:$false -ErrorAction SilentlyContinue
Remove-NetRoute -InterfaceAlias $a -DestinationPrefix 0.0.0.0/0 -Confirm:$false -ErrorAction SilentlyContinue
New-NetIPAddress -InterfaceAlias $a -IPAddress 10.10.10.20 -PrefixLength 24 -DefaultGateway 10.10.10.1
Set-DnsClientServerAddress -InterfaceAlias $a -ServerAddresses 10.10.10.1
New-NetFirewallRule -DisplayName "ICMPv4 In" -Protocol ICMPv4 -IcmpType 8 -Action Allow -ErrorAction SilentlyContinue | Out-Null
ipconfig /all
