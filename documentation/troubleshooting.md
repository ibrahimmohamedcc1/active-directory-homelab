# Lab Setup & Environment

## Host & Virtualization

* **Host OS:** Windows 11
* **Hypervisor:** Oracle VirtualBox 7.2.20
* **Domain Controller VM:** `AD-DC-01` (Windows Server, built and configured)
* **Client VM:** `CLIENT-01` (Windows 11, created; powered off and domain join unverified)

## Active Directory Domain

* **Domain / Forest:** `homelab.test`
* **Domain Admin Account:** `homelab\administrator`
* **Existing Domain User:** `Lab User` (`labuser`)
* **Test Account Attempt:** `jdoe` rejected due to domain password complexity rules (not created)

## Network Adapters on `AD-DC-01`

### Adapter 1: Ethernet (VirtualBox NAT)

* **DHCP:** Enabled
* **IPv4 Address:** `10.0.2.15`
* **Default Gateway:** `10.0.2.2`
* **DNS Servers:** `127.0.0.1`, `::1`
* **Connection-Specific DNS Suffix:** `mynetworksettings.com`

### Adapter 2: Ethernet 2 (Internal Lab Network)

* **DHCP:** Disabled (Static IPv4)
* **IPv4 Address:** `192.168.50.10`
* **Subnet Mask:** `255.255.255.0` (`/24`)
* **Default Gateway:** None
* **DNS Servers:** `127.0.0.1`, `::1`

### DNS Suffix Settings

* **Primary DNS Suffix:** `homelab.test`
* **DNS Suffix Search List:** `homelab.test`, `mynetworksettings.com`

## Pending Verification Tasks

* Verify `CLIENT-01` network reachability and DNS resolution to `192.168.50.10`.
* Join `CLIENT-01` to `homelab.test` and sign in with a domain account.
* Run `gpupdate /force` and `gpresult /r` to verify `Workstation Security Policy` enforcement.
