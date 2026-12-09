# Microsoft Azure & Hybrid Identity Lab

**Hands-on Microsoft infrastructure, identity management, cloud access control, and PowerShell automation project.**

## Project Overview

This repository documents my hands-on lab environment focused on Microsoft Azure, Microsoft Entra ID, Active Directory, Group Policy Management, and PowerShell automation.

The goal is to build practical skills in hybrid identity management, enterprise infrastructure administration, security policies, and cloud technologies.

## Lab Environment

- Windows Server 2022 Datacenter Evaluation
- Windows 11 Pro
- Hyper-V Virtualization
- Active Directory Domain Services (AD DS)
- DNS
- Microsoft Entra ID
- Microsoft Entra Connect Sync
- Microsoft Azure
- PowerShell

## Implemented Modules

### 1. Active Directory Management
- Domain Controller deployment and validation
- Organizational Unit management
- User and security group administration
- Windows 11 domain join

### 2. Hybrid Identity
- Active Directory and Microsoft Entra ID synchronization
- User synchronization validation
- Security group synchronization
- Entra ID sign-in log review
- MFA requirement validation using Security Defaults

### 3. Azure RBAC
- Azure Resource Group deployment
- Reader role assignment
- Contributor role assignment
- Access verification through Azure IAM

*Note: Contributor access was configured and verified in IAM, but resource creation was not tested.*

### 4. Group Policy Management
- Computer-based USB storage restriction
- User-based Control Panel restriction
- GPO linking and configuration
- Registry-based policy validation
- Group Policy Results (RSOP) analysis

### 5. Fine-Grained Password Policy
- Password Settings Object (PSO) creation
- Security group-based policy assignment
- Password length and complexity configuration
- Account lockout policy configuration

*Note: Policy configuration and assignment were verified. Account lockout behavior was not tested.*

### 6. PowerShell Automation
- CSV-based bulk AD user provisioning
- Automated security group membership
- Existing user detection
- Error handling and logging
- Repeat execution validation

## Repository Structure

```text
azure-hybrid-identity-lab/
├── ActiveDirectory/
├── Azure/
├── GroupPolicy/
├── HybridIdentity/
├── Evidence/
├── README.md
└── .gitignore
```

## Project Objectives

- Develop practical Microsoft Azure skills
- Understand hybrid identity architecture
- Improve Active Directory administration
- Automate administrative tasks with PowerShell
- Implement identity and access management scenarios
- Document real-world infrastructure use cases

## Disclaimer

This is a personal learning and development lab. It is not a production environment.

Sensitive information, credentials, and tenant-specific identifiers are excluded from this repository.

---

**Status:** Ongoing project — continuously expanding with new scenarios and technical implementations.
