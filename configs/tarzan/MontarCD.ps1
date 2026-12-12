# Mount helper: desmonta lo que haya y monta el CUE de Tarzan
$L = "C:\Games\Tarzan\mount.log"
function Log($m) { Add-Content $L ((Get-Date -Format "HH:mm:ss") + "  " + $m) }
"" | Set-Content $L
try {
  $cl = "C:\Program Files\DAEMON Tools Lite\DTCommandLine.exe"
  Log "helper iniciado"
  & $cl --unmount_all 2>&1 | Out-String | ForEach-Object { Log ("  unmount_all: " + $_.Trim()) }
  Start-Sleep -Seconds 2
  & $cl --set_count --type dt --number 1 2>&1 | Out-Null
  Start-Sleep -Seconds 2
  $raw = (& $cl --get_letter --type dt --number 0 2>&1 | Out-String).Trim()
  $letter = ($raw -split ":")[-1].Trim()
  Log ("drive: [$letter]")
  & $cl --mount_to --letter $letter --path "C:\Games\Tarzan\ISO\TARZANAG.cue" 2>&1 | Out-Null
  Start-Sleep -Seconds 3
  $v = Get-Volume -DriveLetter $letter -ErrorAction SilentlyContinue
  if ($v -and $v.FileSystemLabel -eq "TARZANAG") {
    Log ("OK: CD de Tarzan montado en " + $letter + ":")
  } else {
    Log "FALLO: el CD no quedo montado"
  }
} catch { Log ("EXCEPCION: " + $_.Exception.Message) }
