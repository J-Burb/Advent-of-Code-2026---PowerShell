function Check-Substring {
    param (
        [string]$Barcode
    )

    $chars = @([char[]]$Barcode | Where-Object {$_ -ne '?'} | Select-Object -Unique)
    if ($chars.Count -le 1) {
        return 1
    }

    $instructions = $chars.Count

    do {
        $retry = $false

        foreach ($char in $chars) {
            for ($idx = 0; $idx -lt $Barcode.Length; $idx++) {
                if ($Barcode[$idx] -ne $char) { continue }

                $start = $idx % $instructions

                for ($i = $start; $i -lt $Barcode.Length; $i += $instructions) {
                    if (-not (($Barcode[$i] -eq $char) -or ($Barcode[$i] -eq '?'))) {
                        $instructions++
                        $retry = $true
                        break
                    }
                }

                if ($retry) { break }
            }

            if ($retry) { break }
        }
    } while ($retry)

    return $instructions
}


$input = Get-Content -Path 'C:\Users\Public\Advent of Code\Day4Input.txt'
$total = 0

foreach($barcode in $input) {
    $total += (Check-Substring -Barcode $barcode)
}

Write-Host("Total number of instructions: " + $total)
