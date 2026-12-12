# --- CD Launcher (Daemon Tools, full redbook audio) ---
$L = "C:\Games\Tarzan\launch.log"
function Log($m) { Add-Content $L ((Get-Date -Format "HH:mm:ss") + "  " + $m) }
"" | Set-Content $L
try {
  Log "inicio (lanzado por Steam)"
  $cl = "C:\Program Files\DAEMON Tools Lite\DTCommandLine.exe"
  if (-not (Test-Path $cl)) { Log "DTCommandLine NO EXISTE"; exit }
  Log "DTCommandLine ok"
  $vol = Get-Volume -DriveLetter D -ErrorAction SilentlyContinue
  if ($vol -and $vol.FileSystemLabel -eq "TARZANAG") {
    Log "CD ya montado en D:"
  } else {
    Log "set_count..."
    & $cl --set_count --type dt --number 1 2>&1 | Out-String | ForEach-Object { Log ("  set_count: " + $_.Trim()) }
    Start-Sleep -Seconds 2
    $raw = (& $cl --get_letter --type dt --number 0 2>&1 | Out-String).Trim()
    Log ("  get_letter: [" + $raw + "]")
    $letter = ($raw -split ":")[-1].Trim()
    Log ("  letter parseada: [$letter]")
    & $cl --mount_to --letter $letter --path "C:\Games\Tarzan\ISO\TARZANAG.cue" 2>&1 | Out-String | ForEach-Object { Log ("  mount_to: " + $_.Trim()) }
    Start-Sleep -Seconds 3
  }
  $vol2 = Get-Volume -DriveLetter D -ErrorAction SilentlyContinue
  Log ("D: despues = [" + $vol2.FileSystemLabel + "]")
  Log "lanzando tarzan.exe (con -Wait: Steam rastrea el proceso para Steam Input)..."
  Start-Process "C:\Games\Tarzan\tarzan.exe" -WorkingDirectory "C:\Games\Tarzan" -Wait
  Log "el juego termino - desmontando CD"
  & $cl --unmount --letter "D" 2>&1 | Out-String | ForEach-Object { Log ("  unmount: " + $_.Trim()) }
  Log "fin limpio"
} catch {
  Log ("EXCEPCION: " + $_.Exception.Message)
}
