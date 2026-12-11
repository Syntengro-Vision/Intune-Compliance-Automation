<#
.SYNOPSIS
    Exports Microsoft Intune Device Categories to a CSV for backup and audit purposes.
    
.DESCRIPTION
    Connects to Microsoft Graph and retrieves all configured device categories.
    Aligned with CMMC Configuration Management (CM) best practices.
#>

# 1. Requires: Install-Module Microsoft.Graph.DeviceManagement -Scope CurrentUser
#Requires -Modules Microsoft.Graph.Authentication, Microsoft.Graph.DeviceManagement

# 2. Connect to Microsoft Graph
# Requires DeviceManagementConfiguration.Read.All permissions
Connect-MgGraph -Scopes "DeviceManagementConfiguration.Read.All" -NoWelcome

# 3. Define Export Path
$ExportPath = Join-Path -Path (Get-Location) -ChildPath "IntuneCategories_Backup_$(Get-Date -Format 'yyyyMMdd').csv"

try {
    # 4. Fetch Categories
    Write-Host "Fetching Intune Device Categories..." -ForegroundColor Cyan
    $Categories = Get-MgDeviceManagementDeviceCategory -ErrorAction Stop

    # 5. Export to CSV
    if ($Categories) {
        $Categories | Select-Object Id, DisplayName, Description | Export-Csv -Path $ExportPath -NoTypeInformation
        Write-Host "Successfully exported to: $ExportPath" -ForegroundColor Green
    } else {
        Write-Host "No categories found in this tenant." -ForegroundColor Yellow
    }
}
catch {
    Write-Error "Failed to retrieve categories: $($_.Exception.Message). Ensure you have DeviceManagementConfiguration.Read.All."
}
finally {
    # 6. Disconnect
    if (Get-MgContext) { Disconnect-MgGraph | Out-Null }
}
