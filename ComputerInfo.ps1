
# Load all PowerShell function files

$FunctionFiles = Get-ChildItem -Path "$PSScriptRoot\Functions" -Filter "*.ps1"

foreach ($File in $FunctionFiles) {

    . $File.FullName

}


# Collect computer information

$ComputerInfo = Get-ComputerInformation

$BIOSInfo = Get-BIOSInformation

$OperatingSystemInfo = Get-OperatingSystemInformation

$ProcessorInfo = Get-ProcessorInformation

$MemoryInfo = Get-MemoryInformation

$DiskInfo = Get-DiskInformation

$NetworkInfo = Get-NetworkInformation

$SoftwareInfo = Get-InstalledSoftware

$ServicesInfo = Get-WindowsServices

$HealthInfo = Get-ComputerHealth


# Prepare the Reports folder

$ReportsFolder = Join-Path -Path $PSScriptRoot -ChildPath "Reports"

if (!(Test-Path -Path $ReportsFolder)) {

    New-Item -Path $ReportsFolder -ItemType Directory -Force

}

# Generate report date and time

$ReportDate = Get-Date -Format "yyyy-MM-dd_HH-mm-ss"


# Generate Complete Computer Inventory CSV

$CompleteInventory = @(
    $ComputerInfo
    $BIOSInfo
    $OperatingSystemInfo
    $ProcessorInfo
    $MemoryInfo
    $DiskInfo
    $NetworkInfo
    $SoftwareInfo
    $ServicesInfo
    $HealthInfo
)

$CompleteInventory | Export-Csv -Path (Join-Path $ReportsFolder "ComputerInventory.csv") -NoTypeInformation


# Generate Complete Computer Inventory TXT

$CompleteInventory | Format-List * | Out-File -FilePath (Join-Path $ReportsFolder "ComputerInventory.txt") -Encoding UTF8


# Generate Hardware Information CSV

$HardwareReport = @(
    $ComputerInfo
    $BIOSInfo
    $OperatingSystemInfo
    $ProcessorInfo
    $MemoryInfo
    $DiskInfo
)

$HardwareReport | Export-Csv -Path (Join-Path $ReportsFolder "HardwareReport.csv") -NoTypeInformation

# Generate Network Information CSV

$NetworkReport = @(
    $NetworkInfo
)

$NetworkReport | Export-Csv -Path (Join-Path $ReportsFolder "NetworkReport.csv") -NoTypeInformation

# Generate Software Inventory CSV

$SoftwareReport = @(
    $SoftwareInfo
)

$SoftwareReport | Export-Csv -Path (Join-Path $ReportsFolder "SoftwareReport.csv") -NoTypeInformation

# Generate Windows Services CSV

$ServicesReport = @(
    $ServicesInfo
)

$ServicesReport | Export-Csv -Path (Join-Path $ReportsFolder "ServicesReport.csv") -NoTypeInformation

# Generate Computer Health TXT

$HealthInfo | Format-List * | Out-File -FilePath (Join-Path $ReportsFolder "HealthReport.txt") -Encoding UTF8

# Display Interactive Menu

function Show-ComputerInventoryMenu {

    Clear-Host

    Write-Host "========================================="
    Write-Host "       COMPUTER INVENTORY TOOLKIT"
    Write-Host "========================================="

    Write-Host ""
    Write-Host "1. Collect Computer Information"
    Write-Host "2. Collect BIOS Information"
    Write-Host "3. Collect Operating System Information"
    Write-Host "4. Collect Processor Information"
    Write-Host "5. Collect Memory Information"
    Write-Host "6. Collect Disk Information"
    Write-Host "7. Collect Network Information"
    Write-Host "8. Collect Installed Software"
    Write-Host "9. Collect Windows Services"
    Write-Host "10. Run Computer Health Check"
    Write-Host "11. Generate Complete Inventory Report"
    Write-Host "12. Exit"

    Write-Host ""
    Write-Host "========================================="

    $Selection = Read-Host "Select an option"

    return $Selection


}



# Process Menu Selection

do {

    $Selection = Show-ComputerInventoryMenu

    switch ($Selection) {

        "1" {
            Get-ComputerInformation | Format-List
        }

        "2" {
            Get-BIOSInformation | Format-List
        }

        "3" {
            Get-OperatingSystemInformation | Format-List
        }

        "4" {
            Get-ProcessorInformation | Format-List
        }

        "5" {
            Get-MemoryInformation | Format-List
        }

        "6" {
            Get-DiskInformation | Format-Table -AutoSize
        }

        "7" {
            Get-NetworkInformation | Format-List
        }

        "8" {
            Get-InstalledSoftware | Format-Table -AutoSize
        }

        "9" {
            Get-WindowsServices | Format-Table -AutoSize
        }

        "10" {
            Get-ComputerHealth | Format-Table -AutoSize
        }

        "11" {
            Write-Host "Complete inventory reports have been generated."
        }

        "12" {
            Write-Host "Exiting Computer Inventory Toolkit."
        }

        default {
            Write-Host "Invalid selection. Please choose a number between 1 and 12."
        }

    }

    if ($Selection -ne "12") {
        Read-Host "Press Enter to return to the menu"
    }

} while ($Selection -ne "12")
