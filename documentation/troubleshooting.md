# Troubleshooting Log

Problems hit while building the homelab, what caused them, and how they were handled.

## 1. AD-DC-01 shows "No bootable medium found"

**Symptom:** The new `AD-DC-01` VM started to a black screen reading `No bootable medium found! Please insert a bootable medium and reboot.`

![No bootable medium found](../screenshots/12-ad-dc-01-no-bootable-medium.png)

**Cause:** The VM had a blank virtual disk and no installation media attached to its optical drive, so there was nothing to boot from.

**Fix:** Attach the Windows Server ISO to the VM's optical drive (VirtualBox: Settings > Storage, or the "Mount and Retry Boot" prompt), then restart the VM so the Windows Server installer starts.

**Lesson:** Check the Storage settings before first boot. The ISO and the virtual disk both need to be attached.

## 2. PowerShell: `New-ADOrganiztionalUnit` is not recognized

**Symptom:** Creating the HR and Employees OUs worked. The Finance command failed with `The term 'New-ADOrganiztionalUnit' is not recognized as the name of a cmdlet`.

![PowerShell OU creation and the typo error](../screenshots/06-powershell-create-organizational-units.png)

**Cause:** A typo in the cmdlet name (`Organiztional` instead of `Organizational`).

**Fix:** Re-run the command with the correct cmdlet name:

    New-ADOrganizationalUnit -Name "Finance" -Path "DC=homelab,DC=test"

**Lesson:** Read the error text. "Not recognized as the name of a cmdlet" almost always means a misspelling, not a missing module. Tab completion avoids it.

## 3. New domain user rejected by password complexity rules

**Symptom:** Creating a test account (`jdoe`) failed because the password was rejected.

**Cause:** The domain enforces password complexity, and the password chosen did not meet the policy.

**Fix:** Use a password that meets the domain policy (length plus a mix of upper case, lower case, numbers and symbols). The attempted `jdoe` account was not created.

**Related:** The `Workstation Security Policy` GPO sets a 12-character minimum with complexity enabled. See [group-policy.md](group-policy.md).

## 4. AD DS prerequisites check shows warnings

**Symptom:** The "Prerequisites Check" page of the AD DS Configuration Wizard passed overall but listed two warnings.

![AD DS prerequisites check](../screenshots/05-adds-config-prerequisites-check.png)

**Warning A: no static IP on a network adapter.** The server has an adapter without a static IP, which can make DNS unreliable. For the lab network, the internal adapter uses a static address (`192.168.50.10/24`) with DNS pointing at the server itself. See [lab-setup.md](lab-setup.md).

**Warning B: a DNS delegation cannot be created.** The parent zone for `homelab.test` does not exist on a Windows DNS server. The wizard states that no action is required unless the domain is integrated with existing DNS infrastructure, which a standalone lab is not. This warning was safe to ignore here.

## 5. CLIENT-01 setup stops at "Let's connect you to a network"

**Symptom:** During Windows 11 setup on `CLIENT-01`, the network screen showed "Unidentified network, No Internet", with an option to install a network driver and a **Select Folder** dialog open on the installation media.

![CLIENT-01 network screen](../screenshots/10-client-01-network-troubleshooting.png)

**Cause:** Windows 11 setup did not detect a working network connection in the VM.

**Status:** `CLIENT-01` later reached the Windows desktop. The exact fix is not recorded here. The network screen also offers an "I don't have internet" option for continuing without a connection. Reachability from `CLIENT-01` to the domain controller still needs to be verified (see Pending below).

## 6. VirtualBox keeps capturing the mouse and keyboard

**Symptom:** A "VirtualBox - Information" dialog appears when clicking inside a VM, and the mouse seems stuck inside it.

**Cause:** VirtualBox captures the mouse and keyboard when the guest additions or pointer integration are not active.

**Fix:** Press the host key (**Right Ctrl** by default) to release the mouse and keyboard back to the host.

## Pending verification

- Confirm `CLIENT-01` can reach `192.168.50.10` and resolve `homelab.test` through DNS.
- Join `CLIENT-01` to `homelab.test` and sign in with a domain account.
- Run `gpupdate /force` and `gpresult /r` on `CLIENT-01` to confirm the Workstation Security Policy applies.
