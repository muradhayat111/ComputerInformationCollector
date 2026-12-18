
function Get-ComputerHealth {

    param(
        [int]$DiskWarningThreshold = 20,
        [int]$RAMWarningThreshold = 90,
        [int]$CPUWarningThreshold = 90,
        [string]$ConnectivityTarget = "1.1.1.1"
    )

    $HealthResults = @()

    # Check disk space
    $Disks = Get-DiskInformation -WarningThreshold $DiskWarningThreshold

    foreach ($Disk in $Disks) {

        $HealthResults += [PSCustomObject]@{
            Check   = "Disk Space - $($Disk.DriveLetter)"
            Status  = if ($Disk.FreeSpacePercent -lt $DiskWarningThreshold) {
                "Warning"
            } else {
                "Healthy"
            }
            Details = "$($Disk.FreeSpacePercent)% free space remaining"
        }
    }

    # Check RAM utilisation
    $Memory = Get-MemoryInformation

    $RAMStatus = if ($Memory.RAMUtilisation -ge $RAMWarningThreshold) {
        "Warning"
    } else {
        "Healthy"
    }

    $HealthResults += [PSCustomObject]@{
        Check   = "RAM Utilisation"
        Status  = $RAMStatus
        Details = "$($Memory.RAMUtilisation)% memory in use"
    }

    # Check CPU utilisation
    $Processor = Get-CimInstance -ClassName Win32_Processor

    $CPUUsage = [math]::Round(
        ($Processor | Measure-Object -Property LoadPercentage -Average).Average,
        2
    )

    $CPUStatus = if ($CPUUsage -ge $CPUWarningThreshold) {
        "Warning"
    } else {
        "Healthy"
    }

    $HealthResults += [PSCustomObject]@{
        Check   = "CPU Utilisation"
        Status  = $CPUStatus
        Details = "$CPUUsage% CPU utilisation"
    }

    # Check network connectivity
    $NetworkConnected = Test-Connection -ComputerName $ConnectivityTarget -Count 2 -Quiet -ErrorAction SilentlyContinue

    $NetworkStatus = if ($NetworkConnected) {
        "Healthy"
    } else {
        "Warning"
    }

    $HealthResults += [PSCustomObject]@{
        Check   = "Network Connectivity"
        Status  = $NetworkStatus
        Details = "Connectivity test to $ConnectivityTarget"
    }

    # Check important Windows services
    $ImportantServices = @(
        "RpcSs",
        "Winmgmt",
        "EventLog",
        "Dhcp",
        "Dnscache",
        "LanmanWorkstation"
    )

    foreach ($ServiceName in $ImportantServices) {

        $Service = Get-Service -Name $ServiceName -ErrorAction SilentlyContinue

        if ($null -eq $Service) {
            $ServiceStatus = "Not Found"
            $ServiceDetails = "Service could not be located"
        }
        elseif ($Service.Status -ne "Running") {
            $ServiceStatus = "Warning"
            $ServiceDetails = "Service is not running"
        }
        else {
            $ServiceStatus = "Healthy"
            $ServiceDetails = "Service is running"
        }

        $HealthResults += [PSCustomObject]@{
            Check   = "Windows Service - $ServiceName"
            Status  = $ServiceStatus
            Details = $ServiceDetails
        }
    }

    # Calculate overall computer health
    $Warnings = @(
        $HealthResults | Where-Object {
            $_.Status -eq "Warning" -or $_.Status -eq "Not Found"
        }
    )

    $OverallHealth = if ($Warnings.Count -gt 0) {
        "Warning"
    } else {
        "Healthy"
    }

    Write-Output "Overall Computer Health: $OverallHealth"

    $HealthResults

}
