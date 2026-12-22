# Active Directory Domain Services Lab

## Domain controller

| Setting | Value |
|---|---|
| Hostname | SRV-DC01 |
| Operating system | Windows Server 2022 |
| Domain | atlas.lab |
| NetBIOS name | ATLAS |
| IPv4 | 10.10.10.10/24 |
| Gateway | 10.10.10.1 |
| DNS | 10.10.10.10 |

Active Directory Domain Services and DNS were installed and the forest was created. DNS forwarders were configured for external name resolution.

## Organizational Unit structure

~~~text
ATLAS
├── Users
├── Groups
├── Computers
├── Servers
└── ServiceAccounts
~~~

The OU structure is under OU=ATLAS,DC=atlas,DC=lab.

## Users and security groups

Three sample domain users were created and enabled. Four global security groups were created:

- GG_All_Users
- GG_HR_Users
- GG_Finance_Users
- GG_IT_Support

Example group creation:

~~~powershell
$GroupOU = "OU=Groups,OU=ATLAS,DC=atlas,DC=lab"
New-ADGroup -Name "GG_All_Users" -SamAccountName "GG_All_Users" -GroupCategory Security -GroupScope Global -Path $GroupOU
New-ADGroup -Name "GG_HR_Users" -SamAccountName "GG_HR_Users" -GroupCategory Security -GroupScope Global -Path $GroupOU
New-ADGroup -Name "GG_Finance_Users" -SamAccountName "GG_Finance_Users" -GroupCategory Security -GroupScope Global -Path $GroupOU
New-ADGroup -Name "GG_IT_Support" -SamAccountName "GG_IT_Support" -GroupCategory Security -GroupScope Global -Path $GroupOU
~~~

Example membership assignment:

~~~powershell
Add-ADGroupMember -Identity "GG_All_Users" -Members ayseyilmaz,mehmetdemir,alikaya
Add-ADGroupMember -Identity "GG_HR_Users" -Members ayseyilmaz
Add-ADGroupMember -Identity "GG_Finance_Users" -Members mehmetdemir
Add-ADGroupMember -Identity "GG_IT_Support" -Members alikaya
~~~

The accounts are fictional lab data, not real employee records.

## Password policies

The default domain password policy was configured with a 10-character minimum, complexity enabled, password history of 24, maximum age of 42 days, and lockout after five invalid attempts. Lockout duration and observation window were set to 15 minutes.

The IT support group was assigned a Fine-Grained Password Policy named PSO_IT_StrongPassword with a 14-character minimum and a lower lockout threshold.

## Windows 11 domain join

The Windows 11 client WIN11-CLO1 joined atlas.lab. Membership was checked with:

~~~powershell
Get-CimInstance Win32_ComputerSystem | Select-Object Name, Domain, PartOfDomain
~~~

The client reported Domain=atlas.lab and PartOfDomain=True. A domain user successfully signed in.

## Validation

- AD DS, DNS, Kerberos, Netlogon and NTDS services were checked.
- User and group objects were queried and verified.
- Windows 11 domain membership was confirmed.
- Domain-user sign-in was successful.

**Status:** Core AD DS structure and client membership validated. This is a personal lab, not a production directory.
