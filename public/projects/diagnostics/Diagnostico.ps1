# BA System Diagnostics - Windows PowerShell 5.1+
$ErrorActionPreference = 'Stop'
function Read-Safe($Class) {
    try { Get-CimInstance -ClassName $Class -ErrorAction Stop } catch { Write-Warning "No disponible: $Class" }
}
function GB($n) { [math]::Round($n / 1GB, 2) }
$os = Read-Safe Win32_OperatingSystem
$pc = Read-Safe Win32_ComputerSystem
$cpu = @(Read-Safe Win32_Processor)
$ram = @(Read-Safe Win32_PhysicalMemory)
$disks = @(Read-Safe Win32_LogicalDisk | Where-Object DriveType -eq 3)
$gpu = @(Read-Safe Win32_VideoController)
$battery = @(Read-Safe Win32_Battery)
$net = @(Read-Safe Win32_NetworkAdapterConfiguration | Where-Object IPEnabled)
$report = [ordered]@{
 Fecha = (Get-Date -Format 'yyyy-MM-dd HH:mm:ss')
 Sistema = @($os | Select-Object Caption,Version,OSArchitecture,LastBootUpTime)
 Equipo = @($pc | Select-Object Manufacturer,Model,@{n='RAM_GB';e={GB $_.TotalPhysicalMemory}})
 CPU = @($cpu | Select-Object Name,NumberOfCores,NumberOfLogicalProcessors,MaxClockSpeed)
 RAM = @($ram | Select-Object @{n='Capacidad_GB';e={GB $_.Capacity}},Speed,ConfiguredClockSpeed)
 MemoriaActual = @($os | Select-Object @{n='Total_GB';e={[math]::Round($_.TotalVisibleMemorySize / 1MB,2)}},@{n='Libre_GB';e={[math]::Round($_.FreePhysicalMemory / 1MB,2)}})
 Discos = @($disks | Select-Object DeviceID,FileSystem,@{n='Total_GB';e={GB $_.Size}},@{n='Libre_GB';e={GB $_.FreeSpace}},@{n='Libre_pct';e={if($_.Size){[math]::Round(100*$_.FreeSpace/$_.Size,1)}}})
 Graficos = @($gpu | Select-Object Name,DriverVersion)
 Bateria = @($battery | Select-Object Name,EstimatedChargeRemaining,BatteryStatus)
 Red = @($net | Select-Object Description,DHCPEnabled,IPAddress,DefaultIPGateway,DNSServerSearchOrder)
}
$enc = { param($s) [System.Net.WebUtility]::HtmlEncode([string]$s) }
$sections = foreach($key in $report.Keys){
 $value = $report[$key]
 if($key -eq 'Fecha'){continue}
 $body = if(@($value).Count -gt 0){ ($value | Format-List * | Out-String -Width 150).Trim() } else {'No disponible o no aplica'}
 "<section><h2>$key</h2><pre>$(& $enc $body)</pre></section>"
}
$html = @"
<!doctype html><html lang="es"><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1"><title>BA System Diagnostics</title><style>body{background:#0b1320;color:#e8f1fa;font:16px system-ui;margin:0;padding:32px}main{max-width:1050px;margin:auto}h1{font-size:38px;margin:0}h2{color:#70d9ed;font-size:18px}small{color:#a4b3c8}.grid{display:grid;grid-template-columns:repeat(auto-fit,minmax(min(100%,420px),1fr));gap:16px;margin-top:28px}section{background:#142235;border:1px solid #30435c;border-radius:14px;padding:18px}pre{white-space:pre-wrap;overflow-wrap:anywhere;font:13px Consolas,monospace;line-height:1.6}footer{margin-top:25px;color:#a4b3c8}</style><main><small>BA SYSTEMS / TECHNICAL AUDIT</small><h1>System Diagnostics</h1><p>Informe local de inventario y diagnostico | $($report.Fecha)</p><div class="grid">$($sections -join "`n")</div><footer>La carga de bateria no equivale a su salud. El espacio libre no determina el estado fisico del disco. Datos de red privados: no publicar sin anonimizar.</footer></main></html>
"@
$stamp = Get-Date -Format 'yyyyMMdd-HHmmss-fff'
$path = Join-Path $PSScriptRoot "Informe-$stamp.html"
$html | Set-Content -LiteralPath $path -Encoding UTF8
Write-Host "Informe creado: $path" -ForegroundColor Cyan
Start-Process $path
