# Citation X Stream Deck profiles - installer (current user, no administrator rights needed).
# Start it with Install.cmd. It installs the fonts, copies the artwork and the script into PilotsDeck, installs the
# profile for each Stream Deck + / + XL it finds, and maps them to the FlightFX Citation X (aircraft string msfsffx-c750).
# Everything it replaces is moved to %APPDATA%\Elgato\StreamDeck\_backup\<date> first.
$ErrorActionPreference = 'Stop'
$here    = $PSScriptRoot
$sd      = Join-Path $env:APPDATA 'Elgato\StreamDeck'
$plugin  = Join-Path $sd 'Plugins\com.extension.pilotsdeck.sdPlugin'
$profV3  = Join-Path $sd 'ProfilesV3'
$backup  = Join-Path $sd ('_backup\' + (Get-Date -Format 'yyyy-MM-dd_HHmmss'))
$utf8    = New-Object System.Text.UTF8Encoding($false)
$aircraft = 'msfsffx-c750'
# device type in PilotsDeck's DeviceInfo.json -> profile folder(s) in this package, Stream Deck model, mapped to the aircraft
$profiles = @(
  @{ Type = 13; Folders = @('Citation X XL'); Model = '20GBX9901'; DeckName = 'Stream Deck + XL'; Map = $true
     Label = 'the profile for the Stream Deck + XL' },
  @{ Type = 7;  Folders = @('Citation X +');  Model = '20GBD9901'; DeckName = 'Stream Deck +'; Map = $true
     Label = 'the profile for the Stream Deck +' },
  @{ Type = 7;  Folders = @('Citation X + Parts 1', 'Citation X + Parts 2', 'Citation X + Parts 3'); Model = '20GBD9901'
     DeckName = 'Stream Deck +'; Map = $false
     Label = 'the parts library for the Stream Deck + (every XL key and dial, to copy into your own pages)' }
)

function Step($t) { Write-Host ''; Write-Host $t.ToUpper() -ForegroundColor Cyan }
function Item($what, $state, $color = 'Gray') {   # checklist line: WHAT ........ STATE
  $w = $what.ToUpper(); Write-Host ('  ' + $w + ' ' + ('.' * [Math]::Max(3, 44 - $w.Length)) + ' ' + $state) -ForegroundColor $color
}
function Backup($path) {
  if (-not (Test-Path -LiteralPath $path)) { return }
  $rel = $path.Substring($sd.Length).TrimStart('\')
  $dst = Join-Path $backup $rel
  New-Item -ItemType Directory -Force -Path (Split-Path $dst) | Out-Null
  Move-Item -LiteralPath $path -Destination $dst -Force
}
function Fail($t) { Write-Host ''; Write-Host $t -ForegroundColor Red; exit 1 }
function ReadJson($path) { Get-Content -LiteralPath $path -Raw -Encoding UTF8 | ConvertFrom-Json }   # PS 5.1 reads ANSI otherwise
function Choose($what, $items) {   # one item, or the user picks one by number
  if (@($items).Count -le 1) { return @($items)[0] }
  Write-Host ''
  for ($i = 0; $i -lt @($items).Count; $i++) { Write-Host ("  {0}. {1}" -f ($i + 1), @($items)[$i].name) }
  do { $n = Read-Host "  $what - number" } until ($n -match '^\d+$' -and [int]$n -ge 1 -and [int]$n -le @($items).Count)
  return @($items)[[int]$n - 1]
}

Write-Host 'FLIGHTFX CITATION X - STREAM DECK PROFILES - INSTALLATION CHECKLIST' -ForegroundColor White

# --- PilotsDeck and Stream Deck ---------------------------------------------------------------
if (-not (Test-Path -LiteralPath $plugin)) { Fail "PilotsDeck is not installed ($plugin). Install PilotsDeck 0.9.8.0 or newer first." }
try {
  $ver = [version]((ReadJson (Join-Path $plugin 'version.json')).Version)
  if ($ver -lt [version]'0.9.8.0') { Item 'PilotsDeck' "$ver - 0.9.8.0 OR LATER REQUIRED FOR + XL" Yellow } else { Item 'PilotsDeck' "$ver - CHECKED" }
} catch { }
while (Get-Process StreamDeck -ErrorAction SilentlyContinue) {
  Write-Host ''
  Item 'Stream Deck' 'QUIT (tray icon -> Quit Stream Deck), then press Enter' Yellow
  Write-Host '  (or type C and Enter to close it now)'
  if ((Read-Host) -match '^[cC]') { Get-Process StreamDeck -ErrorAction SilentlyContinue | Stop-Process -Force; Start-Sleep 2 }
}
Item 'Stream Deck' 'QUIT - CHECKED'

# --- which decks -------------------------------------------------------------------------------
$decks = @()
$devInfo = Join-Path $plugin 'Profiles\DeviceInfo.json'
if (Test-Path -LiteralPath $devInfo) { $decks = @(ReadJson $devInfo | ForEach-Object { $_ }) }   # PS 5 passes a JSON array as one object
$todo = @($profiles | Where-Object { $t = $_.Type; @($decks | Where-Object { $_.type -eq $t }).Count -gt 0 })
if ($todo.Count -eq 0) {
  Item 'Stream Deck + / + XL' 'NOT KNOWN TO PILOTSDECK YET - all profiles offered' Yellow
  $todo = $profiles
}
if ($todo.Count -gt 1) {   # PilotsDeck remembers every deck it has seen, not only the connected ones: let the user choose
  Write-Host ''
  $todo = @($todo | Where-Object { (Read-Host "  Install $($_.Label)? [Y/n]") -notmatch '^[nN]' })
  if ($todo.Count -eq 0) { Fail 'No profile selected - nothing installed.' }
}

# --- fonts --------------------------------------------------------------------------------------
Step 'Fonts'
$fontDir = Join-Path $env:LOCALAPPDATA 'Microsoft\Windows\Fonts'
$fontReg = 'HKCU:\Software\Microsoft\Windows NT\CurrentVersion\Fonts'
$fonts = [ordered]@{
  'BarlowSemiCondensed-Bold.ttf'    = 'Barlow Semi Condensed Bold (TrueType)'
  'BarlowSemiCondensed-Regular.ttf' = 'Barlow Semi Condensed Regular (TrueType)'
  'ShareTech-Regular.ttf'           = 'Share Tech Regular (TrueType)'
}
New-Item -ItemType Directory -Force -Path $fontDir | Out-Null
if (-not (Test-Path $fontReg)) { New-Item -Path $fontReg -Force | Out-Null }
foreach ($f in $fonts.Keys) {
  if (Test-Path -LiteralPath (Join-Path $env:WINDIR "Fonts\$f")) { Item ($fonts[$f].Replace(' (TrueType)', '')) 'INSTALLED (all users)'; continue }
  $target = Join-Path $fontDir $f
  $src = Join-Path $here "Fonts\$f"
  $label = $fonts[$f].Replace(' (TrueType)', '')
  if (-not (Test-Path -LiteralPath $src)) { Item $label 'MISSING IN PACKAGE - extract the whole zip' Red; continue }
  if ((Test-Path -LiteralPath $target) -and ((Get-FileHash -LiteralPath $target).Hash -eq (Get-FileHash -LiteralPath $src).Hash)) { $state = 'INSTALLED (already)' }
  else {
    try { Copy-Item -LiteralPath $src -Destination $target -Force; $state = 'INSTALLED' }
    catch {   # a loaded font file is locked by Windows
      $why = if ($_.Exception -is [System.IO.IOException]) { 'IN USE' } else { $_.Exception.Message }
      Item $label "$why - existing copy kept" Yellow; continue
    }
  }
  New-ItemProperty -Path $fontReg -Name $fonts[$f] -Value $target -PropertyType String -Force | Out-Null
  Item $label $state
}

# --- artwork and script ---------------------------------------------------------------------------
Step 'Artwork and script'
New-Item -ItemType Directory -Force -Path (Join-Path $plugin 'Images\C750'), (Join-Path $plugin 'Scripts') | Out-Null
function Place($from, $to) {   # a file that differs from ours is kept in the backup before it is replaced
  if ((Test-Path -LiteralPath $to) -and ((Get-FileHash -LiteralPath $to).Hash -ne (Get-FileHash -LiteralPath $from).Hash)) { Backup $to }
  Copy-Item -LiteralPath $from -Destination $to -Force
}
$art = @(Get-ChildItem -LiteralPath (Join-Path $here 'PilotsDeck\Images\C750') -File)
foreach ($f in $art) { Place $f.FullName (Join-Path $plugin "Images\C750\$($f.Name)") }
Place (Join-Path $here 'PilotsDeck\Scripts\citx.lua') (Join-Path $plugin 'Scripts\citx.lua')
Item "Artwork Images\C750 ($($art.Count) files)" 'INSTALLED'
Item 'Script citx.lua' 'INSTALLED'

# --- profiles -------------------------------------------------------------------------------------
Step 'Profiles'
New-Item -ItemType Directory -Force -Path $profV3 | Out-Null
$installed = @()
$stage = Join-Path $sd ('_install_' + [guid]::NewGuid().ToString('N'))   # same drive as ProfilesV3: the swap is a rename
foreach ($p in $todo) { foreach ($folder in $p.Folders) {
  $src = Get-ChildItem -LiteralPath (Join-Path $here "Profiles\$folder") -Directory -Filter '*.sdProfile' | Select-Object -First 1
  if (-not $src) { Fail "Profiles\$folder is missing in the package - extract the whole zip." }
  $dst = Join-Path $profV3 $src.Name
  # the serial of this kind of deck, taken from the profiles Stream Deck already made for it; two decks of a kind: ask
  $serials = @(Get-ChildItem -LiteralPath $profV3 -Directory -Filter '*.sdProfile' | ForEach-Object {
      $m = Join-Path $_.FullName 'manifest.json'
      if (Test-Path -LiteralPath $m) { try { $j = ReadJson $m; if ($j.Device.Model -eq $p.Model -and $j.Device.UUID) { $j.Device.UUID } } catch { } }
    } | Sort-Object -Unique)
  $serial = ''
  if ($serials.Count -eq 1) { $serial = $serials[0] }
  elseif ($serials.Count -gt 1) {
    $pick = Choose "$($p.DeckName) for $folder (serial)" @($serials | ForEach-Object { [pscustomobject]@{ name = $_ } })
    $serial = $pick.name
  }
  # copy and check the new profile first, then swap it in; on failure the old one goes back
  $tmp = Join-Path $stage $src.Name
  New-Item -ItemType Directory -Force -Path $stage | Out-Null
  Copy-Item -LiteralPath $src.FullName -Destination $tmp -Recurse -Force
  $rootFile = Join-Path $tmp 'manifest.json'
  $root = ReadJson $rootFile
  $root.Device.UUID = $serial
  [IO.File]::WriteAllText($rootFile, ($root | ConvertTo-Json -Depth 10 -Compress), $utf8)
  $old = $null
  if (Test-Path -LiteralPath $dst) { Backup $dst; $old = Join-Path $backup ($dst.Substring($sd.Length).TrimStart('\')) }
  try { Move-Item -LiteralPath $tmp -Destination $dst }
  catch {
    if (Test-Path -LiteralPath $dst) { Remove-Item -LiteralPath $dst -Recurse -Force }
    if ($old) { Move-Item -LiteralPath $old -Destination $dst }
    Fail "$($root.Name) could not be installed ($($_.Exception.Message)); the previous profile is restored."
  }
  if ($p.Map) { $installed += @{ P = $p; Uuid = ($src.Name -replace '\.sdProfile$', '' -replace '-', '').ToUpper(); Name = $root.Name; Path = $root.PreconfiguredName } }
  if ($serial) { Item $root.Name "INSTALLED - $($p.DeckName)" }
  else { Item $root.Name 'INSTALLED - device not identified; if it does not show, import Profiles\*.streamDeckProfile' Yellow }
} }
if (Test-Path -LiteralPath $stage) { Remove-Item -LiteralPath $stage -Recurse -Force }

# --- automatic switching (PilotsDeck Profile Mapping) ---------------------------------------------
Step 'Automatic switching (PilotsDeck profile mapping)'
$mapFile = Join-Path $plugin 'Profiles\ProfileMappings.json'
$maps = @()
if (Test-Path -LiteralPath $mapFile) { $maps = @(ReadJson $mapFile | ForEach-Object { $_ }) }
$changed = $false
foreach ($i in $installed) {
  $deck = Choose "$($i.P.DeckName) for $($i.Name) (automatic switching)" @($decks | Where-Object { $_.type -eq $i.P.Type })
  if (-not $deck) { Item $i.Name 'NOT MAPPED - map later: Profile Manager -> Profile Mapping' Yellow; continue }
  $id = $deck.id.ToUpper()
  $mine = @($maps | Where-Object { $_.DeckId -eq $id -and ($_.ProfileUUID -eq $i.Uuid -or $_.ProfilePath -eq $i.Path) })
  if ($mine.Count -gt 0) {   # update: the user's settings on the existing mapping stay (switch back, other aircraft strings)
    $m = $mine[0]
    if ($m.ProfileName -ne $i.Name -or $m.ProfileUUID -ne $i.Uuid -or $m.ProfilePath -ne $i.Path) {
      $m.ProfileName = $i.Name; $m.ProfileUUID = $i.Uuid; $m.ProfilePath = $i.Path; $changed = $true
    }
    if (@($m.AircraftStrings) -notcontains $aircraft) { $m.AircraftStrings = @(@($m.AircraftStrings) + $aircraft); $changed = $true }
    if ($mine.Count -gt 1) { $maps = @($maps | Where-Object { $mine[1..($mine.Count - 1)] -notcontains $_ }); $changed = $true }
    Item "$($i.Name) mapping" "KEPT - $aircraft"
    continue
  }
  $maps += [pscustomobject][ordered]@{
    DeckId = $id; DeckName = $deck.name; DeckType = $i.P.Type
    ProfileName = $i.Name; ProfileUUID = $i.Uuid; ProfilePath = $i.Path
    DefaultProfile = $false; DefaultSimulator = -1; AircraftProfile = $true
    AircraftStrings = @($aircraft); SwitchBackProfile = $false
  }
  $changed = $true
  Item "$($i.Name) mapping" "SET - $aircraft"
}
if ($changed) {
  New-Item -ItemType Directory -Force -Path (Split-Path $mapFile) | Out-Null
  if (Test-Path -LiteralPath $mapFile) {   # a copy of the old file goes to this run's backup
    $bk = Join-Path $backup ($mapFile.Substring($sd.Length).TrimStart('\'))
    New-Item -ItemType Directory -Force -Path (Split-Path $bk) | Out-Null
    Copy-Item -LiteralPath $mapFile -Destination $bk -Force
  }
  $tmpMap = "$mapFile.new"   # written in full, then swapped in
  [IO.File]::WriteAllText($tmpMap, (ConvertTo-Json -InputObject @($maps) -Depth 10), $utf8)
  Move-Item -LiteralPath $tmpMap -Destination $mapFile -Force
}

# --- done -----------------------------------------------------------------------------------------
Write-Host ''
Write-Host 'INSTALLATION CHECKLIST COMPLETE' -ForegroundColor Green
if (Test-Path -LiteralPath $backup) { Item 'Replaced files' "MOVED TO $backup" }
Item 'MobiFlight WASM module' 'REQUIRED - INSTALLED BY PILOTSDECK INSTALLER'
Item 'FSUIPC7, free version' 'OPTIONAL - PAUSE key only'
$exe = Join-Path $env:ProgramFiles 'Elgato\StreamDeck\StreamDeck.exe'
if ((Test-Path -LiteralPath $exe) -and ((Read-Host 'Start Stream Deck now? [Y/n]') -notmatch '^[nN]')) { Start-Process $exe }
