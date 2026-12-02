
# Northstar Game Studio - ITAM Reporting
# Read-only Snipe-IT REST API
# Compatible with Windows PowerShell 5.1

$ErrorActionPreference = "Stop"
$BaseURL = "http://192.168.222.128:8000/api/v1"

$SecureToken = Read-Host "Enter API Token" -AsSecureString
$Credential = New-Object System.Net.NetworkCredential("", $SecureToken)

$Headers = @{
    Authorization = "Bearer " + $Credential.Password
    Accept = "application/json"
}

Remove-Variable Credential, SecureToken

try {
    Write-Host "[INFO] Retrieving Snipe-IT inventory..."

    $Assets = Invoke-RestMethod `
        -Uri "$BaseURL/hardware?limit=100" `
        -Headers $Headers `
        -Method Get `
        -MaximumRedirection 0

    $Licenses = Invoke-RestMethod `
        -Uri "$BaseURL/licenses?limit=100" `
        -Headers $Headers `
        -Method Get `
        -MaximumRedirection 0

    # Verify that all requested records were retrieved.
    if ($null -eq $Assets.total -or
        $null -eq $Licenses.total -or
        $Assets.total -ne @($Assets.rows).Count -or
        $Licenses.total -ne @($Licenses.rows).Count) {
        throw "Incomplete inventory response."
    }

    # Hardware inventory report
    $HardwareReport = @(
        foreach ($Asset in $Assets.rows) {
            [PSCustomObject]@{
                AssetTag = $Asset.asset_tag
                AssetName = $Asset.name
                SerialNumber = $Asset.serial
                Model = $Asset.model.name
                StatusLabel = $Asset.status_label.name
                Status = $Asset.status_label.status_meta
                AssignedTo = $Asset.assigned_to.name
                Location = $Asset.location.name
            }
        }
    )

    # Software license utilization report
    $LicenseReport = @(
        foreach ($License in $Licenses.rows) {

            if ($null -eq $License.seats -or
                $null -eq $License.remaining -or
                $null -eq $License.free_seats_count) {
                throw "Required license fields missing."
            }

            $Total = [int]$License.seats
            $Assigned = $Total - [int]$License.remaining
            $Available = [int]$License.free_seats_count

            $Utilization = if ($Total -gt 0) {
                [math]::Round($Assigned / $Total * 100, 2)
            } else {
                0
            }

            [PSCustomObject]@{
                Software = $License.name
                TotalSeats = $Total
                AssignedSeats = $Assigned
                AvailableSeats = $Available
                UtilizationPct = $Utilization
            }
        }
    )

    # Identify products with no available seats
    $ShortageReport = @(
        $LicenseReport |
            Where-Object { $_.AvailableSeats -eq 0 }
    )

    # Create report directory
    $OutputFolder = Join-Path $PSScriptRoot "reports"

    New-Item -ItemType Directory `
        -Path $OutputFolder -Force | Out-Null

    # Export CSV reports
    $HardwareReport |
        Export-Csv "$OutputFolder\Hardware-Inventory.csv" `
        -NoTypeInformation -Encoding UTF8

    $LicenseReport |
        Export-Csv "$OutputFolder\License-Utilization.csv" `
        -NoTypeInformation -Encoding UTF8

    if ($ShortageReport.Count -gt 0) {
        $ShortageReport |
            Export-Csv "$OutputFolder\License-Shortage.csv" `
            -NoTypeInformation -Encoding UTF8
    } else {
        "Software,TotalSeats,AssignedSeats,AvailableSeats,UtilizationPct" |
            Set-Content "$OutputFolder\License-Shortage.csv" -Encoding UTF8
    }

    # Calculate summary
    $TotalSeats = ($LicenseReport |
        Measure-Object TotalSeats -Sum).Sum

    $AssignedSeats = ($LicenseReport |
        Measure-Object AssignedSeats -Sum).Sum

    $AvailableSeats = ($LicenseReport |
        Measure-Object AvailableSeats -Sum).Sum

    # Display results
    Write-Host ""
    Write-Host "NORTHSTAR ITAM REPORT" -ForegroundColor Cyan
    Write-Host "Generated: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
    Write-Host "----------------------------------------"
    Write-Host "Hardware Assets: $($HardwareReport.Count)"
    Write-Host "License Products: $($LicenseReport.Count)"
    Write-Host "Total Seats: $TotalSeats"
    Write-Host "Assigned Seats: $AssignedSeats"
    Write-Host "Available Seats: $AvailableSeats"
    Write-Host "Products Without Free Seats: $($ShortageReport.Count)"
    Write-Host ""

    $HardwareReport |
        Format-Table AssetTag, Status, AssignedTo -AutoSize

    $LicenseReport |
        Format-Table -AutoSize

    Write-Host "[SUCCESS] Reports generated." -ForegroundColor Green
    Write-Host "Output: $OutputFolder"

}
catch {
    Write-Host "[ERROR] Report generation failed." -ForegroundColor Red

    if ($_.Exception.Response) {
        Write-Host "HTTP Status:" ([int]$_.Exception.Response.StatusCode)
    } else {
        Write-Host "Check connectivity, response fields and output permissions."
    }

    exit 1
}
finally {
    Remove-Variable Headers -ErrorAction SilentlyContinue
}
