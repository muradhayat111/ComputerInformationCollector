
function Get-InstalledSoftware {

    $RegistryPaths = @(
        "HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*",
        "HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*",
        "HKCU:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*"
    )

    $Software = foreach ($Path in $RegistryPaths) {

        Get-ItemProperty -Path $Path -ErrorAction SilentlyContinue |
        Where-Object {
            $_.DisplayName -and
            $_.SystemComponent -ne 1
        }
    }

    foreach ($App in $Software) {

        [PSCustomObject]@{
            ApplicationName    = $App.DisplayName
            Version            = $App.DisplayVersion
            Publisher          = $App.Publisher
            InstallDate        = $App.InstallDate
            InstallLocation    = $App.InstallLocation
        }

    }

}
