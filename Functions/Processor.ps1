
function Get-ProcessorInformation {

    $Processor = Get-CimInstance -ClassName Win32_Processor

    [PSCustomObject]@{
        ProcessorName       = $Processor.Name
        Manufacturer        = $Processor.Manufacturer
        PhysicalCores       = $Processor.NumberOfCores
        LogicalProcessors   = $Processor.NumberOfLogicalProcessors
        MaxClockSpeedMHz    = $Processor.MaxClockSpeed
        ProcessorArchitecture = $Processor.Architecture
    }

}
