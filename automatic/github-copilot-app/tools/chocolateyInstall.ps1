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
    url           = 'https://github.com/github/app/releases/download/v1.6.2/GitHub-Copilot-windows-x64.msi'
    checksum      = 'eca188e65957ff909024a9483d59c11e84872973da2899f51722c34b8f606f5e'
    checksumType  = "sha256"
  }

Install-ChocolateyPackage @packageArgs


































