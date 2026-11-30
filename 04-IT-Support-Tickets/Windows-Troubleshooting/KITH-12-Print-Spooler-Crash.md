# KITH-12: Network Print Queue Stuck - Spooler Service

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-12 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Windows Troubleshooting |
| **Assigned Engineer** | Mohamed Eslam (`meslam03`) |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

Documents sent to a network printer remained stuck in the print queue and would not print or delete.

**Impact:** User unable to print.

## Root Cause Analysis

- A corrupted or stuck job in the spool folder blocked the **Print Spooler** service queue.

## Resolution & Remediation Steps

1. Stopped the spooler service:
   ```cmd
   net stop spooler
   ```
2. Deleted all files in `C:\Windows\System32\spool\PRINTERS`.
3. Restarted the service:
   ```cmd
   net start spooler
   ```
4. Sent a test page and confirmed the queue processed normally.

## Customer Communication

> Hi,
> 
> The stuck print job has been cleared and the print service restarted. Please resend your document. If printing fails again, let us know.
> 
> Regards,
> Mohamed Eslam - Karem IT Helpdesk

## Verification Evidence

- `Spooler` service shows **Running**.
- Queue is empty and test print completed successfully.

![KITH-12 Network Print Queue Stuck - Spooler Service](../screenshots/KITH-12-Print-Spooler-Crash.png)

---
[Back to Ticket Overview](../README.md)
