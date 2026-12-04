# Active Directory Homelab

Windows Server Active Directory homelab built with VirtualBox and PowerShell.

An educational project that demonstrates practical systems administration and networking skills: building a Windows domain from scratch, then administering it.

## Lab Environment

| Component | Details |
|-----------|---------|
| Hypervisor | VirtualBox 7.2.20 |
| Domain Controller | AD-DC-01 (Windows Server) |
| Client | CLIENT-01 (Windows 11) |
| Domain | homelab.test |

## Project Status

- [x] Install VirtualBox and create the virtual machines
- [x] Install Windows Server on AD-DC-01
- [x] Install Active Directory Domain Services (AD DS)
- [x] Promote AD-DC-01 to a domain controller for homelab.test
- [x] Create Organizational Units with PowerShell (HR, Employees)
- [x] Create domain user accounts
- [x] Install Windows 11 on CLIENT-01
- [ ] Join CLIENT-01 to homelab.test (in progress)
- [x] Configure the "Workstation Security Policy" GPO (password and lockout settings; client-side verification pending)
- [ ] Security groups
- [ ] Verify DNS configuration
- [ ] Automate user creation with PowerShell (script written, not yet run)

## Screenshots

### Domain controller (AD-DC-01)

![AD-DC-01 virtual machine details in VirtualBox](screenshots/01-virtualbox-ad-dc-01-vm-details.png)
*AD-DC-01 virtual machine in VirtualBox.*

![Windows Server setup, select image](screenshots/02-windows-server-setup-select-image.png)
*Installing Windows Server on AD-DC-01.*

![AD DS installation succeeded](screenshots/03-adds-installation-succeeded.png)
*Active Directory Domain Services role installed through Server Manager.*

![AD DS configuration, domain controller options](screenshots/04-adds-config-domain-controller-options.png)
*Promoting the server to a domain controller: DNS server and Global Catalog selected.*

![AD DS configuration, prerequisites check](screenshots/05-adds-config-prerequisites-check.png)
*Prerequisites check passed before installation.*

![PowerShell: creating Organizational Units](screenshots/06-powershell-create-organizational-units.png)
*Inspecting the domain with `Get-ADDomain` and creating the HR and Employees OUs with `New-ADOrganizationalUnit`. A typo in the third command (Finance) produced an error, kept here as a troubleshooting example.*

![ADUC new user wizard](screenshots/07-aduc-new-user-wizard.png)
![ADUC new user account options](screenshots/08-aduc-new-user-account-options.png)
*Creating a domain user in Active Directory Users and Computers (homelab.test/Users).*

### Client (CLIENT-01)

![CLIENT-01 VM system settings](screenshots/09-client-01-vm-system-settings.png)
*CLIENT-01 configured for Windows 11 (UEFI, Secure Boot, TPM 2.0).*

![CLIENT-01 network troubleshooting](screenshots/10-client-01-network-troubleshooting.png)
*Windows 11 setup showing "Unidentified network, No Internet" and a driver search on the installation media. See the [troubleshooting log](documentation/troubleshooting.md).*

![CLIENT-01 domain join prompt](screenshots/11-client-01-domain-join-prompt.png)
*Domain join prompt asking for an account authorized to join homelab.test.*

## Skills Demonstrated

- Virtualization with VirtualBox
- Windows Server installation and configuration
- Active Directory Domain Services (AD DS)
- User and account administration
- DNS and basic networking
- PowerShell scripting (in progress)
- Troubleshooting and documenting problems

## Repository Structure

- [documentation/lab-setup.md](documentation/lab-setup.md) - environment, domain and network settings
- [documentation/group-policy.md](documentation/group-policy.md) - Workstation Security Policy settings
- [documentation/troubleshooting.md](documentation/troubleshooting.md) - problems hit during the build and how they were handled
- [scripts/create-lab-users.ps1](scripts/create-lab-users.ps1) - creates baseline test users per OU (prompts for the password)
- screenshots/ - lab screenshots

## Notes

This is a work in progress. Documentation, screenshots and scripts are being added as each stage is completed.

## Author

Mohamed Ibrahim
