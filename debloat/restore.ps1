param(
    [Parameter(Mandatory = $true)][string]$Device,
    [string]$Adb = "adb",
    [string]$ListFile = "$PSScriptRoot\disabled-packages.txt"
)

# Stock-disabled packages on usw4026tat (left disabled unless explicitly re-enabled).
$stockDisabled = @(
    "tv.accedo.paytv.updater",
    "com.google.android.play.games",
    "com.google.android.youtube.tvmusic"
)

$packages = Get-Content $ListFile | ForEach-Object {
    ($_ -replace "#.*$", "").Trim()
} | Where-Object { $_ -ne "" }

foreach ($pkg in $packages) {
    if ($stockDisabled -contains $pkg) {
        Write-Host "Skipping stock-disabled $pkg"
        continue
    }
    Write-Host "Re-enabling $pkg ..."
    & $Adb -s $Device shell pm enable $pkg
}

Write-Host "`nRestore complete."
