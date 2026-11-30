# KITH-7: Microsoft 365 License Provisioning

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-7 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Microsoft 365 |
| **Assigned Engineer** | Sara Jack (`sjack04`) |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

A user required a Microsoft 365 license to access email, Teams, and SharePoint. Without a license, the user had no mailbox or collaboration access.

**Impact:** User unable to use Exchange Online, Teams, or SharePoint.

## Root Cause Analysis

- The user account had no Microsoft 365 license assigned after creation/sync.
- Services remain inactive until a license is assigned.

## Resolution & Remediation Steps

1. Signed in to the **Microsoft 365 Admin Center** and opened **Users > Active users**.
2. Selected the user and assigned a **Microsoft 365 Business Standard** license under **Licenses and apps**.
3. Confirmed the Exchange Online, Microsoft Teams, and SharePoint Online service plans were enabled.
4. Allowed provisioning time, then verified the mailbox was created and the user could access each service.

## Customer Communication

> Hi,
> 
> Your Microsoft 365 Business Standard license has been assigned. Email (Outlook), Teams, and SharePoint should be available shortly; initial mailbox setup can take a few minutes. Please sign out and back in if you do not see them.
> 
> Regards,
> Sara Jack - Karem IT Helpdesk

## Verification Evidence

- License shown as assigned in the M365 Admin Center.
- Exchange Online, Teams, and SharePoint service plans active.
- User confirmed access.

![KITH-7 Microsoft 365 License Provisioning](../screenshots/KITH-07-M365-License-Provisioning.png)

---
[Back to Ticket Overview](../README.md)
