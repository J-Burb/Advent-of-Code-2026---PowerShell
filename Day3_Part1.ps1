function Get-SquaresAtCoord {
    param (
        [char[][]]$Submap
    )

    $squares = 0
    for ($i = 1; $i -lt $Submap.Length; $i++) {
        if (($Submap[0][$i] -eq '#') -and ($Submap[$i][0] -eq '#') -and ($Submap[$i][$i] -eq '#')) {
            $squares++
        }
    }

    return $squares
}

function Split-Grid {
    param (
        [char[][]]$Map,
        [int]$StartRow,
        [int]$StartCol,
        [int]$Size
    )

    $endRow = [Math]::Min($StartRow + $Size - 1, $Map.Length - 1)
    $endCol = [Math]::Min($StartCol + $Size - 1, $Map[0].Length - 1)

    $submap = @()

    for ($r = $StartRow; $r -le $endRow; $r++) {
        $rowSlice = [char[]]$Map[$r][$StartCol..$endCol]
        $submap += , $rowSlice
    }

    return , [char[][]]$submap
}

[char[][]]$map = Get-Content -Path 'C:\Users\Public\Advent of Code\Day3Input.txt' | ForEach-Object { , $_.ToCharArray()}

$length = $map.Length
$width = $map[0].Length
$squares = 0

for ($row = 0; $row -lt $width; $row++) {
    for ($col = 0; $col -lt $length; $col++) {
        if ($map[$row][$col] -eq '#') {
            $squares += Get-SquaresAtCoord -Submap (Split-Grid -Map $map -StartRow $row -StartCol $col -Size ([Math]::Min($map.Length - $row, $map[0].Length - $col)))
        }
    }
}

Write-Output("Total number of squares: " + $squares)
