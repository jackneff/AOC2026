$inputFile = ".\input.txt"
$inputText = Get-Content $inputFile
$program = [char[]]$inputText

$Sum = $program | Group-Object | Select-Object Name, Count, @{n = 'Subtotal'; e = { $_.Count * 6 } } | Measure-Object Subtotal -Sum | Select-Object -ExpandProperty Sum
$TotalMoves = $Sum - 5
"Total Moves: $TotalMoves"
