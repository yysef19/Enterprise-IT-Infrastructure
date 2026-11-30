# 04 - IT Support Tickets

## Executive Overview

This section documents the operational ticket validation executed in **Jira Service Management** under the **Karem IT Helpdesk** service project (project key: `KITH`). Twelve representative tickets were worked end to end by a three-engineer support team across identity, cloud, endpoint management, networking, and Windows troubleshooting, each following a uniform runbook: metadata, reported issue, root cause analysis, resolution steps, customer communication, and verification evidence.

### Support Team

| Engineer | Jira Handle | Focus Area |
|---|---|---|
| Youssef Karem | Youssef Karem | Active Directory & RMM (Action1) |
| Sara Jack | `sjack04` | Microsoft Entra ID & Microsoft 365 |
| Mohamed Eslam | `meslam03` | Network & Windows Troubleshooting |

### Master Queue

![All Tickets Queue](./screenshots/00-Jira-All-Tickets-Queue.png)

### Ticket Summary

| Ticket ID | Summary | Category | Assigned Engineer | Priority | Status |
|---|---|---|---|---|---|
| KITH-1 | [AD Account Lockout (Finance User)](./Active-Directory/KITH-01-AD-Account-Lockout.md) | Active Directory | Youssef Karem | High | Resolved |
| KITH-2 | [New User Onboarding (Sales Specialist)](./Active-Directory/KITH-02-New-User-Onboarding.md) | Active Directory | Youssef Karem | Medium | Resolved |
| KITH-3 | [Remote Software Deployment (Chrome Enterprise & 7-Zip)](./RMM/KITH-03-Remote-Software-Deployment.md) | RMM (Action1) | Youssef Karem | Medium | Resolved |
| KITH-4 | [Windows Security Patching (Critical Cumulative Updates)](./RMM/KITH-04-Windows-Security-Patching.md) | RMM (Action1) | Youssef Karem | High | Completed |
| KITH-5 | [MFA Reset (Lost Authenticator Access)](./Entra-ID/KITH-05-MFA-Reset.md) | Entra ID | Sara Jack (`sjack04`) | High | Resolved |
| KITH-6 | [Conditional Access Lockout (Error 53003)](./Entra-ID/KITH-06-Conditional-Access-Lockout.md) | Entra ID | Sara Jack (`sjack04`) | High | Resolved |
| KITH-7 | [M365 License Provisioning (Business Standard)](./Microsoft-365/KITH-07-M365-License-Provisioning.md) | Microsoft 365 | Sara Jack (`sjack04`) | Medium | Resolved |
| KITH-8 | [Shared Mailbox Delegation (support@karemit.com)](./Microsoft-365/KITH-08-Shared-Mailbox-Delegation.md) | Microsoft 365 | Sara Jack (`sjack04`) | Medium | Resolved |
| KITH-9 | [DNS Resolution Failure (Internal UNC Shares)](./Network-Troubleshooting/KITH-09-DNS-Resolution-Failure.md) | Network Troubleshooting | Mohamed Eslam (`meslam03`) | High | Resolved |
| KITH-10 | [DHCP IP Conflict (APIPA Address)](./Network-Troubleshooting/KITH-10-DHCP-IP-Conflict.md) | Network Troubleshooting | Mohamed Eslam (`meslam03`) | High | Resolved |
| KITH-11 | [GPO Mapped Drive Issue (Finance Z:)](./Windows-Troubleshooting/KITH-11-GPO-Mapped-Drive-Issue.md) | Windows Troubleshooting | Mohamed Eslam (`meslam03`) | Medium | Resolved |
| KITH-12 | [Print Spooler Crash (Stuck Print Queue)](./Windows-Troubleshooting/KITH-12-Print-Spooler-Crash.md) | Windows Troubleshooting | Mohamed Eslam (`meslam03`) | Medium | Resolved |

### Outcome

All 12 tickets were closed as **Resolved** or **Completed** with documented root cause, remediation, customer communication, and screenshot evidence.
