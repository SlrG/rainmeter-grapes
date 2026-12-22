# What Rainmeter has no measure for, as lines of "key=value".
#   net <adapter> <1 = ask for the public address>
#                   name of the network, bytes since the start of the adapter, IPv6 and public address
#   cores           efficiency class of every thread, the highest is the fastest
#   startup <on|off>  start Rainmeter with Windows, for this user
#   colour <x,y,width,height,ratio> [file]
#                   ring and title colour that suit the desktop picture behind
#                   the widget, and its brightness. Place and size as parts of
#                   the screen (0 to 1), ratio = width / height of the screen
#   volumes         used and total bytes of the EFI and the recovery partition
#   network         used and total bytes and name of the network drives
#   updates         number of pending Windows updates (takes a while)
param([string]$what, [string]$adapter, [string]$public = '1')
$ErrorActionPreference = 'SilentlyContinue'
[Console]::OutputEncoding = New-Object Text.UTF8Encoding $false

# The way out, from the first stations to 1.1.1.1: nat=DS-Lite or nat=CGNAT if
# the provider shares the public address, else the number of routers with NAT
function Get-WayOut {
    $pings = foreach ($ttl in 1..6) {
        (New-Object Net.NetworkInformation.Ping).SendPingAsync('1.1.1.1', 2000, (New-Object byte[] 32),
            (New-Object Net.NetworkInformation.PingOptions $ttl, $true))
    }
    try { [void][Threading.Tasks.Task]::WaitAll($pings, 5000) } catch { }
    $levels = 0
    foreach ($p in $pings) {
        if ($p.Status -ne 'RanToCompletion' -or "$($p.Result.Status)" -notin 'TtlExpired', 'TimeExceeded', 'Success') { continue }
        $kind = Get-HopKind $p.Result.Address.GetAddressBytes()
        if ($kind -eq 'private') { $levels++ }
        elseif ($kind -eq 'public') { return "levels=$levels" }
        else { return "nat=$kind" }
    }
}

function Get-HopKind([byte[]]$a) {
    if ($a[0] -eq 192 -and $a[1] -eq 0 -and $a[2] -eq 0) { 'DS-Lite' }
    elseif ($a[0] -eq 100 -and $a[1] -ge 64 -and $a[1] -le 127) { 'CGNAT' }
    elseif ($a[0] -eq 10 -or ($a[0] -eq 172 -and $a[1] -ge 16 -and $a[1] -le 31) -or
        ($a[0] -eq 192 -and $a[1] -eq 168)) { 'private' }
    else { 'public' }
}

if ($what -eq 'net') {
    "adapter=$adapter"
    $n = Get-NetConnectionProfile -InterfaceAlias $adapter | Select-Object -First 1
    if ($n) { "name=$($n.Name)" }
    $s = Get-NetAdapterStatistics -Name $adapter
    if ($s) { "total_down=$($s.ReceivedBytes)"; "total_up=$($s.SentBytes)" }
    # global addresses only (2000::/3), the lasting one before the temporary ones
    $a = Get-NetIPAddress -InterfaceAlias $adapter -AddressFamily IPv6 -AddressState Preferred |
        Where-Object { $_.IPAddress -match '^[23]' } |
        Sort-Object { $_.SuffixOrigin -eq 'Random' } | Select-Object -First 1
    if ($a) { "ip6=$($a.IPAddress)" }
    if ($public -eq '1') { $r = Invoke-WebRequest 'http://checkip.dyndns.org' -UseBasicParsing -TimeoutSec 10 }
    if ($r.Content -match '\d+\.\d+\.\d+\.\d+') { "public=$($Matches[0])" }
    if ($public -eq '1') { Get-WayOut }
}
elseif ($what -eq 'updates') {
    $f = (New-Object -ComObject Microsoft.Update.Session).CreateUpdateSearcher().Search('IsInstalled=0 and IsHidden=0')
    if ($f) { "updates=$($f.Updates.Count)" }
}
elseif ($what -eq 'colour') {
    $file = if ($public -ne '1') { $public }
    if (-not $file) { $file = (Get-ItemProperty 'HKCU:\Control Panel\Desktop').WallPaper }
    if (-not $file) { return }   # a plain colour, no picture
    if (-not (Test-Path -LiteralPath $file)) { $file = "$env:APPDATA\Microsoft\Windows\Themes\TranscodedWallpaper" }
    Add-Type -AssemblyName System.Drawing
    $picture = [Drawing.Image]::FromFile($file)
    # what the screen shows of a picture that fills it, then the part of that
    $place = $adapter -split ',' | ForEach-Object { [double]::Parse($_, [Globalization.CultureInfo]::InvariantCulture) }
    $w = [Math]::Min($picture.Width, $picture.Height * $place[4])
    $h = $w / $place[4]
    $part = New-Object Drawing.RectangleF (($picture.Width - $w) / 2 + $place[0] * $w),
        (($picture.Height - $h) / 2 + $place[1] * $h), ($place[2] * $w), ($place[3] * $h)
    $small = New-Object Drawing.Bitmap 48, 48
    $g = [Drawing.Graphics]::FromImage($small)
    $g.InterpolationMode = 'HighQualityBilinear'
    $g.DrawImage($picture, (New-Object Drawing.RectangleF 0, 0, 48, 48), $part, 'Pixel')
    $g.Dispose()
    $picture.Dispose()

    # the hue with the most colour in it, in steps of 15 degrees
    $weight = New-Object 'double[]' 24
    $sum = 0; $bright = 0
    for ($x = 0; $x -lt 48; $x++) {
        for ($y = 0; $y -lt 48; $y++) {
            $c = $small.GetPixel($x, $y)
            $chroma = ([Math]::Max($c.R, [Math]::Max($c.G, $c.B)) - [Math]::Min($c.R, [Math]::Min($c.G, $c.B))) / 255
            $weight[[int][Math]::Floor($c.GetHue() / 15) % 24] += $chroma
            $sum += $chroma
            $bright += (0.299 * $c.R + 0.587 * $c.G + 0.114 * $c.B) / 255
        }
    }
    $best = 0; $most = -1
    for ($i = 0; $i -lt 24; $i++) {
        $w = $weight[$i] + ($weight[($i + 1) % 24] + $weight[($i + 23) % 24]) / 2
        if ($w -gt $most) { $most = $w; $best = $i }
    }
    $l = $weight[($best + 23) % 24]; $r = $weight[($best + 1) % 24]
    $hue = ($best + 0.5 + ($r - $l) / ($l + $weight[$best] + $r + 1e-9)) * 15
    $grey = $sum / (48 * 48) -lt 0.05

    # light enough to be read on the dark box, whatever the hue is
    function Get-Light([double]$hue, [double]$sat, [double]$want) {
        for ($light = 0.5; $light -lt 0.98; $light += 0.01) {
            $rgb = foreach ($n in 0, 8, 4) {
                $k = ($n + $hue / 30 + 12) % 12
                $light - $sat * [Math]::Min($light, 1 - $light) * [Math]::Max(-1, [Math]::Min($k - 3, [Math]::Min(9 - $k, 1)))
            }
            $lum = 0.2126 * [Math]::Pow($rgb[0], 2.2) + 0.7152 * [Math]::Pow($rgb[1], 2.2) + 0.0722 * [Math]::Pow($rgb[2], 2.2)
            if ($lum -ge $want) { break }
        }
        ($rgb | ForEach-Object { '{0:x2}' -f [int]($_ * 255) }) -join ''
    }
    'light={0:0}' -f ($bright / (48 * 48) * 100)
    if ($grey) { 'rings=dfe5ec'; 'titles=ffffff' }
    else { "rings=$(Get-Light $hue 0.75 0.42)"; "titles=$(Get-Light $hue 0.75 0.68)" }
}
elseif ($what -eq 'volumes') {
    $volumes = Get-CimInstance Win32_Volume -Filter 'DriveLetter IS NULL AND DriveType = 3'
    foreach ($p in Get-Partition | Where-Object { $_.Type -in 'System', 'Recovery' }) {
        $v = $volumes | Where-Object { $_.DeviceID -in $p.AccessPaths } | Select-Object -First 1
        if ($v.Capacity) { "$($p.Type.ToString().ToLower())=$($v.Capacity - $v.FreeSpace),$($v.Capacity)" }
    }
}
elseif ($what -eq 'network') {
    foreach ($d in Get-CimInstance Win32_LogicalDisk -Filter 'DriveType = 4') {
        $name = ($d.ProviderName -split '[\\/]' | Where-Object { $_ })[-1]
        # SecurStick (encrypted USB sticks) calls its drive just X
        if ($d.ProviderName -eq '\\127.0.0.1\DavWWWRoot\X') { $name = 'SecurStick' }
        # Windows gives the size of C: for WebDAV, better none than a wrong one
        $dav = $d.ProviderName -match 'DavWWWRoot|@SSL|^https?:|^\\\\[^\\]+@\d+'
        $size = if ($d.Size -and -not $dav) { "$($d.Size - $d.FreeSpace),$($d.Size)" } else { '?,?' }
        "$($d.DeviceID[0])=$size,$name"
    }
}
elseif ($what -eq 'cores') {
    $k = Add-Type -PassThru -Name Cpu -Namespace Grapes -MemberDefinition @'
[DllImport("kernel32.dll")] public static extern bool GetSystemCpuSetInformation(
    byte[] info, uint size, out uint needed, IntPtr process, uint flags);
'@
    $size = 0
    [void]$k::GetSystemCpuSetInformation($null, 0, [ref]$size, [IntPtr]::Zero, 0)
    $b = New-Object byte[] $size
    if ($k::GetSystemCpuSetInformation($b, $size, [ref]$size, [IntPtr]::Zero, 0)) {
        # entries with their size first; processor group at 12, number at 14, class at 18
        $threads = for ($o = 0; $o -lt $size; $o += [BitConverter]::ToUInt32($b, $o)) {
            [pscustomobject]@{ n = [BitConverter]::ToUInt16($b, $o + 12) * 64 + $b[$o + 14]; class = $b[$o + 18] }
        }
        'classes=' + (($threads | Sort-Object n | ForEach-Object { $_.class }) -join ',')
    }
}
elseif ($what -eq 'startup') {
    # the same name as the shortcut of Rainmeter itself, so there is only one
    $link = Join-Path ([Environment]::GetFolderPath('Startup')) 'Rainmeter.lnk'
    if ($adapter -eq 'on') {
        $exe = (Get-Process Rainmeter | Select-Object -First 1).Path
        if (-not $exe) { return }
        $s = (New-Object -ComObject WScript.Shell).CreateShortcut($link)
        $s.TargetPath = $exe
        $s.WorkingDirectory = Split-Path $exe
        $s.Save()
        # the task manager may have switched it off
        Remove-ItemProperty 'HKCU:\Software\Microsoft\Windows\CurrentVersion\Explorer\StartupApproved\StartupFolder' -Name 'Rainmeter.lnk' -ErrorAction SilentlyContinue
    }
    elseif ($adapter -eq 'off' -and (Test-Path -LiteralPath $link)) { Remove-Item -LiteralPath $link }
}
