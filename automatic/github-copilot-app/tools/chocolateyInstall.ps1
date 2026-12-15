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
    url           = 'https://github.com/github/app/releases/download/v1.8.0/GitHub-Copilot-windows-x64.msi'
    checksum      = 'c2385f3827e6a5a6f5ea9a4d217e92f9dacbd8d692c777a402c96c90ff0ae0c7'
    checksumType  = "sha256"
  }

Install-ChocolateyPackage @packageArgs




































