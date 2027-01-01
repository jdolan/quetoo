<#
.SYNOPSIS
  Stages a Windows build of a product for its archive, as the build and release workflows ship it.

.DESCRIPTION
  Copies the product's executables, its game modules and their PDBs from Quetoo.vs15's build of it,
  the dependencies' DLLs from beside the checkout, and the engine's shaders and common UI, into
  windows\target\<product>, whose bin and lib are the archive's root. Run it from the root of the
  checkout, with Objectively, ObjectivelyGPU and ObjectivelyMVC checked out and built beside it.

  An installation's installer stages an update from that archive, named <product>-x86_64-pc-windows.zip
  (#1226), so its layout is what the installer applies.

.EXAMPLE
  ./windows/stage.ps1 -Product aces -Build x64ReleaseAces -Modules aces
#>
param(
  # The product, which names the client and the dedicated server: quetoo, or aces
  [Parameter(Mandatory)] [string] $Product,

  # The directory under Quetoo.vs15\bin that holds the build: x64Release, or x64ReleaseAces for aces.sln
  [Parameter(Mandatory)] [string] $Build,

  # The game modules to stage. The default game's are at the top of the build, and every other's in
  # a directory of its own
  [Parameter(Mandatory)] [string[]] $Modules
)

$ErrorActionPreference = "Stop"

$staging = "windows\target\$Product"
$bin = "Quetoo.vs15\bin\$Build"

New-Item -ItemType Directory -Force -Path "$staging\bin" | Out-Null
New-Item -ItemType Directory -Force -Path "$staging\lib\default\shaders" | Out-Null
New-Item -ItemType Directory -Force -Path "$staging\lib\default\ui" | Out-Null

# Executables and their PDBs
foreach ($executable in @($Product, "quemap", "$Product-dedicated")) {
  Copy-Item -Path "$bin\$executable.exe", "$bin\$executable.pdb" -Destination "$staging\bin\"
}

foreach ($module in $Modules) {

  New-Item -ItemType Directory -Force -Path "$staging\lib\$module" | Out-Null

  # The game module and its PDBs
  $moduleBin = if ($module -eq "default") { $bin } else { "$bin\$module" }
  foreach ($library in @("cgame", "game")) {
    Copy-Item -Path "$moduleBin\$library.dll", "$moduleBin\$library.pdb" -Destination "$staging\lib\$module\"
  }

  # Its game description
  Copy-Item -Path "src\game\$module\game.lst" -Destination "$staging\lib\$module\"

  # Its UI resources, at the paths the module loads them from: the default game's are the common UI
  $uiSource = "src\cgame\$module\ui"
  if ($module -ne "default" -and (Test-Path $uiSource)) {
    Get-ChildItem -Path $uiSource -Include "*.css","*.json","*.jpg","*.png","*.ttf","*.txt" -Recurse -File | ForEach-Object {
      $relativePath = $_.FullName.Substring((Resolve-Path $uiSource).Path.Length).TrimStart('\')
      $destPath = Join-Path "$staging\lib\$module\ui" $relativePath
      $destDir = Split-Path $destPath -Parent
      if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
      Copy-Item $_.FullName -Destination $destPath
    }
  }
}

# Objectively, ObjectivelyGPU and ObjectivelyMVC and their PDBs
foreach ($library in @("Objectively", "ObjectivelyGPU", "ObjectivelyMVC")) {
  $libraryBin = "..\$library\$library.vs15\bin\x64Release"
  Copy-Item -Path "$libraryBin\$library.dll", "$libraryBin\$library.pdb" -Destination "$staging\bin\"
}

# Dependency DLLs
Copy-Item "..\Objectively\Objectively.vs15\libs\dlfcn\x64\dlfcn.dll" "$staging\bin\"
Copy-Item "Quetoo.vs15\libs\openal\bin\x64\OpenAL32.dll" "$staging\bin\"
Copy-Item "Quetoo.vs15\libs\opus\bin\x64\opus.dll" "$staging\bin\"

# SDL3 DLLs: core from ObjectivelyGPU, image/ttf from ObjectivelyMVC,
# fetched on demand into their libs/ during the build.
Get-ChildItem `
  "..\ObjectivelyGPU\ObjectivelyGPU.vs15\libs\SDL3-*\lib\x64\*.dll", `
  "..\ObjectivelyMVC\ObjectivelyMVC.vs15\libs\SDL3_image-*\lib\x64\*.dll", `
  "..\ObjectivelyMVC\ObjectivelyMVC.vs15\libs\SDL3_ttf-*\lib\x64\*.dll" |
  Copy-Item -Destination "$staging\bin\"

# libjxl's DLLs, and brotli's, fetched on demand into libs\ during the build
Copy-Item "Quetoo.vs15\libs\libjxl-*\bin\*.dll" "$staging\bin\"

# The Visual C++ runtime, which a new PC may lack. Microsoft lets a program ship these beside itself
$visualStudio = & "${env:ProgramFiles(x86)}\Microsoft Visual Studio\Installer\vswhere.exe" -latest -products * -property installationPath
$runtime = Get-ChildItem "$visualStudio\VC\Redist\MSVC\*\x64\Microsoft.VC*.CRT" -Directory |
  Sort-Object { [version] $_.Parent.Parent.Name } | Select-Object -Last 1
foreach ($library in @("vcruntime140", "vcruntime140_1", "msvcp140")) {
  Copy-Item "$($runtime.FullName)\$library.dll" "$staging\bin\"
}

# The licenses of the libraries above
Copy-Item -Path "licenses" -Destination "$staging\lib\licenses" -Recurse
Remove-Item "$staging\lib\licenses\Makefile*"

# Shaders
Copy-Item -Path "src\client\renderer\shaders\*" -Destination "$staging\lib\default\shaders\" -Recurse

# UI files (CSS, JSON, PNG, WAV and font assets, preserving directory structure)
$uiSource = "src\cgame\common\ui"
Get-ChildItem -Path $uiSource -Include "*.css","*.json","*.png","*.wav","*.ttf","*.txt" -Recurse | ForEach-Object {
  $relativePath = $_.FullName.Substring((Resolve-Path $uiSource).Path.Length).TrimStart('\')
  $destPath = Join-Path "$staging\lib\default\ui" $relativePath
  $destDir = Split-Path $destPath -Parent
  if (-not (Test-Path $destDir)) { New-Item -ItemType Directory -Path $destDir -Force | Out-Null }
  Copy-Item $_.FullName -Destination $destPath
}
