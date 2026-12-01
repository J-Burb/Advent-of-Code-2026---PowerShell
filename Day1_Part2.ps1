$matches = @{}
$product = 1

foreach ($line in Get-Content -Path "C:\Users\Public\Advent of Code\Day1Input.txt") {
    $num = [int]$line.Trim()

    if ($matches.ContainsKey($num)) {
        $matches.$num++
    }
    else {
        $matches.Add($num, 1)
    }
}

$mostfreq = $matches.GetEnumerator() | Sort-Object -Property Value -Descending | Select-Object -Last 3

foreach ($freq in $mostfreq) {
    Write-Output "$($freq.Key): $($freq.Value)"
    $product *= $($freq.Key)
}

Write-Output("Product of least frequent 3: " + $product)