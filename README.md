# Intune Compliance Reminder & Audit Logger

## Overview
This project automates the monthly review process for Microsoft Intune Device Categories. It leverages the Power Platform to ensure that endpoint categories are audited regularly, providing a timestamped trail for compliance standards (CMMC/SOC2).

## Logic Flow
1. **Recurrence Trigger:** Scheduled for the 1st of every month.
2. **Audit Shell:** Creates a 'Pending' entry in a SharePoint list.
3. **Adaptive Card:** Pushes a JSON-based card to Teams with two actions:
   - **Deep Link:** Opens the specific Intune Category blade.
   - **Submit Action:** Signs off on the audit and updates SharePoint.
4. **Data Logging:** Updates the SharePoint entry with the auditor's identity and completion timestamp.

## Technical Components
- **Power Automate:** Logic engine and Teams integration.
- **Adaptive Cards (JSON):** Interactive UI for zero-friction sign-off.
- **SharePoint Online:** Secure backend for audit logging.

### Scripts * [Get-IntuneCategories.ps1](./scripts/Get-IntuneCategories.ps1) - Backup current categories to CSV.

## Why this approach?
Unlike traditional apps, this solution meets the administrator where they work (Teams), reducing "tool fatigue" and ensuring 100% compliance adherence through automated reminders.
