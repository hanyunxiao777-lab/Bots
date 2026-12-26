param([ValidatePattern('^[a-zA-Z0-9_-]+$')][string]$BotFolder='python')
$ErrorActionPreference='Stop'
$source=Join-Path (Split-Path $PSScriptRoot -Parent) 'skills'
$bot=Join-Path $HOME ".orca\bots\$BotFolder"
$dest=Join-Path $bot 'skills'
if (!(Test-Path -LiteralPath "$bot\bot.json" -PathType Leaf) -or (Get-Item -LiteralPath $dest -Force).Attributes.HasFlag([IO.FileAttributes]::ReparsePoint)) { throw "Expected a local Bot skills folder at $dest" }
$config=Get-Content -LiteralPath "$bot\bot.json" -Encoding utf8 -Raw | ConvertFrom-Json
if ($config.name -ne 'Python 后端工程师') {throw "Unexpected Bot: $($config.name)"}
$state=Join-Path $bot '.python-sync.json'
$hashes=@{}
if(Test-Path -LiteralPath $state){
    $data=Get-Content -LiteralPath $state -Raw -Encoding UTF8 | ConvertFrom-Json
    $data.psobject.Properties | ForEach-Object { $hashes[$_.Name]=$_.Value }
}
$jobs=@()
foreach ($dir in Get-ChildItem -LiteralPath $source -Directory) {
    $target=Join-Path $dest $dir.Name
    if ($dir.LinkType -or !(Test-Path -LiteralPath (Join-Path $dir.FullName 'SKILL.md') -PathType Leaf)) {throw "Invalid: $dir"}
    $junction=$false
    if(Test-Path -LiteralPath $target){
        $old=Get-Item -LiteralPath $target -Force
        if($old.LinkType){
            if ($old.LinkType -ne 'Junction' -or $old.Target -notcontains $dir.FullName){throw "Unexpected link $target"}
            $junction=$true
        }elseif(Get-ChildItem -LiteralPath $target -Recurse -Force -Attributes ReparsePoint){throw "Nested link $target"}
    }
    if(Get-ChildItem -LiteralPath $dir.FullName -Recurse -Force -Attributes ReparsePoint){throw "Nested source link $dir"}
    $files=@()
    foreach($f in Get-ChildItem -LiteralPath $dir.FullName -File -Force -Recurse){
        $key=$f.FullName.Substring($source.Length+1)
        $out=Join-Path $dest $key
        $sum=(Get-FileHash -LiteralPath $f.FullName).Hash
        if(!$junction -and (Test-Path -LiteralPath $out)){
            $prev=(Get-FileHash -LiteralPath $out).Hash
            if($prev -ne $sum -and $prev -ne $hashes[$key]){throw "Local change, kept intact: $out"}
        }
        $hashes[$key]=$sum
        $files+=@{path=$f.FullName;out=$out;sum=$sum}
    }
    $jobs+=@{target=$target;junction=$junction;files=$files}
}
foreach($job in $jobs){
    if($job.junction){[IO.Directory]::Delete($job.target,$false)}
    foreach($f in $job.files){
        [IO.Directory]::CreateDirectory((Split-Path $f.out -Parent)) | Out-Null
        if(!(Test-Path -LiteralPath $f.out) -or (Get-FileHash -LiteralPath $f.out).Hash -ne $f.sum){
            Copy-Item -LiteralPath $f.path -Destination $f.out
        }
        if((Get-FileHash -LiteralPath $f.out).Hash -ne $f.sum){throw "Mismatch: $($f.out)"}
    }
    Write-Output "OK $($job.target)"
}
$hashes | ConvertTo-Json | Set-Content -LiteralPath $state -Encoding UTF8
