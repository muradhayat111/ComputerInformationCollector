
function Get-NetworkInformation {

    $Adapters = Get-CimInstance -ClassName Win32_NetworkAdapterConfiguration -Filter "IPEnabled = True"

    foreach ($Adapter in $Adapters) {

        $NetworkAdapter = Get-CimInstance -ClassName Win32_NetworkAdapter -Filter "DeviceID = '$($Adapter.Index)'"

        [PSCustomObject]@{
            AdapterName     = $NetworkAdapter.NetConnectionID
            Description     = $Adapter.Description
            MACAddress      = $Adapter.MACAddress
            IPv4Address     = ($Adapter.IPAddress | Where-Object { $_ -match '^\d{1,3}(\.\d{1,3}){3}$' }) -join ", "
            IPv6Address     = ($Adapter.IPAddress | Where-Object { $_ -match ':' }) -join ", "
            SubnetMask      = $Adapter.IPSubnet -join ", "
            DefaultGateway  = $Adapter.DefaultIPGateway -join ", "
            DNSServers      = $Adapter.DNSServerSearchOrder -join ", "
            DHCPEnabled     = $Adapter.DHCPEnabled
            DHCPServer      = $Adapter.DHCPServer
            AdapterStatus   = $NetworkAdapter.NetEnabled
        }

    }

}
