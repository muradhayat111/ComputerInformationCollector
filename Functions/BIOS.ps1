
function Get-BIOSInformation {

    $BIOS = Get-CimInstance -ClassName Win32_BIOS

    [PSCustomObject]@{
        Manufacturer = $BIOS.Manufacturer
        Version      = $BIOS.SMBIOSBIOSVersion
        SerialNumber = $BIOS.SerialNumber
        ReleaseDate  = $BIOS.ReleaseDate
        SMBIOSVersion = $BIOS.SMBIOSMajorVersion.ToString() + "." + $BIOS.SMBIOSMinorVersion.ToString()
    }

}
