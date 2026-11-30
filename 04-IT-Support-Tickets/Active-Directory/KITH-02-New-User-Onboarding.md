# KITH-2: New User Onboarding - Sales Specialist

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-2 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Active Directory |
| **Assigned Engineer** | Youssef Karem |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

HR submitted an onboarding request for a new **Sales Specialist**. The employee required a domain account, access to Sales resources, and remote connectivity via VPN before their start date.

**Impact:** New hire unable to work without account provisioning.

## Root Cause Analysis

- Standard onboarding request - no fault condition.
- Access requirements were defined by role: Sales department resources and remote VPN access.

## Resolution & Remediation Steps

1. Created the user account in **Active Directory Users and Computers** inside the **Sales OU**, following the naming standard.
2. Set an initial password with **User must change password at next logon**.
3. Added the user to the following security groups:
   - `SG-Sales-Users` (departmental file shares and applications)
   - `SG-VPN-Access` (remote access via VPN)
4. Verified membership:
   ```powershell
   Get-ADUser -Identity <username> -Properties MemberOf | Select-Object -ExpandProperty MemberOf
   ```
5. Documented the account details and shared credentials with the hiring manager through the approved secure method.

## Customer Communication

> Hi HR Team,
> 
> The account for the new Sales Specialist has been created and is ready for their start date. They have access to Sales resources and VPN. Credentials were shared securely with the hiring manager, and the user will be asked to change their password at first sign-in.
> 
> Regards,
> Youssef Karem - Karem IT Helpdesk

## Verification Evidence

- Account present in the **Sales OU**.
- Group membership confirmed for `SG-Sales-Users` and `SG-VPN-Access`.
- Test sign-in succeeded and password-change prompt appeared.

![KITH-2 New User Onboarding - Sales Specialist](../screenshots/KITH-02-New-User-Onboarding.png)

---
[Back to Ticket Overview](../README.md)
