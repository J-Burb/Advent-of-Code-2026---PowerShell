$waypoints = 'roygbv'
$optimal = 'rvbgyo'
$loop = 0
$int = 0

$input = Get-Content -Path 'C:\Users\Public\Advent of Code\Day2Input.txt'
$optimalinput = ($input.ToCharArray() | Sort-Object { $optimal.IndexOf($_) }) -join ''

foreach ($char in ($optimalinput).ToCharArray()) {
    $index = $waypoints.IndexOf($char)
    if ($index -eq -1) {
        Write-Output("Found invalid character; stopping")
        break
    }
    if ($index -le $int) {
        $loop++
    }
    $int = $index
}

$distance = ($loop * $waypoints.Length) + $index
Write-Output("Total Distance Traveled: " + $distance)
