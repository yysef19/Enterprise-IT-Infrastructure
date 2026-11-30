# KITH-3: Remote Software Deployment - Chrome Enterprise & 7-Zip

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-3 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | RMM (Action1) |
| **Assigned Engineer** | Youssef Karem |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

Standard business applications - **Google Chrome Enterprise** and **7-Zip** - were required on managed endpoints. Manual installation per device was not practical, so a silent remote deployment was requested.

**Impact:** Multiple endpoints missing required software.

## Root Cause Analysis

- Applications were not part of the base workstation image.
- Deployment via RMM was selected to avoid user interaction and ensure consistency.

## Resolution & Remediation Steps

1. Signed in to the **Action1 RMM console** and selected the target endpoints.
2. Created a **Deploy Software** automation using the Chrome Enterprise and 7-Zip packages with silent install switches.
3. Scheduled and executed the deployment without requiring user interaction.
4. Monitored the automation run and reviewed per-endpoint results in the console.
5. Confirmed each endpoint reported exit code `0` (success).

## Customer Communication

> Hi,
> 
> Google Chrome Enterprise and 7-Zip have been silently deployed to the requested devices. No action is required. If either application does not appear on your machine, please let us know through this ticket.
> 
> Regards,
> Youssef Karem - Karem IT Helpdesk

## Verification Evidence

- Action1 automation result showed exit code `0` on all targeted endpoints.
- Applications appear in installed software inventory.

![KITH-3 Remote Software Deployment - Chrome Enterprise & 7-Zip](../screenshots/KITH-03-Remote-Software-Deployment.png)

---
[Back to Ticket Overview](../README.md)
