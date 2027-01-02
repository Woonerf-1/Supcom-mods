# Find-FafCalls.ps1 - calls of a FAF mod (first used for SCTA) checked against LOUD/classic, FAF engine, FAF Lua.
# Usage: .\Find-FafCalls.ps1 -Scta <mod folder> -Loud <extracted lua.scd>\lua [-Out <tsv>]
# Result: TSV with Kategorie (FAF-Engine / FAF-Lua / unbekannt), Name, Aufrufe, Bereiche, Beispiel.
param(
    [Parameter(Mandatory)][string]$Scta,   # folder of the FAF mod to check (parameter name kept from the SCTA check)
    [string]$Loud,   # LOUD Lua extracted from LOUD\gamedata\lua.scd (folder that contains lua\..., given as ...\lua)
    [string]$Faf = 'C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\Repos\FAF',
    [string]$Re = 'C:\Program Files (x86)\Steam\steamapps\common\Supreme Commander Forged Alliance\Repos\scfa-re\src',
    [string]$Out = (Join-Path $env:TEMP 'faf-calls.tsv')
)
# Ordnet jeden Funktionsaufruf in SCTA ein: LOUD/Classic vorhanden, nur FAF-Engine, nur FAF-Lua, unbekannt.
# Namensbasiert (ohne Besitzer-Klasse): ein gleichnamiger Eintrag irgendwo in LOUD gilt als vorhanden.

function Strip([string]$t) {
    $t = [regex]::Replace($t, '(?s)--\[\[.*?\]\]', '')
    $t = [regex]::Replace($t, '(?m)--.*$', '')
    $t = [regex]::Replace($t, '(?m)^\s*#.*$', '')
    $t = [regex]::Replace($t, "'(?:[^'\\\n]|\\.)*'", "''")
    $t = [regex]::Replace($t, '"(?:[^"\\\n]|\\.)*"', '""')
    return $t
}
function Defs([string[]]$files) {
    $set = New-Object 'System.Collections.Generic.HashSet[string]'
    foreach ($f in $files) {
        $t = Strip ([IO.File]::ReadAllText($f))
        foreach ($m in [regex]::Matches($t, 'function\s+[\w.:]*?(\w+)\s*\(')) { [void]$set.Add($m.Groups[1].Value) }
        foreach ($m in [regex]::Matches($t, '(\w+)\s*=\s*(function\b|Class\s*\(|import\s*\()')) { [void]$set.Add($m.Groups[1].Value) }
        foreach ($m in [regex]::Matches($t, '(?m)^\s*local\s+(\w+)\s*=')) { [void]$set.Add($m.Groups[1].Value) }
    }
    return , $set
}

$sctaFiles = Get-ChildItem $Scta -Recurse -Include *.lua -File | Where-Object { $_.FullName -notmatch '\\\.git\\' }
$sctaDefs = Defs ($sctaFiles | ForEach-Object FullName)
$loudDefs = Defs (Get-ChildItem $Loud -Recurse -Include *.lua -File | ForEach-Object FullName)
$fafLuaDefs = Defs (Get-ChildItem "$Faf\lua" -Recurse -Include *.lua -File | ForEach-Object FullName)
$fafEngine = Defs (Get-ChildItem "$Faf\engine" -Recurse -Include *.lua -File | ForEach-Object FullName)

# Classic-Engine: Namen der Lua-Bindungen in scfa-re (Nachbau der Original-exe)
$classic = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($f in Get-ChildItem $Re -Recurse -Include *.cpp, *.h, *.inl -File) {
    $t = [IO.File]::ReadAllText($f.FullName)
    if ($t -notmatch 'CScrLuaBinder|LuaFuncDef') { continue }
    foreach ($m in [regex]::Matches($t, 'k\w*Name\s*=\s*"(\w+)"')) { [void]$classic.Add($m.Groups[1].Value) }
    foreach ($m in [regex]::Matches($t, 'InitSet\(\)\s*,\s*"(\w+)"')) { [void]$classic.Add($m.Groups[1].Value) }
    foreach ($m in [regex]::Matches($t, 'CScrLuaBinder\s+\w+\s*\(\s*[^,]+,\s*"(\w+)"')) { [void]$classic.Add($m.Groups[1].Value) }
}

$builtin = @('import','doscript','type','pairs','ipairs','next','tostring','tonumber','error','assert','pcall','unpack','rawget','rawset',
    'setmetatable','getmetatable','setfenv','getfenv','select','print','loadstring','loadfile','dofile','require','LOG','WARN','SPEW','_ALERT',
    'string','table','math','coroutine','debug','os','io','Class','State','ForkThread','KillThread','WaitSeconds','WaitTicks','WaitFor',
    'repr','LOC','LOCF','Random','Sound','RPCSound','if','while','for','return','and','or','not','function','elseif','until','local')
$skip = New-Object 'System.Collections.Generic.HashSet[string]'
foreach ($b in $builtin) { [void]$skip.Add($b) }

$calls = @{}
foreach ($f in $sctaFiles) {
    $rel = $f.FullName.Substring($Scta.Length + 1)
    $lines = (Strip ([IO.File]::ReadAllText($f.FullName))) -split "`n"
    for ($i = 0; $i -lt $lines.Count; $i++) {
        foreach ($m in [regex]::Matches($lines[$i], '(?<![\w])(?:[\w\]\)]+\s*[:.]\s*)?(\w+)\s*\(')) {
            $name = $m.Groups[1].Value
            $prefix = $m.Value.Substring(0, $m.Value.Length - $name.Length).TrimEnd('(', ' ')
            if ($prefix -match '^(string|table|math|coroutine|debug|os|io)\s*\.') { continue }
            if ($skip.Contains($name) -or $name -match '^\d') { continue }
            if (-not $calls.ContainsKey($name)) { $calls[$name] = New-Object System.Collections.ArrayList }
            [void]$calls[$name].Add("${rel}:$($i + 1)")
        }
    }
}

$rows = foreach ($name in $calls.Keys) {
    $inLoud = $loudDefs.Contains($name) -or $classic.Contains($name)
    if ($inLoud) { continue }
    if ($sctaDefs.Contains($name)) { continue }
    $cat = if ($fafEngine.Contains($name)) { 'FAF-Engine' } elseif ($fafLuaDefs.Contains($name)) { 'FAF-Lua' } else { 'unbekannt' }
    $sites = $calls[$name]
    $areas = ($sites | ForEach-Object { ($_ -split '[\\:]')[0] } | Sort-Object -Unique) -join ','
    [pscustomobject]@{ Kategorie = $cat; Name = $name; Aufrufe = $sites.Count; Bereiche = $areas; Beispiel = $sites[0] }
}
$rows = $rows | Sort-Object Kategorie, Name
$rows | Export-Csv $Out -Delimiter "`t" -NoTypeInformation -Encoding utf8
"Classic-Bindungen: $($classic.Count)  LOUD-Defs: $($loudDefs.Count)  FAF-Lua-Defs: $($fafLuaDefs.Count)  FAF-Engine: $($fafEngine.Count)  SCTA-Aufrufnamen: $($calls.Count)"
$rows | Group-Object Kategorie | ForEach-Object { "{0}: {1}" -f $_.Name, $_.Count }
