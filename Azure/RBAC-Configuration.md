# Azure Role-Based Access Control (RBAC)

This module documents role-based access control configuration in the Microsoft Azure lab environment.

## 1. Environment

- Microsoft Azure subscription
- Resource Group: `RG-AzureLab`
- Microsoft Entra ID security groups

## 2. Role Assignments

Two security groups were used to demonstrate Azure RBAC.

| Security Group | Azure Role | Scope |
|---|---|---|
| GG_AzureLab_Users | Reader | RG-AzureLab |
| GG_AzureLab_Contributors | Contributor | RG-AzureLab |

## 3. Reader Role

The Reader role was assigned to `GG_AzureLab_Users` at the Resource Group scope.

Validation:
- Role assignment visible in Azure IAM.
- Test user access checked through group membership.
- Test user successfully accessed and viewed the Resource Group.

## 4. Contributor Role

The Contributor role was assigned to `GG_AzureLab_Contributors` at the Resource Group scope.

Validation:
- Role assignment visible in Azure IAM.
- Effective access checked for the test user through group membership.

Note: Resource creation or modification using the Contributor role was not operation-tested.

## 5. Access Control Design

This lab demonstrates group-based access management rather than assigning permissions individually to each user.

Benefits:
- Centralized permission management
- Easier onboarding and offboarding
- Role separation
- Reduced individual role assignment overhead

## Learning Outcomes

- Azure RBAC fundamentals
- Security group-based access assignment
- Resource Group scope management
- IAM role assignment validation
- Effective access review
