$ErrorActionPreference = 'Stop'

$version = '0.10.17'

Update-SessionEnvironment
$npm = (Get-Command npm.cmd).Path

Write-Host "Installing @testmuai/kane-cli@$version with npm..."
# npm prints warnings on stderr. Windows PowerShell 5.1 turns each stderr line of a native command into an
# error, which stops the script under 'Stop', so npm runs under 'Continue' and is judged by its exit code.
$ErrorActionPreference = 'Continue'
& $npm install --global "@testmuai/kane-cli@$version" 2>&1 | ForEach-Object { Write-Host "$_" }
$exitCode = $LASTEXITCODE
$ErrorActionPreference = 'Stop'
if ($exitCode -ne 0) {
    throw "npm install failed with exit code $exitCode"
}
