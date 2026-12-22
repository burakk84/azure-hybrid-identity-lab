# PowerShell Remote Administration and Inventory

## Overview
PowerShell Remoting was enabled on the Windows 11 domain client WIN11-CLO1 for administration from SRV-DC01.

## Enable remoting on the client

~~~powershell
Enable-PSRemoting -Force
Get-Service WinRM
~~~

WinRM was confirmed Running. From SRV-DC01, TCP port 5985 returned TcpTestSucceeded=True.

## Open a remote session

~~~powershell
Enter-PSSession -ComputerName WIN11-CLO1 -Credential ATLAS\Administrator
~~~

The remote prompt identified WIN11-CLO1. Invoke-Command was also used for non-interactive remote execution.

## Remote service management

~~~powershell
Invoke-Command -ComputerName WIN11-CLO1 -ScriptBlock {
    Start-Service wuauserv
    Get-Service wuauserv
}

Invoke-Command -ComputerName WIN11-CLO1 -ScriptBlock {
    Restart-Service Spooler -Force
    Get-Service Spooler
}
~~~

Windows Update and Print Spooler were confirmed Running after the operations.

## Remote process inventory

~~~powershell
Invoke-Command -ComputerName WIN11-CLO1 -ScriptBlock {
    Get-Process |
        Sort-Object CPU -Descending |
        Select-Object -First 10 ProcessName, Id, CPU
}
~~~

The CPU field is accumulated process CPU time, not instantaneous utilization.

## Installed software inventory

~~~powershell
Invoke-Command -ComputerName WIN11-CLO1 -ScriptBlock {
    $paths = @(
        'HKLM:\Software\Microsoft\Windows\CurrentVersion\Uninstall\*',
        'HKLM:\Software\WOW6432Node\Microsoft\Windows\CurrentVersion\Uninstall\*'
    )
    Get-ItemProperty -Path $paths |
        Where-Object DisplayName |
        Select-Object DisplayName, DisplayVersion, Publisher |
        Sort-Object DisplayName
}
~~~

## Centralized hardware and disk inventory

~~~powershell
$Computers = @("WIN11-CLO1")

$Inventory = Invoke-Command -ComputerName $Computers -ScriptBlock {
    $System = Get-CimInstance Win32_ComputerSystem
    $OS = Get-CimInstance Win32_OperatingSystem
    $Disk = Get-CimInstance Win32_LogicalDisk -Filter "DeviceID='C:'"

    [PSCustomObject]@{
        ComputerName = $env:COMPUTERNAME
        User         = $System.UserName
        RAM_GB       = [math]::Round($System.TotalPhysicalMemory / 1GB, 2)
        OS           = $OS.Caption
        FreeDiskGB   = [math]::Round($Disk.FreeSpace / 1GB, 2)
        ReportDate   = Get-Date -Format "yyyy-MM-dd HH:mm"
    }
}

$Inventory | Export-Csv "C:\ATLAS-Inventory.csv" -NoTypeInformation -Encoding UTF8
~~~

The CSV export was created and read back successfully on SRV-DC01.

## Observed client inventory

| Property | Observed value |
|---|---|
| Computer | WIN11-CLO1 |
| Domain | atlas.lab |
| Logged-on user during inventory | ATLAS\ayseyilmaz |
| RAM | 8 GB |
| Processor | Intel Xeon E5-2697 v4, 2 logical processors |
| C: capacity | Approximately 62.83 GB |
| C: free space | Approximately 36.33 GB |
| Operating system | Windows 11 Pro |

Values are observations from the lab session and can change.

## Security notes
- Use least-privilege administrative accounts in real environments.
- Keep WinRM restricted to trusted management networks and appropriate firewall profiles.
- Never commit credentials, passwords, public IP addresses or private connection details.
- Review commands before adapting them to production.

**Status:** Remote session, process query, service operations, software inventory and CSV export validated on WIN11-CLO1.
