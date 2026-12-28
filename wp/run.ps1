Get-ChildItem node_modules\electron | Select-Object -ExpandProperty Name; $e = (node -e "process.stdout.write(require(electron))"); "electron at $e"
foreach ($t in @(@("hide",""), @("hide","1"), @("show",""))) {
  $out = "$env:TEMP\o-$($t[0])-$($t[1]).json"; $env:OUT = $out; $env:FIX = $t[1]
  & wp\go\l.exe $t[0] $e "$PWD\wp\app"
  Start-Sleep 5
  $h = (Get-Process electron -ErrorAction SilentlyContinue | Where-Object { $_.MainWindowHandle -ne 0 } | Measure-Object).Count
  Start-Sleep 4
  "launcher=$($t[0]) fix=$($t[1]) app says: $(Get-Content $out -ErrorAction SilentlyContinue) processes with a visible main window: $h"
}
