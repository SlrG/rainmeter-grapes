# What Rainmeter has no measure for, as lines of "key=value".
#   net <adapter> <1 = ask for the public address>
#                   bytes since the start of the adapter, IPv6 and public address
#   updates         number of pending Windows updates (takes a while)
param([string]$what, [string]$adapter, [string]$public = '1')
$ErrorActionPreference = 'SilentlyContinue'
[Console]::OutputEncoding = New-Object Text.UTF8Encoding $false

if ($what -eq 'net') {
    "adapter=$adapter"
    $s = Get-NetAdapterStatistics -Name $adapter
    if ($s) { "total_down=$($s.ReceivedBytes)"; "total_up=$($s.SentBytes)" }
    # global addresses only (2000::/3), the lasting one before the temporary ones
    $a = Get-NetIPAddress -InterfaceAlias $adapter -AddressFamily IPv6 -AddressState Preferred |
        Where-Object { $_.IPAddress -match '^[23]' } |
        Sort-Object { $_.SuffixOrigin -eq 'Random' } | Select-Object -First 1
    if ($a) { "ip6=$($a.IPAddress)" }
    if ($public -eq '1') { $r = Invoke-WebRequest 'http://checkip.dyndns.org' -UseBasicParsing -TimeoutSec 10 }
    if ($r.Content -match '\d+\.\d+\.\d+\.\d+') { "public=$($Matches[0])" }
}
elseif ($what -eq 'updates') {
    $f = (New-Object -ComObject Microsoft.Update.Session).CreateUpdateSearcher().Search('IsInstalled=0 and IsHidden=0')
    if ($f) { "updates=$($f.Updates.Count)" }
}
