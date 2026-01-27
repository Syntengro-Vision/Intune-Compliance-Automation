<#
.SYNOPSIS
    Exports Microsoft Intune Device Categories to a CSV for backup and audit purposes.
    
.DESCRIPTION
    Connects to Microsoft Graph and retrieves all configured device categories.
    Aligned with CMMC Configuration Management (CM) best practices.
#>

# 1. Install/Import Microsoft Graph Module if needed
if (!(Get-Module -ListAvailable Microsoft.Graph.DeviceManagement)) {
    Install-Module Microsoft.Graph.DeviceManagement -Scope CurrentUser -Force
}

# 2. Connect to Microsoft Graph
# Requires DeviceManagementConfiguration.Read.All permissions
Connect-MgGraph -Scopes "DeviceManagementConfiguration.Read.All"

# 3. Define Export Path
$ExportPath = "$HOME\Desktop\IntuneCategories_Backup_$(Get-Date -Format 'yyyyMMdd').csv"

try {
    # 4. Fetch Categories
    Write-Host "Fetching Intune Device Categories..." -ForegroundColor Cyan
    $Categories = Get-MgDeviceManagementDeviceCategory

    # 5. Export to CSV
    if ($Categories) {
        $Categories | Select-Object Id, DisplayName, Description | Export-Csv -Path $ExportPath -NoTypeInformation
        Write-Host "Successfully exported to: $ExportPath" -ForegroundColor Green
    } else {
        Write-Host "No categories found in this tenant." -ForegroundColor Yellow
    }
}
catch {
    Write-Error "Failed to retrieve categories. Ensure you have the correct Graph permissions."
}
finally {
    # 6. Disconnect
    Disconnect-MgGraph
}
