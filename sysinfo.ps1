$c = "$([char]27)[38;2;139;164;176m"
$os = Get-CimInstance Win32_OperatingSystem
$cpu = (Get-CimInstance Win32_Processor | Measure-Object LoadPercentage -Average).Average
$ram = $os.TotalVisibleMemorySize / 1MB
$ramUsed = $ram - $os.FreePhysicalMemory / 1MB
$page = Get-CimInstance Win32_PageFileUsage | Select-Object -First 1
$swap = $page.AllocatedBaseSize / 1KB
$swapUsed = $page.CurrentUsage / 1KB
$d = Get-PSDrive C
$disk = ($d.Used + $d.Free) / 1GB
$diskUsed = $d.Used / 1GB
$up = (Get-Date) - $os.LastBootUpTime
$ip = (Get-NetIPConfiguration | Where-Object IPv4DefaultGateway | Select-Object -First 1).IPv4Address.IPAddress
$bat = (Get-CimInstance Win32_Battery | Select-Object -First 1).EstimatedChargeRemaining

function Line($name, $text) { "$c│ {0,-8} │ {1,-45} │" -f $name, $text }
function Bar($name, $text, $used, $total) {
    $n = 0
    if ($total -gt 0) { $n = [int][math]::Round(20 * $used / $total) }
    Line $name ("{0,-23}[{1}]" -f $text, (("■" * $n) + (" " * (20 - $n))))
}

"$c╭" + ("─" * 10) + "┬" + ("─" * 47) + "╮"
Bar "CPU" ("{0:N0}%" -f $cpu) $cpu 100
Bar "RAM" ("{0:N1}/{1:N0}GB" -f $ramUsed, $ram) $ramUsed $ram
Bar "SWAP" ("{0:N1}/{1:N0}GB" -f $swapUsed, $swap) $swapUsed $swap
Bar "DISK" ("{0:N0}/{1:N0}GB" -f $diskUsed, $disk) $diskUsed $disk
Line "UPTIME" ("{0}d {1}h {2}m     IP {3}" -f $up.Days, $up.Hours, $up.Minutes, $ip)
Line "••••••" ("BAT {0}%     {1}     {2} processes" -f $bat, $env:USERNAME, (Get-Process).Count)
"$c╰" + ("─" * 10) + "┴" + ("─" * 47) + "╯"
