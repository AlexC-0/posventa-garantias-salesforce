param([Parameter(Mandatory)][string]$ExpectedOrgId)
. (Join-Path $PSScriptRoot 'P04-Common.ps1')
Assert-P04Target -ExpectedOrgId $ExpectedOrgId
$root=Split-Path $PSScriptRoot -Parent
$sample=Get-Content (Join-Path $root '.local/s04-records.json') -Raw|ConvertFrom-Json
$original=Get-Content (Join-Path $root '.local/s03-demo.json') -Raw|ConvertFrom-Json
$originalKeys=@('accountA','accountB','contactA','contactB','assetA','assetB','caseA','caseB')
foreach($id in @($sample.ownCase,$sample.teamCase,$sample.account)){
    if($id -notmatch '^[A-Za-z0-9]{15}([A-Za-z0-9]{3})?$'){throw 'Identificador temporal no válido.'}
}
if($sample.ownCase -eq $sample.teamCase){throw 'Identificadores de casos duplicados.'}
foreach($key in $originalKeys){
    if($original.$key -notmatch '^[A-Za-z0-9]{15}([A-Za-z0-9]{3})?$'){throw 'Falta un identificador original válido; no se limpiará.'}
}
$originalIds=@($originalKeys|ForEach-Object {$original.$_.Substring(0,15)})
if(@($originalIds|Select-Object -Unique).Count -ne 8){throw 'Los ocho identificadores originales deben ser distintos.'}
if($originalIds -contains $sample.ownCase.Substring(0,15) -or $originalIds -contains $sample.teamCase.Substring(0,15)){
    throw 'La limpieza incluye un original; no se escribirá.'
}
$source=[IO.File]::ReadAllText((Join-Path $PSScriptRoot 'apex/security-cleanup.apex'))
$source=$source.Replace('__OWN__',$sample.ownCase).Replace('__TEAM__',$sample.teamCase).Replace('__ACCOUNT__',$sample.account)
foreach($key in $originalKeys){$source=$source.Replace(('__'+$key.ToUpperInvariant()+'__'),$original.$key)}
$file=Join-Path $root '.local/s04-cleanup.apex'
[IO.File]::WriteAllText($file,$source,[Text.UTF8Encoding]::new($false))
$j=Invoke-P04Sf -Arguments @('apex','run','--file',$file,'--target-org','p04-posventa-dev')
if(-not $j.result.success -or $j.result.logs -notmatch 'P04_SECURITY_CLEANUP_OK'){throw 'No se confirmó la limpieza acotada.'}
'Casos temporales eliminados; muestra original conservada. Sin purga de papelera.'
