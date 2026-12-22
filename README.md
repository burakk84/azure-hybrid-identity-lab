# Microsoft Azure & Hybrid Identity Lab

**Hands-on Microsoft infrastructure, hybrid identity, cloud access control, and PowerShell automation project.**

![Status](https://img.shields.io/badge/Status-Ongoing-blue)
![Platform](https://img.shields.io/badge/Platforms-VMware%20%7C%20Microsoft%20Azure-0078D4)
![PowerShell](https://img.shields.io/badge/Automation-PowerShell-5391FE)

## Project Overview

This repository documents a practical hybrid identity and cloud infrastructure lab built using Microsoft technologies.

The project focuses on Active Directory administration, Microsoft Entra ID synchronization, Azure Role-Based Access Control (RBAC), Group Policy Management, Fine-Grained Password Policies, and PowerShell automation.

The objective is to develop and demonstrate practical skills in enterprise infrastructure, identity and access management, and cloud administration.

## Lab Architecture

```mermaid
flowchart TD
    A[Windows Server 2022] --> B[Active Directory Domain Services]
    B --> C[Users, Groups and OUs]
    B --> D[Microsoft Entra Connect Sync]
    D --> E[Microsoft Entra ID]
    E --> F[Azure RBAC]
    F --> G[Azure Resource Group]

    B --> H[Group Policy Management]
    H --> I[Windows 11 Client]

    B --> J[PowerShell Automation]
    J --> K[CSV User Provisioning]
    J --> L[Logging and Validation]
```

## Lab Environment

| Component | Technology |
|---|---|
| Virtualization | Hyper-V and VMware ESXi 8 (separate lab environments) |
| Domain Controller | Windows Server 2022 |
| Client | Windows 11 Pro |
| Directory Services | Active Directory Domain Services |
| Identity Platform | Microsoft Entra ID |
| Synchronization | Microsoft Entra Connect Sync |
| Cloud Platform | Microsoft Azure |
| Automation | PowerShell |

## Infrastructure Lab

### VMware ESXi 8 Infrastructure

- VMware ESXi 8.0 Update 3 virtualization host
- Windows Server 2022 NAT and routing virtual machine
- Isolated lab network using the `10.10.10.0/24` subnet
- Active Directory domain controller and Windows 11 client deployment
- NAT connectivity and client network validation

Documentation: [VMware ESXi Infrastructure Lab](Infrastructure/VMware-ESXi-Lab.md)

*Note: Public IP addresses, provider-specific details and credentials are intentionally excluded. This is a personal lab, not a production environment.*

## VMware Infrastructure and Centralized Administration

- VMware ESXi 8.0 Update 3 host and virtual machine architecture
- Isolated lab network and NAT routing
- Windows Server 2022 domain controller and Windows 11 client
- PowerShell Remoting and WinRM
- Remote service and software inventory
- Centralized hardware and disk inventory exported to CSV

Documentation:
- [VMware ESXi Infrastructure Lab](Infrastructure/VMware-ESXi-Lab.md)
- [Active Directory Domain Services Lab](ActiveDirectory/ADDS-Lab-Architecture.md)
- [PowerShell Remote Administration and Inventory](Infrastructure/PowerShell-Remote-Administration.md)
- [Group Policy Lab Implementation](GroupPolicy/GPO-Lab-Implementation.md)

## Implemented Modules

### 1. Active Directory Management

- Domain Controller deployment and validation
- Organizational Unit management
- User and security group administration
- Windows 11 domain join
- Fine-Grained Password Policy configuration

Documentation: [Active Directory](ActiveDirectory/ADDS-Lab-Architecture.md) | [Fine-Grained Password Policy](ActiveDirectory/FGPP-Configuration.md)

### 2. Hybrid Identity

- Active Directory and Microsoft Entra ID synchronization
- User synchronization validation
- Security group synchronization
- Entra ID sign-in log review
- MFA requirement validation using Security Defaults

Documentation: [Hybrid Identity](HybridIdentity/Entra-Connect-Notes.md)

### 3. Azure RBAC

- Azure Resource Group creation
- Reader role assignment to a security group
- Contributor role assignment to a security group
- Access verification through Azure IAM

Documentation: [Azure RBAC](Azure/RBAC-Configuration.md)

*Note: Contributor access was configured and verified in IAM, but resource creation was not tested.*

### 4. Group Policy Management

- Computer-based USB storage restriction
- User-based Control Panel restriction
- GPO linking and configuration
- Registry-based policy validation
- Group Policy Results (RSOP) analysis

Documentation: [Group Policy Management](GroupPolicy/GPO-Configuration.md) | [Current VMware Lab GPO Implementation](GroupPolicy/GPO-Lab-Implementation.md)

*Note: USB storage policy configuration and registry application were verified. Physical USB device blocking was not independently tested.*

### 5. PowerShell Automation

- CSV-based bulk Active Directory user provisioning
- Automated security group membership
- Existing user detection
- Error handling and logging
- Repeat execution validation

Files:
- [PowerShell User Provisioning Script](ActiveDirectory/Create-ADUsers.ps1)
- [Sample CSV](ActiveDirectory/Users-Sample.csv)

### 6. Fine-Grained Password Policy

- Password Settings Object (PSO) creation
- Security group-based policy assignment
- Password length and complexity configuration
- Account lockout policy configuration

Documentation: [FGPP Configuration](ActiveDirectory/FGPP-Configuration.md)

*Note: Policy configuration and group assignment were verified. Account lockout behavior was not tested.*

## Repository Structure

```text
azure-hybrid-identity-lab/
├── Infrastructure/
│   └── VMware-ESXi-Lab.md
├── ActiveDirectory/
│   ├── Create-ADUsers.ps1
│   ├── Users-Sample.csv
│   └── FGPP-Configuration.md
├── Azure/
│   └── RBAC-Configuration.md
├── GroupPolicy/
│   └── GPO-Configuration.md
├── HybridIdentity/
│   └── Entra-Connect-Notes.md
├── .gitignore
├── LICENSE
└── README.md
```

## Project Objectives

- Develop practical Microsoft Azure administration skills
- Understand hybrid identity architecture
- Improve Active Directory administration capabilities
- Automate administrative tasks using PowerShell
- Implement identity and access management scenarios
- Document practical infrastructure use cases

## Disclaimer

This is a personal learning and development lab created for educational and portfolio purposes. It is not a production environment.

Sensitive information, credentials, tenant identifiers, and private configuration values are excluded from this repository.

---

**Project Status:** Ongoing — new infrastructure, identity, automation, and cloud scenarios will be added continuously.
