# Group Policy Management

This module documents computer-based and user-based Group Policy configurations implemented in the Windows Server 2022 and Windows 11 lab environment.

## 1. Computer-Based Policy: USB Storage Restriction

**GPO Name:** `GPO-WIN11-USB-Restriction`

**Target OU:** `AzureLab_Computers`

**Client:** `WIN11`

Registry configuration:

```powershell
Set-GPRegistryValue -Name "GPO-WIN11-USB-Restriction" -Key "HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR" -ValueName "Start" -Type DWord -Value 4
```

Validation:

- GPO link verified in Group Policy Management.
- Registry value verified on Windows 11.
- `USBSTOR Start = 4`.
- Computer policy verified using `gpresult /r /scope computer`.

The policy configuration was verified. Physical USB device blocking was not independently tested.

## 2. User-Based Policy: Control Panel Restriction

**GPO Name:** `GPO-WIN11-ControlPanel-Restriction`

**Target OU:** `AzureLab_Users`

Registry configuration:

```powershell
Set-GPRegistryValue -Name "GPO-WIN11-ControlPanel-Restriction" -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -ValueName "NoControlPanel" -Type DWord -Value 1
```

Validation:

- GPO link verified in Group Policy Management.
- Policy applied to the test user.
- User-side RSOP verified using `gpresult /r /scope user`.
- Control Panel restriction behavior tested with the test account.

## 3. Validation Commands

Computer policy:

```powershell
gpresult /r /scope computer
```

User policy:

```powershell
gpresult /r /scope user
```

Registry verification:

```powershell
Get-ItemProperty -Path "HKLM:\SYSTEM\CurrentControlSet\Services\USBSTOR" -Name Start
```

## Learning Outcomes

- GPO creation and OU linking
- Computer versus user policy targeting
- Registry-based policy configuration
- Group Policy troubleshooting
- RSOP validation
