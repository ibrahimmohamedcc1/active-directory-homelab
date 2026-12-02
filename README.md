# Active Directory Home Lab

Windows Server Active Directory home lab demonstrating domain administration, DNS, Group Policy, Organizational Unit (OU) design, Role-Based Access Control (RBAC), PowerShell administration, and network diagnostics.

## Project Overview

This project documents the deployment and administration of a Windows Server Active Directory home lab using Oracle VirtualBox. The goal is to build practical, verifiable skills in Windows Server administration, Active Directory Domain Services (AD DS), DNS, Group Policy, PowerShell, user/group management, and network troubleshooting.

## Network Architecture

`AD-DC-01` uses two separate network adapters: a VirtualBox NAT adapter for outbound internet access and an internal lab network (`192.168.50.0/24`) for isolated domain communication.

```mermaid
flowchart TD
    Internet["Internet"] --> NAT["VirtualBox NAT Network<br/>(10.0.2.0/24 | GW: 10.0.2.2)"]
    NAT -->|"Adapter 1: Ethernet (DHCP: 10.0.2.15)"| DC["AD-DC-01<br/>Windows Server | Domain Controller & DNS<br/>Static Internal IP: 192.168.50.10"]
    DC <-->|"Adapter 2: Ethernet 2 | Internal Network<br/>(192.168.50.0/24 | DNS: 192.168.50.10)"| Client["CLIENT-01<br/>Windows 11 Workstation<br/>(Domain Join Pending Verification)"]
