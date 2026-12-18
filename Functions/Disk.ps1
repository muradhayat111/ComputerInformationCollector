
function Get-DiskInformation {

    param(
        [int]$WarningThreshold = 20
    )

    $Disks = Get-CimInstance -ClassName Win32_LogicalDisk -Filter "DriveType = 3"

    foreach ($Disk in $Disks) {

        $TotalSpace = $Disk.Size
        $FreeSpace = $Disk.FreeSpace
        $UsedSpace = $TotalSpace - $FreeSpace

        $FreePercentage = ($FreeSpace / $TotalSpace) * 100

        $Warning = if ($FreePercentage -lt $WarningThreshold) {
            "Low Disk Space"
        }
        else {
            "Normal"
        }

        [PSCustomObject]@{
            DriveLetter       = $Disk.DeviceID
            DriveName         = $Disk.VolumeName
            DriveType         = $Disk.DriveType
            TotalCapacityGB   = [math]::Round($TotalSpace / 1GB, 2)
            UsedSpaceGB       = [math]::Round($UsedSpace / 1GB, 2)
            AvailableSpaceGB  = [math]::Round($FreeSpace / 1GB, 2)
            FreeSpacePercent  = [math]::Round($FreePercentage, 2)
            Warning           = $Warning
        }
    }
}
