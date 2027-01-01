<#
.SYNOPSIS
  Downloads libjxl's own Windows release into libs\, for build_settings.props.

.DESCRIPTION
  Runs before a project compiles, when libs\libjxl-<version> is not there. Projects build in parallel, so the first
  to take the mutex downloads it, and the others find it. Linux and macOS build the same version from source: see
  deps\build-libjxl.sh.
#>
param(
  [Parameter(Mandatory)] [string] $Version,

  # The SHA-256 of jxl-x64-windows.zip, as the release lists it
  [Parameter(Mandatory)] [string] $Hash
)

$ErrorActionPreference = "Stop"

$libs = Join-Path $PSScriptRoot "libs"
$target = Join-Path $libs "libjxl-$Version"
$zip = Join-Path $libs "libjxl.zip"
$work = Join-Path $libs "libjxl.tmp"

$mutex = New-Object System.Threading.Mutex($false, "Global\QuetooLibjxl")
[void] $mutex.WaitOne()
try {
  if (Test-Path $target) { exit 0 }

  Invoke-WebRequest -UseBasicParsing -OutFile $zip -Uri "https://github.com/libjxl/libjxl/releases/download/v$Version/jxl-x64-windows.zip"
  # by .NET, and not Get-FileHash, which Windows PowerShell does not find when PowerShell 7 started the build: it
  # inherits the other's PSModulePath
  $sha = [System.Security.Cryptography.SHA256]::Create()
  $actual = [System.BitConverter]::ToString($sha.ComputeHash([System.IO.File]::ReadAllBytes($zip))) -replace "-", ""
  if ($actual -ne $Hash) { throw "jxl-x64-windows.zip is not the release that is expected" }

  Remove-Item -Recurse -Force -ErrorAction SilentlyContinue $work
  New-Item -ItemType Directory -Force $work | Out-Null
  # by the shell, as Explorer does: the release is packed with Deflate64, which neither tar nor .NET Framework reads.
  # 0x614 shows no window and asks nothing
  $shell = New-Object -ComObject Shell.Application
  $shell.NameSpace($work).CopyHere($shell.NameSpace($zip).Items(), 0x614)

  # what the engine links and ships, and not the tools, nor the libraries that they alone use
  New-Item -ItemType Directory -Force "$work\keep\bin", "$work\keep\include", "$work\keep\lib" | Out-Null
  Move-Item "$work\x64-windows\include\jxl" "$work\keep\include\"
  foreach ($library in @("jxl", "jxl_cms", "jxl_threads", "brotlicommon", "brotlidec", "brotlienc")) {
    Move-Item "$work\x64-windows\bin\$library.dll" "$work\keep\bin\"
  }
  foreach ($library in @("jxl", "jxl_threads")) {
    Move-Item "$work\x64-windows\lib\$library.lib" "$work\keep\lib\"
  }

  Move-Item "$work\keep" $target
  Remove-Item -Recurse -Force $work, $zip
} finally {
  $mutex.ReleaseMutex()
}
