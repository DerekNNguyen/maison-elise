# Downloads photos, checks each opens, then creates the final ZIP and backup one folder up.
$photos = @{ hero='viq1MahJTp8'; plate='vpkQW7kB8IY'; craft='QuFOw-TjqGU'; chef='6jVutqtcgQs'; serve='9gjfxULJZOk'; host='o9qZRZbdHow'; room='mfnjX9SIOSU'; candle='5PNmURC73JQ'; detail='f2SHiPudWw0'; evening='O0toycp-Vd0'; table='Ro_TUH1cgA8' }
[Net.ServicePointManager]::SecurityProtocol = [Net.SecurityProtocolType]::Tls12
$ProgressPreference = 'SilentlyContinue'
Add-Type -AssemblyName System.Drawing
$dir = Join-Path $PSScriptRoot 'assets\images'
New-Item -ItemType Directory -Force $dir | Out-Null
$failed = 0
foreach ($name in $photos.Keys) {
  $out = Join-Path $dir "$name.jpg"
  $page = "https://unsplash.com/photos/$($photos[$name])"
  try {
    if (-not (Test-Path $out)) { Invoke-WebRequest "$page/download?force=true&w=1800" -OutFile $out -UseBasicParsing }
    ([Drawing.Image]::FromFile($out)).Dispose()
    Write-Host "OK     $name.jpg"
  } catch {
    Remove-Item $out -ErrorAction SilentlyContinue
    Write-Host "FAILED $name.jpg - save the photo from $page as $out"
    $failed++
  }
}
if ($failed) { Write-Host "$failed photo(s) missing. Fix them and run again."; return }
$up = Split-Path $PSScriptRoot -Parent
Compress-Archive $PSScriptRoot (Join-Path $up 'maison-elise.zip') -Force
$backup = Join-Path $up 'maison-elise-final-backup'
if (Test-Path $backup) { Write-Host "Backup already exists, left unchanged: $backup" } else { Copy-Item $PSScriptRoot $backup -Recurse }
Write-Host "Final ZIP and backup are in $up"
