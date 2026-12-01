$inputFile = ".\input.txt"
$inputText = Get-Content $inputFile
$lines = $inputText -split "\r?\n"

$top3 = $lines | Group-Object -Property { $_ } | Sort-Object Count -desc | Select-Object -First 3 -ExpandProperty Name
$total = 1
foreach ($n in $top3) { $total *= $n }
$total