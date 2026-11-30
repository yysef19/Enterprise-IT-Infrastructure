# KITH-10: DHCP IP Address Assignment Failure & APIPA (169.254.x.x) Remediation

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-10 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Network Troubleshooting |
| **Assigned Engineer** | Mohamed Eslam (`meslam03`) |
| **Priority** | High |
| **Status** | Resolved |

## Reported Issue

A workstation had no network connectivity and showed an **APIPA** address (`169.254.x.x`) instead of a valid LAN address.

**Impact:** Workstation offline; user unable to work.

## Root Cause Analysis

- `ipconfig` confirmed a `169.254.x.x` address, meaning no DHCP lease was obtained.
- The **DHCP scope was exhausted** because of stale leases, so no free addresses were available.

## Resolution & Remediation Steps

1. Confirmed state with `ipconfig /all`.
2. On the **Windows Server DHCP** console, reviewed **Address Leases** and removed stale/expired leases to free addresses.
3. On the workstation, requested a new lease:
   ```cmd
   ipconfig /release
   ipconfig /renew
   ```
4. Verified a valid address, gateway, and DNS were assigned and connectivity was restored.

## Customer Communication

> Hi,
> 
> Your computer could not obtain an IP address because the network address pool was full of old entries. We cleared them and your device is online again. We will review the lease duration to prevent recurrence.
> 
> Regards,
> Mohamed Eslam - Karem IT Helpdesk

## Verification Evidence

- Workstation now has a valid address in the LAN subnet.
- Gateway ping and internet/internal access succeeded.
- New lease visible in the DHCP console.

![KITH-10 APIPA Address - DHCP Scope Exhaustion](../screenshots/KITH-10-DHCP-IP-Conflict.png)

---
[Back to Ticket Overview](../README.md)
