# Group Policy Configuration

## Policy Overview

* **GPO Name:** `Workstation Security Policy`
* **Configured On:** `AD-DC-01` (`homelab.test`)
* **Verification Status:** Settings configured; link scope and client-side application (`gpupdate /force` and `gpresult /r`) pending `CLIENT-01` domain join.

## Configured Security Settings

| Setting | Configured Value |
|---|---|
| Enforce password history | 5 passwords |
| Maximum password age | 90 days |
| Minimum password age | 1 day |
| Minimum password length | 12 characters |
| Password complexity | Enabled |
| Account lockout threshold | 5 attempts |
| Account lockout duration | 15 minutes |
| Reset account lockout counter | 15 minutes |
| Built-in Administrator account rename | `IT-Admin` |

## Pending Verification Steps

* Confirm `Workstation Security Policy` link status in Group Policy Management.
* Join `CLIENT-01` to `homelab.test` and run `gpupdate /force`.
* Run `gpresult /r` on `CLIENT-01` to verify effective policy application.
