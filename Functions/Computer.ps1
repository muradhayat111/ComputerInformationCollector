
function Get-ComputerInformation {

    $Computer = Get-CimInstance -ClassName Win32_ComputerSystem

    [PSCustomObject]@{
        ComputerName = $Computer.Name
        Manufacturer = $Computer.Manufacturer
        Model        = $Computer.Model
        Domain       = $Computer.Domain
        PartOfDomain = $Computer.PartOfDomain
        SystemType   = $Computer.SystemType
    }

}
