# Group Policy Management Lab

## Overview

This document records Group Policy Objects configured in the atlas.lab lab domain.

## USB storage restriction

GPO: GPO-WIN11-USB-Restriction  
Target: OU=Computers,OU=ATLAS,DC=atlas,DC=lab

~~~powershell
Set-GPRegistryValue -Name "GPO-WIN11-USB-Restriction" -Key "HKLM\SYSTEM\CurrentControlSet\Services\USBSTOR" -ValueName "Start" -Type DWord -Value 4
~~~

The GPO was linked to the Computers OU and appeared in the Windows 11 computer-scope Group Policy Results. Physical USB device blocking was not independently tested.

## HR Control Panel restriction

GPO: GPO-HR-ControlPanel-Restriction  
Target: OU=Users,OU=ATLAS,DC=atlas,DC=lab

~~~powershell
Set-GPRegistryValue -Name "GPO-HR-ControlPanel-Restriction" -Key "HKCU\Software\Microsoft\Windows\CurrentVersion\Policies\Explorer" -ValueName "NoControlPanel" -Type DWord -Value 1
~~~

The intended security filtering group is GG_HR_Users. Client-side behavior should be validated by signing in with a member of that group. A successful end-user restriction test has not yet been recorded.

## Shared drive mapping

GPO: GPO-ATLAS-DriveMapping

A shared folder was created on SRV-DC01 and shared as Ortak. UNC path:

~~~text
\\SRV-DC01\Ortak
~~~

Share and NTFS permissions grant GG_All_Users access. Group Policy Preferences Drive Maps was configured with Action=Update, drive letter Z:, label ATLAS Ortak and reconnect enabled. The Z: drive was observed on the Windows 11 client.

## Logon PowerShell script

GPO: GPO-ATLAS-LogonScript

The logon script writes a timestamp, user and computer name to a per-user log file:

~~~powershell
$LogFolder = "$env:LOCALAPPDATA\ATLAS"
$LogFile = "$LogFolder\Logon.log"

New-Item -Path $LogFolder -ItemType Directory -Force | Out-Null
$LogEntry = "Date: $(Get-Date) | User: $env:USERDOMAIN\$env:USERNAME | Computer: $env:COMPUTERNAME"
Add-Content -Path $LogFile -Value $LogEntry
~~~

The script was placed in SYSVOL and added to the GPO's User Configuration logon scripts. The GPO link and script file were checked on the domain controller. Client-side execution remains to be verified.

## Group Policy validation

Computer-scope results on WIN11-CLO1 showed GPO-WIN11-USB-Restriction applied. User-scope results were collected while the Administrator account was active and do not establish final behavior for the intended HR or standard-user accounts.

~~~powershell
Get-GPInheritance -Target "OU=Users,OU=ATLAS,DC=atlas,DC=lab"
gpresult /r
gpupdate /force
~~~

**Status:** GPOs created and linked; Drive Mapping observed on the client. Some user-side and device-side effects remain pending end-user validation.
