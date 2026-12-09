# Hybrid Identity – Active Directory and Microsoft Entra ID

## Overview

This module documents the hybrid identity lab connecting on-premises Active Directory with Microsoft Entra ID using Microsoft Entra Connect Sync.

## 1. Infrastructure

- Windows Server 2022 Domain Controller
- Active Directory Domain Services
- DNS
- Microsoft Entra ID
- Microsoft Entra Connect Sync

## 2. Synchronization Configuration

The Entra Connect Sync scheduler was inspected.

Verified configuration:
- Sync cycle interval: 30 minutes
- Sync cycle type: Delta
- Sync enabled: True
- Staging mode: False
- Scheduler suspended: False

## 3. User Synchronization

A dedicated test user was created in Active Directory:

- Account: `azure.lab01`
- Source: Active Directory
- Target: Microsoft Entra ID

The synchronized account was located in Entra ID and sign-in was successfully tested.

## 4. Group Synchronization

The following security groups were created in Active Directory and synchronized:

- `GG_AzureLab_Users`
- `GG_AzureLab_Contributors`

Group membership was used in the Azure RBAC scenarios.

## 5. Authentication and MFA

Security Defaults were enabled in the Entra ID tenant.

The test account's sign-in logs were reviewed.

Verified:
- Successful Azure Portal sign-in
- Multifactor authentication requirement
- Security Defaults authentication policy
- MFA requirement satisfied by an existing token claim

Note: The sign-in log confirmed MFA satisfaction through a token claim. A fresh Authenticator prompt was not independently verified during that specific sign-in.

## Learning Outcomes

- Hybrid identity fundamentals
- Active Directory to Entra ID synchronization
- User and group synchronization
- Entra ID sign-in log analysis
- MFA and Security Defaults awareness
