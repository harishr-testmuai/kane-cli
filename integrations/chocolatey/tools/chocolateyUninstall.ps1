$ErrorActionPreference = 'Stop'

Update-SessionEnvironment
$npm = (Get-Command npm.cmd).Path

Write-Host "Uninstalling @testmuai/kane-cli with npm..."
# See chocolateyInstall.ps1: npm's stderr warnings must not stop the script.
$ErrorActionPreference = 'Continue'
& $npm uninstall --global "@testmuai/kane-cli" 2>&1 | ForEach-Object { Write-Host "$_" }
$exitCode = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
if ($exitCode -ne 0) {
    throw "npm uninstall failed with exit code $exitCode"
}
