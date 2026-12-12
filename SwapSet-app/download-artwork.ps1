$ErrorActionPreference = 'Stop'
Set-Location $PSScriptRoot
$dest = Join-Path $PSScriptRoot 'assets/exercises'
New-Item -ItemType Directory -Force $dest | Out-Null
$slugs = @(
  'assisted-pull-up',
  'banded-face-pull',
  'banded-lat-pulldown',
  'banded-row',
  'barbell-row',
  'bent-over-rear-delt-raise',
  'chin-up',
  'close-grip-lat-pulldown',
  'dumbbell-bent-over-row',
  'dumbbell-pullover',
  'dumbbell-row',
  'face-pull',
  'lat-pulldown',
  'neutral-grip-pull-up',
  'pendlay-row',
  'pull-up',
  'seated-cable-row',
  'single-arm-cable-row',
  'straight-arm-pulldown'
)
$failed = @()
foreach ($slug in $slugs) {
  $out = Join-Path $dest ($slug + '.svg')
  if (Test-Path $out) { continue }
  try {
    $url = 'https://alexmollard.github.io/Open-Exercise-Art/svg/' + $slug + '.svg'
    $r = Invoke-WebRequest -UseBasicParsing -Uri $url -TimeoutSec 20
    if ($r.Content -notmatch '<svg[\s>]') { throw 'Response is not SVG' }
    [System.IO.File]::WriteAllText($out, $r.Content, [System.Text.UTF8Encoding]::new($false))
    Write-Host "Saved $slug"
  } catch { $failed += $slug; Write-Warning "Could not save $slug" }
}
Write-Host "Downloaded or cached: $($slugs.Count - $failed.Count)/$($slugs.Count)."
if ($failed.Count) { Write-Warning 'Unavailable images will use hosted artwork or equipment icons.' }
