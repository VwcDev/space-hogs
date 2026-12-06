@echo off
setlocal

:: space-hogs.cmd [folder] [count]
:: "Where did my disk space go?" - biggest folders (one level down)
:: and biggest files anywhere under the folder.
::
::   space-hogs             (C:\ , top 15)
::   space-hogs D:\ 30

set "DIR=%~1"
if "%DIR%"=="" set "DIR=%SystemDrive%\"
set "TOP=%~2"
if "%TOP%"=="" set "TOP=15"
if not exist "%DIR%\" (
    echo folder not found: %DIR%
    exit /b 1
)

echo scanning %DIR% - can take a minute on a full drive...
powershell -NoProfile -Command ^
  "$root = (Resolve-Path -LiteralPath $env:DIR).Path; $top = [int]$env:TOP;" ^
  "$all = Get-ChildItem -LiteralPath $root -Recurse -File -Force -ErrorAction SilentlyContinue;" ^
  "$rl = $root.TrimEnd('\').Length + 1;" ^
  "$byDir = $all | Group-Object { $r = $_.FullName.Substring($rl); if ($r.Contains('\')) { $r.Split('\')[0] } else { '(files in root)' } } | ForEach-Object { [pscustomobject]@{ GB = [math]::Round(($_.Group | Measure-Object Length -Sum).Sum/1GB, 2); Files = $_.Count; Folder = $_.Name } } | Sort-Object GB -Descending | Select-Object -First $top;" ^
  "''; '  BIGGEST FOLDERS'; $byDir | Format-Table -AutoSize | Out-String -Width 200;" ^
  "'  BIGGEST FILES'; $all | Sort-Object Length -Descending | Select-Object -First $top | ForEach-Object { '  {0,9:N2} GB  {1}' -f ($_.Length/1GB), $_.FullName };" ^
  "''; '  total scanned: {0:N1} GB in {1:N0} files' -f (($all | Measure-Object Length -Sum).Sum/1GB), $all.Count"
exit /b 0
