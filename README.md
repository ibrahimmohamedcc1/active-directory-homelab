# Active Directory Home Lab

## Project Overview

This project documents the deployment and administration of a Windows Server Active Directory home lab using Oracle VirtualBox.

The purpose of this lab is to develop practical IT skills in Windows Server administration, Active Directory, DNS, Group Policy, PowerShell, user management, and network troubleshooting.

## Technologies Used

- Windows Server
- Windows 11
- Oracle VirtualBox 7.2.20
- Active Directory Domain Services (AD DS)
- DNS
- Group Policy Management
- PowerShell
- TCP/IP Networking

## Lab Environment

| Component | Configuration |
|---|---|
| Domain Controller | AD-DC-01 |
| Client Machine | CLIENT-01 |
| Domain Name | homelab.test |
| Domain Controller IP | 192.168.50.10 |
| Network | VirtualBox NAT and Internal Network |
| Hypervisor | Oracle VirtualBox |

## Active Directory Structure

### Organizational Units

The following Organizational Units were created to organize domain resources:

- IT
- HR
- Finance
- Employees

### Security Groups

| Group | Purpose |
|---|---|
| IT-Staff | IT department access |
| HR-Staff | HR department access |
| Finance-Staff | Finance department access |
| All-Employees | General employee grouping |

## Group Policy Configuration

A Group Policy Object named **Workstation Security Policy** was created to configure security settings.

Configured settings include:

- Minimum password length: 12 characters
- Password complexity: Enabled
- Password history: 5 passwords
- Maximum password age: 90 days
- Minimum password age: 1 day
- Account lockout threshold: 5 attempts
- Account lockout duration: 15 minutes
- Built-in Administrator account rename: IT-Admin

*Note: Effective policy application should be verified on the client machine before claiming successful enforcement.*

## PowerShell Administration

PowerShell was used to manage and inspect Active Directory objects.

Examples of administrative tasks:

- Retrieve domain users
- Retrieve Active Directory groups
- Verify custom security groups
- Create and manage domain accounts

Example commands:

```powershell
Get-ADUser -Filter * | Select-Object Name, SamAccountName

Get-ADGroup -Filter * | Select-Object Name

Get-ADOrganizationalUnit -Filter * | Select-Object Name
```

## Network Troubleshooting

Network and domain diagnostics were performed using:

```powershell
ipconfig /all

nslookup homelab.test

ping 192.168.50.10

dcdiag
```

These commands were used to inspect network configuration, test connectivity, resolve domain names, and evaluate domain controller health.

## Project Screenshots

Screenshots will be added to document the lab configuration and results.

Planned evidence:

- VirtualBox virtual machines
- Windows Server configuration
- Active Directory Users and Computers
- Organizational Unit structure
- Security groups
- Group Policy settings
- PowerShell administration
- Network diagnostic results

## Skills Demonstrated

- Windows Server administration
- Active Directory management
- Organizational Unit design
- Security group management
- Group Policy configuration
- PowerShell administration
- DNS troubleshooting
- Network connectivity testing
- Virtual machine deployment

## Project Status

This project is actively being developed. Configurations and test results are documented as they are completed and verified.
