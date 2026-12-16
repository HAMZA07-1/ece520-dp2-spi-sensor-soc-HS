# Opens PuTTY on the Zybo UART and saves a PNG of the PuTTY window each time
# a menu command finishes printing (output quiet for 1.5 s).
# Files: C:\ECE520_DP2_HS\screenshots\term_NN_<key>.png
#        C:\ECE520_DP2_HS\terminal_logs\putty_session.log
param([string]$Com = 'COM4')
$repo = 'C:\ECE520_DP2_HS'
$log  = "$repo\terminal_logs\putty_session.log"
$cap  = "$repo\scripts\capture_window.ps1"
Remove-Item $log -ErrorAction SilentlyContinue
$putty = 'C:\Program Files\PuTTY\putty.exe'
$p = Start-Process $putty -ArgumentList "-serial $Com -sercfg 115200,8,n,1,N -sessionlog `"$log`"" -PassThru
Start-Sleep 3
$n = 0; $lastLen = -1; $lastChange = Get-Date; $snapped = $true
while (-not $p.HasExited) {
    Start-Sleep -Milliseconds 300
    $len = 0
    if (Test-Path $log) { $len = (Get-Item $log).Length }
    if ($len -ne $lastLen) { $lastLen = $len; $lastChange = Get-Date; if ($len -gt 0) { $snapped = $false }; continue }
    if (-not $snapped -and ((Get-Date) - $lastChange).TotalMilliseconds -gt 1500) {
        $txt = Get-Content $log -Raw
        $m = [regex]::Matches($txt, 'Enter command \(h for help\): (\S)')
        $key = 'start'
        if ($m.Count -gt 0) { $key = $m[$m.Count - 1].Groups[1].Value }
        if ($txt -match '0x$' -or $txt -match '0x[0-9A-Fa-f]*$') { $key = "${key}_prompt" }
        $n++
        $out = "{0}\screenshots\term_{1:D2}_{2}.png" -f $repo, $n, $key
        & $cap -Title "$Com - PuTTY" -Out $out | Out-File -Append "$repo\logs\putty_autosnap.txt"
        $snapped = $true
    }
}
