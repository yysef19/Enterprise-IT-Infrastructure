# KITH-1: Finance User Account Lockout

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-1 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Active Directory |
| **Assigned Engineer** | Youssef Karem |
| **Priority** | High |
| **Status** | Resolved |

## Reported Issue

A Finance department user was unable to sign in to their domain-joined workstation after repeated failed password attempts. Windows reported that the account was locked out, blocking access to the ERP and shared finance resources.

**Impact:** Single user, work blocked (month-end tasks at risk).

## Root Cause Analysis

- The account exceeded the domain **Account lockout threshold** after multiple incorrect password attempts.
- Stale credentials cached in **Windows Credential Manager** (mapped drives / saved logins) continued to retry the old password and re-triggered lockouts.
- No evidence of malicious activity was found; the cause was user error combined with cached credentials.

## Resolution & Remediation Steps

1. Opened **Active Directory Users and Computers (ADUC)**, located the user object, and confirmed the lockout state on the **Account** tab.
2. Unlocked the account via ADUC (**Unlock account**) and confirmed with PowerShell:
   ```powershell
   Get-ADUser -Identity <username> -Properties LockedOut | Select-Object Name, LockedOut
   Unlock-ADAccount -Identity <username>
   ```
3. Cleared stale entries from **Credential Manager** (Control Panel > Credential Manager > Windows Credentials) on the user's workstation.
4. Enabled **User must change password at next logon** and issued a temporary password through a secure channel.
5. Asked the user to sign in and set a new password; confirmed no further lockout events were generated.

## Customer Communication

> Hi,
> 
> Your account lock has been cleared. We also removed old saved credentials from your computer, which were likely causing repeated lockouts. Please sign in with the temporary password provided; you will be prompted to create a new one. If you see another lockout, reply to this ticket and we will investigate immediately.
> 
> Regards,
> Youssef Karem - Karem IT Helpdesk

## Verification Evidence

- `LockedOut` returned `False` for the account after unlock.
- User signed in successfully and completed the forced password change.
- Ticket confirmed resolved with the user.

![KITH-1 Finance User Account Lockout](../screenshots/KITH-01-AD-Account-Lockout.png)

---
[Back to Ticket Overview](../README.md)
