# KITH-5: MFA Reset After Device Replacement

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-5 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Entra ID |
| **Assigned Engineer** | Sara Jack (`sjack04`) |
| **Priority** | High |
| **Status** | Resolved |

## Reported Issue

An employee replaced their mobile phone and lost access to **Microsoft Authenticator**, preventing completion of multifactor authentication and access to Microsoft 365 resources.

**Impact:** Single user fully blocked from cloud resources.

## Root Cause Analysis

- The authenticator registration was bound to the old device, which was no longer available.
- User had no alternate authentication method registered.

## Resolution & Remediation Steps

1. Verified the user's identity per the helpdesk identity-verification procedure.
2. In the **Microsoft Entra Admin Center**, opened **Users > [user] > Authentication methods**.
3. Selected **Require re-register multifactor authentication** to clear existing MFA registration.
4. Selected **Revoke sessions** to invalidate existing refresh tokens and sign-ins on the old device.
5. Guided the user through MFA re-registration with Microsoft Authenticator on the new phone at the next sign-in.

## Customer Communication

> Hi,
> 
> We have reset your multifactor authentication. At your next sign-in you will be asked to register Microsoft Authenticator on your new phone. If you need help, reply here and we can assist. Please add a backup method (e.g. phone number) once registered.
> 
> Regards,
> Sara Jack - Karem IT Helpdesk

## Verification Evidence

- User re-registered MFA successfully on the new device.
- Sign-in logs show successful MFA-satisfied authentication.

![KITH-5 MFA Reset After Device Replacement](../screenshots/KITH-05-MFA-Reset.png)

---
[Back to Ticket Overview](../README.md)
