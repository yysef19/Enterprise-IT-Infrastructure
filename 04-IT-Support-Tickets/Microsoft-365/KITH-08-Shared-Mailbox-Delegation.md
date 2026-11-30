# KITH-8: Shared Mailbox Creation & Delegation

## Ticket Metadata

| Field | Details |
|---|---|
| **Ticket ID** | KITH-8 |
| **Project** | Karem IT Helpdesk (`KITH`) |
| **Category** | Microsoft 365 |
| **Assigned Engineer** | Sara Jack (`sjack04`) |
| **Priority** | Medium |
| **Status** | Resolved |

## Reported Issue

The support team required a shared mailbox, `support@karemit.com`, that multiple agents could read and send from.

**Impact:** Support team unable to collaborate on a common mailbox.

## Root Cause Analysis

- No shared mailbox existed for the support function; request for new capability.

## Resolution & Remediation Steps

1. Opened **Exchange Admin Center > Recipients > Mailboxes** and created a new **Shared mailbox** named `support@karemit.com`.
2. Added three support agents as members under **Delegation**.
3. Granted **Full Access** (read/manage mailbox) and **Send As** (send as `support@karemit.com`) permissions.
4. Advised the agents that the mailbox auto-maps in Outlook; mapping can take up to 60 minutes.

## Customer Communication

> Hi Team,
> 
> The shared mailbox support@karemit.com is ready. You have Full Access and Send As permissions. It should appear automatically in Outlook within about an hour. Let us know if it does not appear or if sending fails.
> 
> Regards,
> Sara Jack - Karem IT Helpdesk

## Verification Evidence

- Mailbox visible in Exchange Admin Center with 3 delegates.
- Full Access and Send As permissions listed for each agent.
- Agent test send as `support@karemit.com` succeeded.

![KITH-8 Shared Mailbox Creation & Delegation](../screenshots/KITH-08-Shared-Mailbox-Delegation.png)

---
[Back to Ticket Overview](../README.md)
