<div align="center">

  # 🎫 ITSM Control Plane — Jira Service Management

  **ITIL-Aligned Ticket Governance, Change Accountability & SLA Tracking**

  [![Jira Service Management](https://img.shields.io/badge/Jira%20Service%20Management-Cloud-0052CC?style=flat-square&logo=jirasoftware&logoColor=white)](Jira-ITSM-Configuration.md)
  [![ITIL](https://img.shields.io/badge/ITIL-Incident%20%7C%20Service%20Request-2B579A?style=flat-square)](Jira-ITSM-Configuration.md)
  [![SLA](https://img.shields.io/badge/SLA-First%20Response%20%7C%20Resolution-0078D6?style=flat-square)](Jira-ITSM-Configuration.md)
    <img src="screenshots/01-Jira-JSM-Project-Overview.png" alt="Karem IT Helpdesk - Jira Service Management Project Overview" width="85%" />

</div>

---

## ✨ Overview

This module documents the **Jira Service Management (JSM)** control plane, **Karem IT Helpdesk** (project key: `KITH`), which was established **before** building the core infrastructure in modules `01` through `03`. Setting up the ITSM layer first ensures every build action is governed from day one:

* **ITIL-aligned ticket governance:** Incidents and Service Requests are separated, categorized, and routed through defined workflows instead of handled ad hoc.
* **Change accountability:** Every infrastructure change, access grant, and configuration task has a traceable ticket, an owner, and an audit trail.
* **SLA tracking:** Time to first response and time to resolution are measured from the very first ticket, creating a service-performance baseline.

> 📄 **Full Documentation & Screenshots:** View the complete technical reference in **[`Jira-ITSM-Configuration.md`](Jira-ITSM-Configuration.md)**.

---

## 🏗️ Service Desk Architecture

```text
                  [ Atlassian Cloud — Jira Service Management ]
                        Karem IT Helpdesk  (Key: KITH)
                                      │
          ┌───────────────────────────┼───────────────────────────┐
          ▼                           ▼                           ▼
┌───────────────────┐       ┌───────────────────┐       ┌───────────────────┐
│   Youssef Karem   │       │    Sara Jack      │       │   Mohamed Eslam   │
│  Administrators   │       │ Service Desk Team │       │ Service Desk Team │
│ Infrastructure    │       │ Cloud & Identity  │       │ Network & Endpoint│
└───────────────────┘       └───────────────────┘       └───────────────────┘

Employee Portal ─► 7 Request Types ─► KITH: Service Request Fulfilment ─► SLAs
```

| Component | Details |
| --- | --- |
| **Platform** | Atlassian Jira Service Management (Cloud) |
| **Space / Key** | `Karem IT Helpdesk` / `KITH` |
| **Template** | ITIL-aligned Incident & Service Request |
| **Queues** | `All open`, `Assigned to me`, `Service requests`, `Incidents` |
| **SLAs** | `Time to first response`, `Time to resolution` |
| **Support Team** | 3 engineers — 1 `Administrators`, 2 `Service Desk Team` |

---

## 📂 Folder Contents

```text
00-ITSM-Jira-Configuration/
├── README.md
├── Jira-ITSM-Configuration.md
└── screenshots/
    ├── 01-Jira-JSM-Project-Overview.png
    ├── 02-Jira-Service-Desk-Team.png
    ├── 03-Jira-Request-Types.png
    ├── 04-Jira-SLA-Configuration.png
    └── 05-Jira-Customer-Portal.png
```

* **[`Jira-ITSM-Configuration.md`](Jira-ITSM-Configuration.md)** — Detailed technical reference covering workspace architecture, RBAC, request types, SLAs, and the customer portal.
* **[`screenshots/`](screenshots/)** — 5 sequential verification screenshots (`01` through `05`).

---

### ✅ Operational Validation
This setup is validated with **12 real-world IT support tickets distributed across 3 engineers (4 tickets each)**.

### 🎫 Next Step: Live Testing & Support Tickets
The resulting incident and service request resolution logs are documented separately in [`04-IT-Support-Tickets`](../04-IT-Support-Tickets).
