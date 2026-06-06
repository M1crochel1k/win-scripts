$isAdmin = ([Security.Principal.WindowsPrincipal] [Security.Principal.WindowsIdentity]::GetCurrent()).IsInRole([Security.Principal.WindowsBuiltInRole]::Administrator)

if(-not $isAdmin)
{
    Exit
}

$registryPath = "HKLM:\SOFTWARE\Policies\Microsoft\Windows\System"
$name = "DisableLogonBackgroundImage"
$value = 1

if(-not (Test-Path $registryPath))
{
    New-Item -Path $registryPath -Force | Out-Null
}

New-ItemProperty -Path $registryPath -Name $name -Value $value -PropertyType DWord -Force | Out-Null