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
    url           = 'https://github.com/github/app/releases/download/v1.6.0/GitHub-Copilot-windows-x64.msi'
    checksum      = 'bae27472e947e97cb0adcf1c5dfae98a6e0a59511319c5f29b0c100e27b407c1'
    checksumType  = "sha256"
  }

Install-ChocolateyPackage @packageArgs
































