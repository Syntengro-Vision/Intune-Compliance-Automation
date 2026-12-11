# Intune Compliance Reminder &amp; Audit Logger

![Microsoft Intune](https://img.shields.io/badge/Microsoft%20Intune-0078D4?style=flat-square) ![Power Automate](https://img.shields.io/badge/Power%20Automate-0066FF?style=flat-square&logo=powerautomate&logoColor=white) ![Adaptive Cards](https://img.shields.io/badge/Adaptive%20Cards-6264A7?style=flat-square) ![SharePoint Online](https://img.shields.io/badge/SharePoint%20Online-0078D4?style=flat-square&logo=microsoftsharepoint&logoColor=white) ![PowerShell](https://img.shields.io/badge/PowerShell-5391FE?style=flat-square&logo=powershell&logoColor=white)

Automates the monthly review of **Microsoft Intune device categories** and records a timestamped sign-off for every review. That gives auditors a clean evidence trail for CMMC and SOC 2 configuration-management controls.

## How it works

```mermaid
flowchart LR
    A[Recurrence trigger<br/>1st of every month] --> B[Create 'Pending' audit entry<br/>SharePoint list]
    B --> C[Post Adaptive Card<br/>Microsoft Teams]
    C -->|Open Intune Categories| D[Admin reviews categories]
    D -->|Log &amp; Finalize Audit| E[Update entry with reviewer<br/>and completion time]
```

1. **Recurrence trigger:** runs on the 1st of every month.
2. **Audit shell:** creates a *Pending* entry in a SharePoint list.
3. **Adaptive Card:** posts to Teams with two actions:
   - **Deep link:** opens the Intune device-categories blade.
   - **Submit:** signs off on the review.
4. **Audit logging:** updates the SharePoint entry with the reviewer's identity and completion timestamp.

## Repository contents

| File | Purpose |
|---|---|
| [`AdaptiveCard.json`](./AdaptiveCard.json) | Teams card payload (Adaptive Card schema 1.4) |
| [`Get-IntuneCategories.ps1`](./Get-IntuneCategories.ps1) | Backs up the current Intune device categories to CSV through Microsoft Graph |

### Run the backup script

```powershell
# Requires the Microsoft.Graph.DeviceManagement module and DeviceManagementConfiguration.Read.All
.\Get-IntuneCategories.ps1
```

## Why this approach

It meets administrators where they already work (Teams) instead of adding another portal. The automatic reminders and timestamped sign-offs make sure no review gets missed silently.

---

<sub>Built by <b>Alejandro (Alex) Cortez</b> · Founder &amp; Chief Solutions Architect, <a href="https://syntengrovision.com">Syntengro Vision</a> · San Diego, CA</sub>
