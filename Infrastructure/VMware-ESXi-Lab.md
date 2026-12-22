# VMware ESXi 8 Infrastructure Lab

## Overview

This document records the VMware-based infrastructure lab used to build and validate a small Windows domain environment. The lab is an ongoing personal learning project; it is not a production deployment.

## Platform and virtual machines

- Hypervisor: VMware ESXi 8.0 Update 3
- Storage: ESXi datastore
- Virtual networking: one provider-facing network and one isolated lab network
- Server operating system: Windows Server 2022
- Client operating system: Windows 11 Pro

| Virtual machine | Role | vCPU | RAM | Disk | Network |
|---|---|---:|---:|---:|---|
| SRV-NAT01 | NAT and routing | 2 | 4 GB | 60 GB | Provider-facing + isolated lab |
| SRV-DC01 | Active Directory, DNS and DHCP | 4 | 8 GB | 70 GB | Isolated lab |
| WIN11-CLO1 | Windows 11 domain client | 2 | 8 GB | 64 GB | Isolated lab |

## Network topology

The lab uses two separate virtual networks:

- **VM Network** — provider-facing uplink used by the NAT virtual machine. Public addressing details are intentionally omitted from this public repository.
- **AD-LAB** — isolated standard virtual switch with no physical uplink.

The internal lab subnet is `10.10.10.0/24`.

| Component | Internal address / configuration |
|---|---|
| SRV-NAT01 LAN | `10.10.10.1/24` |
| SRV-DC01 | `10.10.10.10/24` |
| DHCP scope | `10.10.10.100–10.10.10.200` |
| Default gateway for lab clients | `10.10.10.1` |
| DNS for lab clients | `10.10.10.10` |
| Active Directory domain | `atlas.lab` |

The NAT server provides outbound connectivity for the isolated lab subnet. The ESXi management interface is kept separate from the lab configuration and is not modified as part of these steps.

## NAT and routing

On SRV-NAT01, the Remote Access and Routing features were installed and configured for routing-only operation:

```powershell
Install-WindowsFeature RemoteAccess,Routing -IncludeManagementTools
Install-RemoteAccess -VpnType RoutingOnly
New-NetNat -Name "ATLAS-LAB-NAT" -InternalIPInterfaceAddressPrefix "10.10.10.0/24"
```

The internal interface uses `10.10.10.1/24` and does not have a default gateway. The provider-facing interface has the upstream gateway. Public IP addresses and provider-specific details are excluded from this documentation.

## Domain services

SRV-DC01 hosts the `atlas.lab` Active Directory domain and provides DNS and DHCP services.

Implemented configuration:

- Active Directory Domain Services forest deployment.
- DNS service and external DNS forwarders.
- DHCP authorization and an active IPv4 scope.
- Organizational Units for Users, Groups, Computers, Servers and ServiceAccounts.
- Domain users and role-based global security groups.
- Windows 11 domain join.

Representative DHCP configuration:

```powershell
Install-WindowsFeature DHCP -IncludeManagementTools
Add-DhcpServerInDC -DnsName "SRV-DC01.atlas.lab" -IpAddress 10.10.10.10
Add-DhcpServerv4Scope -Name "ATLAS-LAB" -StartRange 10.10.10.100 -EndRange 10.10.10.200 -SubnetMask 255.255.255.0 -State Active
Set-DhcpServerv4OptionValue -ScopeId 10.10.10.0 -Router 10.10.10.1 -DnsServer 10.10.10.10 -DnsDomain "atlas.lab"
```

## Windows 11 client

The Windows 11 Pro virtual machine was connected to the isolated `AD-LAB` network and joined to `atlas.lab`.

Validated client details:

- Computer name: `WIN11-CLO1`
- Domain: `atlas.lab`
- DHCP address: `10.10.10.100` at the time of validation
- DNS server: `10.10.10.10`
- Default gateway: `10.10.10.1`

The client successfully authenticated with a domain user account. The DHCP address is a lab observation and may change if the lease is renewed or the scope is modified.

## Validation performed

- Confirmed domain controller and DNS/DHCP configuration.
- Confirmed the Windows 11 client received an address from the lab DHCP scope.
- Confirmed domain membership from the client.
- Confirmed connectivity to the domain controller services.
- Confirmed outbound connectivity through the NAT server.

## Security and publication notes

- No public IP address, credentials, passwords, tokens, tenant identifiers or provider access details are included.
- Example domain and private lab addresses are used only to describe this isolated test environment.
- Do not reuse the sample configuration unchanged in a production network.
- Screenshots should be reviewed and sanitized before being committed.

## Next steps

- Add sanitized architecture and configuration screenshots.
- Continue documenting Group Policy and PowerShell administration scenarios.
- Extend the lab with Microsoft Entra ID and hybrid identity integration.

**Status:** Initial infrastructure and domain connectivity validated; documentation and lab scenarios are ongoing.
