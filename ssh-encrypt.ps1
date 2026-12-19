if ($args.Count -ne 4 -or $args[0] -cnotin @('encrypt', 'decrypt')) {
    [Console]::Error.WriteLine('Usage: ssh-encrypt.ps1 encrypt|decrypt KEY INPUT OUTPUT')
    exit 2
}

$age = Get-Command age -CommandType Application -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $age) {
    [Console]::Error.WriteLine('Error: age is required and must be available on PATH.')
    exit 1
}

if ($args[0] -ceq 'encrypt') {
    $ageArgs = @('--encrypt', '--armor', '--recipients-file', $args[1], '--output', $args[3], '--', $args[2])
} else {
    $ageArgs = @('--decrypt', '--identity', $args[1], '--output', $args[3], '--', $args[2])
}

& $age.Source @ageArgs
exit $LASTEXITCODE
