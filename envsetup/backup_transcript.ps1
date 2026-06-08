# PreCompact safety net (Windows / PowerShell version).
# If you're on Windows, point the PreCompact hook in .claude/settings.json at this script instead:
#   "command": "powershell -NoProfile -ExecutionPolicy Bypass -File envsetup/backup_transcript.ps1"
$payload = [Console]::In.ReadToEnd()
try { $obj = $payload | ConvertFrom-Json } catch { exit 0 }
$transcript = $obj.transcript_path
if (-not $transcript -or -not (Test-Path $transcript)) { exit 0 }
$backupDir = Join-Path $env:USERPROFILE ".claude\transcript-backups"
New-Item -ItemType Directory -Force -Path $backupDir | Out-Null
$stamp = Get-Date -Format "yyyyMMdd_HHmmss"
$name = [IO.Path]::GetFileNameWithoutExtension($transcript)
Copy-Item $transcript (Join-Path $backupDir "${name}_${stamp}.jsonl")
exit 0
