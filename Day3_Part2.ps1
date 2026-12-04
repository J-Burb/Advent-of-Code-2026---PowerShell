function Get-BoundsCheckPoint {
    param (
        [Tuple[int, int]]$Point,
        [int]$Width = 0,
        [int]$Length = 0
    )

    return (($Point.Item2 -lt $Length) -and ($Point.Item2 -ge 0) -and ($Point.Item1 -lt $Width) -and ($Point.Item1 -ge 0))
}

function Is-TreeAtPoint {
    param (
        [Tuple[int, int]]$Point,
        [char[][]]$Map
    )

    return ($Map[$Point.Item2][$Point.Item1] -eq '#')
}

function Evaluate-RotatedSquare {
    param (
        [char[][]]$Map = @(),
        [int]$StartingX = 0,
        [int]$StartingY = 0
    )
    
    $squares = 0
    $Length = $Map.Length
    $Width = $Map[0].Length

    for ($dy = 1; ($StartingY + $dy) -lt $Length; $dy++) {
        for ($dx = 0; ($StartingX + $dx) -lt $Width; $dx++) {
            $squares += Evaluate-Square -Map $Map -StartingX $StartingX -StartingY $StartingY -DistanceX $dx -DistanceY $dy -Width $Width -Length $Length
        }
    }

    return $squares
}

function Evaluate-Square {
    param (
        [char[][]]$Map = @(),
        [int]$StartingX = 0,
        [int]$StartingY = 0,
        [int]$DistanceX = 0,
        [int]$DistanceY = 0,
        [int]$Width = 0,
        [int]$Length = 0
    )
    
    $vertexA = [Tuple]::Create($StartingX, $StartingY)
    $vertexB = [Tuple]::Create($StartingX + $DistanceX, $StartingY + $DistanceY)
    $vertexC = [Tuple]::Create($StartingX + $DistanceY, $StartingY - $DistanceX)
    $vertexD = [Tuple]::Create($StartingX + $DistanceX + $DistanceY, $StartingY - $DistanceX + $DistanceY)

    if ((Get-BoundsCheckPoint -Point $vertexB -Width $Width -Length $Length) -and
        (Get-BoundsCheckPoint -Point $vertexC -Width $Width -Length $Length) -and
        (Get-BoundsCheckPoint -Point $vertexD -Width $Width -Length $Length)) {
        if ((Is-TreeAtPoint -Point $vertexB -Map $Map) -and
            (Is-TreeAtPoint -Point $vertexC -Map $Map) -and
            (Is-TreeAtPoint -Point $vertexD -Map $Map)) {
            return 1
        }
    }

    return 0
}

[char[][]]$map = Get-Content -Path 'C:\Users\Public\Advent of Code\Day3Input.txt' | ForEach-Object { , $_.ToCharArray()}

$length = $map.Length
$width = $map[0].Length
$squares = 0

for ($row = 0; $row -lt $length; $row++) {
    for ($col = 0; $col -lt $width; $col++) {
        if ($map[$row][$col] -eq '#') {
            $squares += (Evaluate-RotatedSquare -Map $map -StartingX $col -StartingY $row)
        }
    }
}

Write-Output("Total number of squares: " + $squares)
