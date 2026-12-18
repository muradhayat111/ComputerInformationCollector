
function Get-WindowsServices {

    $Services = Get-CimInstance -ClassName Win32_Service

    foreach ($Service in $Services) {

        $ServiceWarning = if (
            $Service.StartMode -eq "Auto" -and
            $Service.State -ne "Running"
        ) {
            "Automatic Service Not Running"
        }
        elseif ($Service.State -eq "Stopped") {
            "Service Stopped"
        }
        else {
            "Normal"
        }

        [PSCustomObject]@{
            ServiceName   = $Service.Name
            DisplayName   = $Service.DisplayName
            Status        = $Service.State
            StartupType   = $Service.StartMode
            Warning       = $ServiceWarning
        }

    }

}
