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
    url           = 'https://github.com/github/app/releases/download/v1.7.0/GitHub-Copilot-windows-x64.msi'
    checksum      = '567ef8163a87f3112018e611b29035c576dd6641353dcbbdea5cca0146d9a505'
    checksumType  = "sha256"
  }

Install-ChocolateyPackage @packageArgs



































