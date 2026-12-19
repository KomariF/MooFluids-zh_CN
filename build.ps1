param([Parameter(Mandatory)][string]$Libraries)
$ErrorActionPreference = 'Stop'
Set-Location -LiteralPath $PSScriptRoot
function Find-Library([string]$Pattern) {
    $matchesFound = @(Get-ChildItem -LiteralPath $Libraries -Filter $Pattern -Recurse -File)
    if ($matchesFound.Count -ne 1) { throw "Expected one $Pattern" }
    $matchesFound[0].FullName
}
$mc = Find-Library 'client-1.21.1-20240808.144430-srg.jar'
$brigadier = Find-Library 'brigadier-1.3.10.jar'
$mixin = Find-Library 'sponge-mixin-0.16.4+mixin.0.8.7.jar'
New-Item -ItemType Directory -Force dist | Out-Null
$classes = Join-Path 'dist' ([guid]::NewGuid().ToString())
New-Item -ItemType Directory $classes | Out-Null
javac --release 21 -encoding UTF-8 -proc:none -cp "$mc;$mixin;$brigadier" -d $classes addon/src/Labels.java addon/src/Hooks.java
if ($LASTEXITCODE) { throw 'Compilation failed' }
jar --create --file dist/moozh-1.0.0.jar -C $classes . -C addon/resources .
if ($LASTEXITCODE) { throw 'JAR creation failed' }
jar --create --no-manifest --file dist/MooFluids-zh_CN-1.21.1.zip -C pack .
if ($LASTEXITCODE) { throw 'ZIP creation failed' }
