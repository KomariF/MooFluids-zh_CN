param([Parameter(Mandatory)][string]$Source,[Parameter(Mandatory)][string]$Destination)
$ErrorActionPreference = 'Stop'
if ((Get-FileHash -LiteralPath $Source).Hash -notin @(
    'B02E49750AC5466F1267558B6C98843B5B2ED394700CD5FA71D719C06E178134',
    'CCA3C45E0B33494046204C8B8FC1A86178C3AEA89473AE9FE8857DEEB3E70155'
)) { throw 'Expected StoneBlock 4 1.25.0 zh_cn.snbt, with or without the Roost Ultimate patch' }
if (Test-Path -LiteralPath $Destination) {throw 'Choose an unused output path'}
$rows=Get-Content -LiteralPath (Join-Path $PSScriptRoot 'quests.json') -Raw -Encoding utf8 | ConvertFrom-Json -AsHashtable
$lines=[regex]::Split([IO.File]::ReadAllText($Source), '(?<=\n)')
$active=''
$count=0
for ($i=0; $i -lt $lines.Length; $i++) {
    $line=$lines[$i]
    if ($line -match '^\s*quest\.([A-F0-9]+)\.quest_desc: \[') {
        $active=$Matches[1]
        $n=0
    } elseif ($line -match '^\s*\]') {
        $active=''
    }
    $out=$line
    if ($rows.Contains($active) -and $n -lt 4 -and $line -match '^\s*"[^"]') {
        $out=$line.Replace($line.Trim(),('"'+$rows[$active][$n++]+'"'))
    } elseif ($active -eq '17DE59BAD714DE63' -and $line -match '流体牛') {
        $out=$line.Replace($line.Trim(),'"&e提示&r：捕捉流体牛要用&b流体牛罐&r。让流体牛站在罐子上，再让铁砧落到它身上。"')
    } elseif ($line -match '^\s*quest\.4BEBF37F66E48801\.quest_desc:') {
        $out=$line -replace '\[".*"\]','["对&b流体牛&r使用奶桶，就能让它变回普通牛。"]'
    } elseif ($line -match '^\s*quest\.4A8581D52BD1922B\.title:') {
        $out=$line -replace '".*"', '"流体牛繁育"'
    } elseif ($line -match '^\s*task\.14E50AE68E2967C5\.title:') {
        $out=$line -replace '".*"', '"流体牛转化材料"'
    } elseif ($line -match '^\s*task\.268850BC9199AE77\.title:') {
        $out=$line -replace '".*"', '"观察一头&b流体牛&r"'
    }
    if ($out -cne $line) {$count++;$lines[$i]=$out}
}
if ($count -ne 17) { throw "Expected 17 lines, got $count" }
[IO.File]::WriteAllText($Destination,($lines -join ''),[Text.UTF8Encoding]::new($false))
