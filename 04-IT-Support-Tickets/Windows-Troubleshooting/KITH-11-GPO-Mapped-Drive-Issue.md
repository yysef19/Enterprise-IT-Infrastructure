# KITH-11: Finance Mapped Drive (Z:) Missing

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-11 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Windows Troubleshooting |
| **Assigned Engineer** | Mohamed Eslam (`meslam03`) |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

After a restart, the Finance department `Z:` mapped drive no longer appeared on the user's workstation.

**Impact:** User unable to access Finance shared data.

## Root Cause Analysis

- The group policy that maps the drive had not applied to the machine/user session.
- Policy refresh was required; security group membership was checked to rule out a targeting issue.

## Resolution & Remediation Steps

1. Ran `gpresult /r` to review applied GPOs and the user's security group membership; confirmed Finance group membership.
2. Forced a policy refresh:
   ```cmd
   gpupdate /force
   ```
3. Had the user sign out and back in to apply user-side policy.
4. Confirmed the `Z:` drive mapped and was accessible.

## Customer Communication

> Hi,
> 
> Your Finance drive (Z:) has been restored by refreshing your group policy. Please contact us if it disappears again after a restart.
> 
> Regards,
> Mohamed Eslam - Karem IT Helpdesk

## Verification Evidence

- `gpresult /r` listed the Finance mapping GPO as applied.
- `Z:` drive visible in File Explorer and accessible.

![KITH-11 Finance Mapped Drive (Z:) Missing](../screenshots/KITH-11-GPO-Mapped-Drive-Issue.png)

---
[Back to Ticket Overview](../README.md)
