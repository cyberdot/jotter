$ErrorActionPreference = 'Stop'

Push-Location -LiteralPath $PSScriptRoot
try {
    function Invoke-DotNet {
        param(
            [Parameter(Mandatory)]
            [string[]]$Arguments
        )

        & dotnet @Arguments
        if ($LASTEXITCODE -ne 0) {
            throw "dotnet $($Arguments -join ' ') failed with exit code $LASTEXITCODE."
        }
    }

    Invoke-DotNet -Arguments @('restore', 'Jotter.slnx')
    Invoke-DotNet -Arguments @('build', 'Jotter.slnx', '--configuration', 'Release', '--no-restore')
    Invoke-DotNet -Arguments @('test', 'Jotter.slnx', '--configuration', 'Release', '--no-build')
    Invoke-DotNet -Arguments @(
        'pack',
        'src/Jotter.Console/Jotter.Console.fsproj',
        '--configuration',
        'Release',
        '--no-build',
        '--output',
        'artifacts'
    )
}
finally {
    Pop-Location
}
