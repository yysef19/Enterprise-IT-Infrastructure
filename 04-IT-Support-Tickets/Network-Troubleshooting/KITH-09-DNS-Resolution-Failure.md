# KITH-9: Internal UNC Shares Unreachable - DNS Failure

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-9 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Network Troubleshooting |
| **Assigned Engineer** | Mohamed Eslam (`meslam03`) |
| **Priority** | High |
| **Status** | Resolved |

## Reported Issue

A user could not access internal UNC file shares (e.g. `\\fileserver\share`). Internet access worked normally, but internal hostnames did not resolve.

**Impact:** User unable to reach internal file shares.

## Root Cause Analysis

- The workstation's NIC had a **public DNS server** configured, overriding the domain DNS.
- Public DNS cannot resolve internal AD hostnames, so UNC paths failed.

## Resolution & Remediation Steps

1. Reproduced the issue with `nslookup <internal-host>` and `ping <internal-host>`.
2. Opened **Network Adapter > IPv4 Properties** and changed the **Preferred DNS server** to the primary **Domain Controller** IP.
3. Flushed the resolver cache:
   ```cmd
   ipconfig /flushdns
   ```
4. Re-tested name resolution and UNC access to the shares.

## Customer Communication

> Hi,
> 
> The issue was caused by a wrong DNS setting on your computer. We corrected it and you can now access the internal shares. Please let us know if anything is still unreachable.
> 
> Regards,
> Mohamed Eslam - Karem IT Helpdesk

## Verification Evidence

- `nslookup` for internal host resolved via the Domain Controller.
- UNC shares opened successfully.

![KITH-9 Internal UNC Shares Unreachable - DNS Failure](../screenshots/KITH-09-DNS-Resolution-Failure.png)

---
[Back to Ticket Overview](../README.md)
