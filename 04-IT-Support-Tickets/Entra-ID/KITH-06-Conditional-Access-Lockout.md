# KITH-6: Conditional Access Block (Error 53003)

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-6 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Entra ID |
| **Assigned Engineer** | Sara Jack (`sjack04`) |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

A remote user was unable to access Microsoft 365 and received a Conditional Access block message (error code `53003`) when signing in from an external network.

**Impact:** Remote user blocked from cloud applications.

## Root Cause Analysis

- Entra **Sign-in logs** showed the sign-in was blocked by a Conditional Access policy with failure code `53003`.
- The request originated from an **untrusted external IP** outside the defined trusted locations.
- The policy was working as designed; no policy misconfiguration was identified.

## Resolution & Remediation Steps

1. Reviewed **Entra ID > Monitoring > Sign-in logs** for the user and opened the failed event.
2. Checked the **Conditional Access** tab to identify the policy that blocked access and the source IP/location.
3. Confirmed the behavior was expected for untrusted networks.
4. Instructed the user to connect through the **corporate VPN** so sign-ins originate from a trusted location.
5. Asked the user to retry; confirmed a successful sign-in in the logs.

## Customer Communication

> Hi,
> 
> Your sign-in was blocked by our security policy because you were connecting from an untrusted network. Please connect to the corporate VPN and sign in again. This is a security control and no changes are needed to your account. Let us know if the problem persists.
> 
> Regards,
> Sara Jack - Karem IT Helpdesk

## Verification Evidence

- Subsequent sign-in over VPN shows **Success** in the Entra sign-in logs.
- User confirmed access to Microsoft 365.

![KITH-6 Conditional Access Block (Error 53003)](../screenshots/KITH-06-Conditional-Access-Lockout.png)

---
[Back to Ticket Overview](../README.md)
