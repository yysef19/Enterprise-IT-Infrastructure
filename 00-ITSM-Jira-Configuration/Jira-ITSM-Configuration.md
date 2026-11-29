# 00 — ITSM Jira Configuration (Technical Reference)

## Table of Contents

1. [Workspace & Service Desk Architecture](#1-workspace--service-desk-architecture)
2. [Support Team & RBAC](#2-support-team--rbac)
3. [Request Types & Workflows](#3-request-types--workflows)
4. [Service Level Agreements (SLAs)](#4-service-level-agreements-slas)
5. [Self-Service Customer Portal](#5-self-service-customer-portal)

---

## 1. Workspace & Service Desk Architecture

| Property | Value |
|---|---|
| Platform | Atlassian Jira Service Management (Cloud) |
| Space Name | `Karem IT Helpdesk` |
| Project Key | `KITH` |
| Template | ITIL-aligned Incident & Service Request |

### Active Queues

| Queue | Purpose |
|---|---|
| `All open` | All unresolved work items across the service desk |
| `Assigned to me` | Work items assigned to the signed-in engineer |
| `Service requests` | Requests for access, hardware, software, and onboarding |
| `Incidents` | Unplanned interruptions or degradations of service |

![JSM Project Overview](./screenshots/01-Jira-JSM-Project-Overview.png)

---

## 2. Support Team & RBAC

The service desk is staffed by three engineers, each with a defined area of ownership.

| Engineer | Jira Username | Role / Group | Title | Focus Areas |
|---|---|---|---|---|
| Youssef Karem | — | `Administrators` | Infrastructure Lead | Active Directory, Security Groups, Action1 RMM |
| Sara Jack | `sjack04` | `Service Desk Team` | Cloud & Identity Admin | Microsoft 365, Entra ID, MFA, Exchange Online |
| Mohamed Eslam | `meslam03` | `Service Desk Team` | Network & Endpoint Engineer | DNS, DHCP, GPOs, Windows Troubleshooting |

**Access model:** `Administrators` retain full project and configuration control, while `Service Desk Team` members work and resolve tickets without administrative rights over the project configuration (least privilege).

![Service Desk Team](./screenshots/02-Jira-Service-Desk-Team.png)

---

## 3. Request Types & Workflows

Seven request types are configured, all mapped to the **`KITH: Service Request Fulfilment`** workflow.

| Request Type | Portal Group |
|---|---|
| `Get IT help` | Common Requests |
| `Onboard new employees` | Common Requests |
| `Request a new account` | Logins and Accounts |
| `Request admin access` | Logins and Accounts |
| `Request new hardware` | Computers |
| `Request new software` | Computers |
| `Emailed request` | Hidden from portal (email channel) |

> `Emailed request` is excluded from the portal and exists solely to capture requests submitted by email.

![Request Types](./screenshots/03-Jira-Request-Types.png)

---

## 4. Service Level Agreements (SLAs)

Two SLA policies are active. Each is configured with **1 goal** (**2 of 90** total goals used in the space).

| SLA | Starts | Pauses | Stops |
|---|---|---|---|
| `Time to first response` | `Work item created` | `Status: Waiting for customer` | `Entered Status: In Progress` or `Comment: For Customers` |
| `Time to resolution` | `Work item created` | `Status: Waiting for customer` | `Entered Status: Resolved` or `Done` |

Pausing on `Waiting for customer` ensures that time spent awaiting end-user input does not count against the support team.

![SLA Configuration](./screenshots/04-Jira-SLA-Configuration.png)

---

## 5. Self-Service Customer Portal

The live **`Karem IT Helpdesk`** employee portal provides:

- **Raise a request:** Submit a ticket using one of the configured request types, organized by portal group.
- **Knowledge search:** Search for answers before raising a request.
- **Requests:** Track the status of submitted requests.

![Customer Portal](./screenshots/05-Jira-Customer-Portal.png)
