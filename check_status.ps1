Write-Host "Nombre del equipo: $env:COMPUTERNAME"

$ip = Get-NetIPAddress -AddressFamily IPv4 | Where-Object { $_.InterfaceAlias -notlike "*Loopback*" } | Select-Object -ExpandProperty IPAddress | Select-Object -Skip 1 -First 1
Write-Host "IP Local: $ip"

$disk = Get-PSDrive C | Select-Object Used, Free
$total = [math]::round(($disk.Used + $disk.Free) / 1GB, 2)
$free = [math]::round(($disk.Free) / 1GB, 2)
$used = [math]::round(($disk.Used) / 1GB, 2)

Write-Host "Espacio en disco:"
Write-Host "Total: $total GB Usado: $used GB Libre $free GB"