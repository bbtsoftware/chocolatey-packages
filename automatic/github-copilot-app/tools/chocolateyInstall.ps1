$packageName = $env:ChocolateyPackageName

$packageArgs = @{
    packageName   = $packageName
    softwareName  = 'GitHub Copilot App'
    fileType      = 'msi'
    silentArgs    = "/qn /norestart /log ""${Env:TEMP}\${packageName}.log"""
    validExitCodes = @(
        0, # success
        3010 # success, restart required
    )
    url           = 'https://github.com/github/app/releases/download/v1.6.1/GitHub-Copilot-windows-x64.msi'
    checksum      = '265741fe88808df357cb9c6f51f07158f82cafb51af228f5b99768d15be10739'
    checksumType  = "sha256"
  }

Install-ChocolateyPackage @packageArgs

































