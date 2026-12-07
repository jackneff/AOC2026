$inputFile = ".\input.txt"
$inputText = Get-Content $inputFile
$program = [char[]]$inputText
$roygbv = [char[]]'roygbv'
$len = $roygbv.Length
$moves = 0
$p1, $p2 = $null 

foreach ($p in $program) {
    $p1 = if ($null -eq $p1) { 1 } else { $p2 }
    $p2 = $roygbv.IndexOf($p) + 1
    if ($p1 -eq $p2) { $move = $len }
    if ($p1 -lt $p2) { $move = $p2 - $p1 }
    if ($p1 -gt $p2) { $move = $p2 + $len - $p1 }
    $moves += $move
    #"[p=$p, p1=$p1, p2=$p2, move=$move, moves=$moves]"
}

"Total Moves: $moves"
