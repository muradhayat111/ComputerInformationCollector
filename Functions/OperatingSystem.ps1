
function Get-OperatingSystemInformation {

    $OS = Get-CimInstance -ClassName Win32_OperatingSystem

    $LastBootTime = $OS.LastBootUpTime
    $Uptime = (Get-Date) - $LastBootTime

    [PSCustomObject]@{
        OperatingSystem = $OS.Caption
        Version         = $OS.Version
        BuildNumber     = $OS.BuildNumber
        Architecture    = $OS.OSArchitecture
        InstallDate     = $OS.InstallDate
        LastBootTime    = $LastBootTime
        Uptime          = $Uptime
        RegisteredOwner = $OS.RegisteredUser
    }

}
