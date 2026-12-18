
function Get-MemoryInformation {

    $OS = Get-CimInstance -ClassName Win32_OperatingSystem
    $Computer = Get-CimInstance -ClassName Win32_ComputerSystem

    $TotalMemory = $Computer.TotalPhysicalMemory
    $AvailableMemory = $OS.FreePhysicalMemory * 1KB
    $UsedMemory = $TotalMemory - $AvailableMemory

    $MemoryUsage = ($UsedMemory / $TotalMemory) * 100

    [PSCustomObject]@{
        TotalInstalledRAMGB = [math]::Round($TotalMemory / 1GB, 2)
        AvailableRAMGB      = [math]::Round($AvailableMemory / 1GB, 2)
        UsedRAMGB            = [math]::Round($UsedMemory / 1GB, 2)
        RAMUtilisation       = [math]::Round($MemoryUsage, 2)
    }

}
