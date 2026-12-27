<#
.SYNOPSIS
  Installs a product with the installer that setup.iss built, checks it, and uninstalls it.

.DESCRIPTION
  The game updates itself and downloads its content into its own directory, as whoever plays it. So this
  does what the game's updater does there, as a new user who is no administrator, and then checks that
  uninstalling leaves nothing behind. Run it as an administrator, on a machine without the product.

.EXAMPLE
  ./windows/check-setup.ps1 -Product aces -Name Aces
#>
param(
  # The product, which names the installer and the client: quetoo, or aces
  [Parameter(Mandatory)] [string] $Product,

  # The product's name, which its directory and its shortcut take
  [Parameter(Mandatory)] [string] $Name
)

$ErrorActionPreference = "Stop"

$app = "$env:ProgramFiles\$Name"
$shortcut = "$env:ProgramData\Microsoft\Windows\Start Menu\Programs\$Name.lnk"

function Assert([bool] $condition, [string] $what) {
  if (-not $condition) { throw "FAILED: $what" }
  Write-Host "ok: $what"
}

function Get-Rules { @(Get-NetFirewallRule -DisplayName $Name -ErrorAction SilentlyContinue) }

$setup = Start-Process "windows\target\$Product-x86_64-pc-windows-setup.exe" -Wait -PassThru `
  -ArgumentList "/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART"
Assert ($setup.ExitCode -eq 0) "the installer succeeds"

$staged = (Resolve-Path "windows\target\$Product").Path
$missing = Get-ChildItem $staged -Recurse -File | Where-Object {
  -not (Test-Path (Join-Path $app $_.FullName.Substring($staged.Length)))
}
Assert (-not $missing) "every staged file is installed in $app"
Assert (Test-Path "$app\bin\vcruntime140.dll") "the Visual C++ runtime is among them"
Assert (Test-Path $shortcut) "it is in the Start menu"
Assert ((Get-Rules).Count -eq 2) "the firewall lets in the client and the server"

# What the updater does: it stages an update, moves the running program aside, and writes new content
$password = ConvertTo-SecureString "Aa1-$([guid]::NewGuid())" -AsPlainText -Force
New-LocalUser "pilot" -Password $password | Out-Null
Add-LocalGroupMember -SID "S-1-5-32-545" -Member "pilot"

$update = "$env:PUBLIC\update.ps1"
Set-Content $update @"
`$ErrorActionPreference = 'Stop'
New-Item -ItemType Directory '$app\.$Product-pending\bin' | Out-Null
Copy-Item '$app\bin\$Product.exe' '$app\.$Product-pending\bin\$Product.exe'
Rename-Item '$app\bin\$Product.exe' '$Product.exe.old'
Move-Item '$app\.$Product-pending\bin\$Product.exe' '$app\bin\$Product.exe'
Remove-Item '$app\bin\$Product.exe.old'
New-Item -ItemType Directory '$app\share\$Product' | Out-Null
Set-Content '$app\share\$Product\manifest.mf' 'content'
"@
$player = Start-Process powershell.exe -Wait -PassThru -WorkingDirectory $app `
  -Credential ([pscredential]::new("pilot", $password)) -ArgumentList "-NoProfile", "-ExecutionPolicy", "Bypass", "-File", $update
Remove-LocalUser "pilot"
Remove-Item $update
Assert ($player.ExitCode -eq 0 -and (Test-Path "$app\share\$Product\manifest.mf")) `
  "a user who is no administrator can update it"

$uninstall = Start-Process "$app\unins000.exe" -Wait -PassThru `
  -ArgumentList "/VERYSILENT", "/SUPPRESSMSGBOXES", "/NORESTART"
Assert ($uninstall.ExitCode -eq 0) "the uninstaller succeeds"

# The uninstaller removes itself from a copy, which outlives it for a moment
for ($i = 0; $i -lt 20 -and (Test-Path $app); $i++) { Start-Sleep -Milliseconds 500 }
Assert (-not (Test-Path $app)) "nothing is left in $app"
Assert (-not (Test-Path $shortcut)) "nor in the Start menu"
Assert ((Get-Rules).Count -eq 0) "nor in the firewall"
