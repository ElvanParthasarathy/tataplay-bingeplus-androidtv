param(
    [Parameter(Mandatory = $true)][string]$Device,
    [string]$Adb = "adb",
    [string]$ListFile = "$PSScriptRoot\disabled-packages.txt"
)

$ErrorActionPreference = "Stop"

# Home guard: refuse to disable the operator launcher unless an alternate Home is active.
$homeOut = & $Adb -s $Device shell dumpsys activity activities 2>$null
if (-not ($homeOut -match "com\.iyal\.tv\.launcher")) {
    Write-Warning "Iyal TV Home (com.iyal.tv.launcher) does not appear focused as Home yet."
    Write-Warning "Install and set default Home BEFORE disabling tv.accedo.studio.paytv.tatasky."
    exit 1
}

$packages = Get-Content $ListFile | ForEach-Object {
    ($_ -replace "#.*$", "").Trim()
} | Where-Object { $_ -ne "" }

foreach ($pkg in $packages) {
    Write-Host "Disabling $pkg ..."
    & $Adb -s $Device shell pm disable-user --user 0 $pkg
}

Write-Host "`nDone. Disabled count check:"
& $Adb -s $Device shell pm list packages -d | Measure-Object -Line
