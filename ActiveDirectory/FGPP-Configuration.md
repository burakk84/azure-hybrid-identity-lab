# Fine-Grained Password Policy (FGPP)

## Overview

This module documents the implementation of a Fine-Grained Password Policy (FGPP) in Active Directory.

A Password Settings Object (PSO) was created and assigned to a dedicated security group.

## Policy Configuration

**Policy Name:** `PSO-AzureLab-Users`

**Target Group:** `GG_AzureLab_Users`

| Setting | Value |
|---|---:|
| Minimum password length | 12 |
| Password complexity | Disabled |
| Password history | 3 |
| Maximum password age | 90 days |
| Lockout threshold | 5 attempts |
| Lockout duration | 5 minutes |
| Precedence | 10 |

## Implementation

The policy was created using the Active Directory PowerShell module.

```powershell
New-ADFineGrainedPasswordPolicy -Name "PSO-AzureLab-Users" -Precedence 10 -MinPasswordLength 8 -ComplexityEnabled $false -PasswordHistoryCount 3 -MaxPasswordAge "90.00:00:00" -LockoutThreshold 5 -LockoutDuration "00:05:00" -LockoutObservationWindow "00:05:00"
```

The policy was assigned to the security group:

```powershell
Add-ADFineGrainedPasswordPolicySubject -Identity "PSO-AzureLab-Users" -Subjects "GG_AzureLab_Users"
```

## Validation

- PSO object creation verified.
- Security group assignment verified.
- Policy configuration inspected using PowerShell.

Note: Account lockout behavior was not independently tested.

## Learning Outcomes

- Fine-Grained Password Policy management
- Password Settings Objects
- Group-based password policy assignment
- Active Directory security configuration
