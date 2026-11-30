![Enterprise IT Infrastructure & Helpdesk Operations](./screenshots/banner.jpg)

<div align="center">

![Jira Service Management](https://img.shields.io/badge/Jira_Service_Management-0052CC?style=for-the-badge)
![Windows Server & AD DS](https://img.shields.io/badge/Windows_Server_%26_AD_DS-0078D6?style=for-the-badge)
![Microsoft 365 & Entra ID](https://img.shields.io/badge/Microsoft_365_%26_Entra_ID-D83B01?style=for-the-badge)
![Action1 RMM](https://img.shields.io/badge/Action1_RMM-10B981?style=for-the-badge)
![ITIL v4 Aligned](https://img.shields.io/badge/ITIL_v4_Aligned-6366F1?style=for-the-badge)

</div>

---

## ✨ Executive Overview

This repository simulates and documents a **complete enterprise IT environment**, built and operated the way a production service desk would run it. Governance comes first: a **Jira Service Management** control plane (`Karem IT Helpdesk` / `KITH`) establishes ITIL-aligned ticketing, role-based access, and SLA tracking *before* any infrastructure is built. Every later change is then traceable to a ticket.

On top of that control plane sit a **Windows Server 2022 / Active Directory** domain (`karem.com`), **Action1 RMM** for endpoint inventory, vulnerability scanning, and silent software deployment, and a **hybrid Microsoft 365** tenant (`KaremIT.onmicrosoft.com`) connected through **Entra Connect Sync**, with Exchange Online, Teams, and Intune. The environment is validated by **12 resolved support tickets** worked by a 3-engineer team across six technical domains, each documented as a runbook with root cause, resolution, customer communication, and evidence.

---

## 🏗️ End-to-End Architecture & Operational Flow

```mermaid
flowchart LR
    M00["<b>00 · ITSM Control Plane</b><br/>Karem IT Helpdesk (KITH)<br/>Ticket intake · SLAs<br/>RBAC · Escalation"]
    M01["<b>01 · On-Premises Core</b><br/>Windows Server 2022 · AD DS<br/>OUs · GPOs · DNS<br/>NTFS · RSAT · Delegation"]
    M02["<b>02 · Endpoint Management</b><br/>Action1 RMM<br/>Silent deployment<br/>Vulnerability remediation"]
    M03["<b>03 · Cloud & Hybrid Identity</b><br/>Microsoft 365 · Entra ID<br/>Entra Connect Sync<br/>Exchange Online · Teams · Intune"]
    M04["<b>04 · Operational Validation</b><br/>12 resolved tickets<br/>3 engineers · 6 technical domains"]

    M00 -->|"Governs every change"| M01
    M01 -->|"Managed endpoints (DC + client)"| M02
    M01 -->|"Entra Connect Sync"| M03
    M02 -.->|"Patch and deploy"| M03
    M01 -->|"Incidents"| M04
    M02 -->|"Incidents"| M04
    M03 -->|"Incidents"| M04
    M04 ==>|"Resolution logs, SLA tracking"| M00

    style M00 fill:#0f172a,stroke:#38bdf8,color:#ffffff
    style M01 fill:#1e3a8a,stroke:#38bdf8,color:#ffffff
    style M02 fill:#065f46,stroke:#34d399,color:#ffffff
    style M03 fill:#9a3412,stroke:#fb923c,color:#ffffff
    style M04 fill:#312e81,stroke:#818cf8,color:#ffffff
```

**Operational flow:** a request enters the `KITH` portal (`00`), is routed by request type and priority to the right engineer, and is executed against the on-premises domain (`01`), the RMM layer (`02`), or the cloud tenant (`03`). The outcome is documented as a runbook (`04`) and returns to the control plane as a closed, SLA-tracked ticket.

---

## 📦 Repository Modules Matrix

| Module | Core Technologies | Key Deliverables | Architectural Role |
| :--- | :--- | :--- | :--- |
| **[`00-ITSM-Jira-Configuration`](./00-ITSM-Jira-Configuration/README.md)**<br/>[Technical reference](./00-ITSM-Jira-Configuration/Jira-ITSM-Configuration.md) | Jira Service Management (Cloud), ITIL Incident and Service Request template | `KITH` project, request types, queues, RBAC (`Administrators` / `Service Desk Team`), two SLA policies, customer portal | **Control plane.** Governs and audits every change in modules `01`–`03`. |
| **[`01-Windows-Helpdesk-Lab`](./01-Windows-Helpdesk-Lab/README.md)**<br/>[Technical reference](./01-Windows-Helpdesk-Lab/Helpdesk-Lab.md) | Windows Server 2022, Windows 10 Enterprise, AD DS, DNS, Group Policy, NTFS, RSAT | `karem.com` domain, OU design (IT, HR, Sales), HR security GPO, share permissions and mapped drive, domain join, delegation of control, 11-phase verification log | **On-premises core.** Identity and policy foundation for the whole environment. |
| **[`02-RMM-Endpoint-Management`](./02-RMM-Endpoint-Management/README.md)**<br/>[Technical reference](./02-RMM-Endpoint-Management/RMM-Lab.md) | Action1 RMM, Windows Server 2022, Windows 10 | Agent rollout, hardware and software inventory, CVE vulnerability scan, silent software deployment, managed reboot, 5-phase verification log | **Endpoint plane.** Patch compliance and remote automation across the domain. |
| **[`03-Microsoft-365-Administration`](./03-Microsoft-365-Administration/README.md)**<br/>[Technical reference](./03-Microsoft-365-Administration/M365-Hybrid-Walkthrough.md) | Microsoft 365 Business Premium, Entra ID, Entra Connect Sync, Exchange Online, Teams, Intune | Custom UPN suffix, hybrid identity sync, license assignment, Conditional Access (MFA), shared mailbox delegation, Teams policy, Intune compliance | **Cloud and hybrid identity plane.** Extends the on-premises directory into Microsoft 365. |
| **[`04-IT-Support-Tickets`](./04-IT-Support-Tickets/README.md)** | Jira Service Management, Active Directory, Entra ID, Microsoft 365, Action1, DNS/DHCP, GPO | 12 ticket runbooks (`KITH-1`–`KITH-12`), master queue and dashboard screenshots | **Operational validation.** Proves the environment works under live support load. |

---

## 👥 Support Team & Operational Governance
> **Lab Scope & Simulation Note:** This is a **solo end-to-end home lab** built, configured, and documented entirely by **Youssef Karem**. To accurately simulate real-world ITIL ticket triage, departmental routing, and multi-agent queues inside Jira Service Management (`KITH`), two simulated technician accounts (`sjack04` and `meslam03`) were created alongside the primary administrator account (`Youssef Karem`) to model realistic workload distribution across technical domains.
Access follows least privilege: `Administrators` hold full project and configuration control, while `Service Desk Team` members work and resolve tickets without administrative rights over the project configuration.

| Engineer | Jira Role | Function | Primary Scope | Tickets |
| :--- | :--- | :--- | :--- | :---: |
| **Youssef Karem** | `Administrators` | Infrastructure & RMM Lead | Active Directory, security groups, Action1 RMM | 4 |
| **Sara Jack** (`sjack04`) | `Service Desk Team` | Cloud & Identity Admin | Microsoft 365, Entra ID, MFA, Exchange Online | 4 |
| **Mohamed Eslam** (`meslam03`) | `Service Desk Team` | Network & Endpoint Engineer | DNS, DHCP, GPOs, Windows troubleshooting | 4 |

**SLA policies (tracked in Jira):** `Time to first response` and `Time to resolution`, each pausing on `Waiting for customer` so end-user delays do not count against the team.

### 🎫 Ticket Breakdown: `KITH-1` to `KITH-12`

All 12 tickets are documented in [`04-IT-Support-Tickets/`](./04-IT-Support-Tickets/README.md), grouped into six runbook directories.

| Runbook Directory | Ticket | Summary | Engineer |
| :--- | :---: | :--- | :--- |
| [`Active-Directory`](./04-IT-Support-Tickets/Active-Directory/) | [`KITH-1`](./04-IT-Support-Tickets/Active-Directory/KITH-01-AD-Account-Lockout.md) | AD account lockout (Finance user) | Youssef Karem |
| | [`KITH-2`](./04-IT-Support-Tickets/Active-Directory/KITH-02-New-User-Onboarding.md) | New user onboarding (Sales specialist) | Youssef Karem |
| [`RMM`](./04-IT-Support-Tickets/RMM/) | [`KITH-3`](./04-IT-Support-Tickets/RMM/KITH-03-Remote-Software-Deployment.md) | Remote software deployment (Chrome Enterprise, 7-Zip) | Youssef Karem |
| | [`KITH-4`](./04-IT-Support-Tickets/RMM/KITH-04-Windows-Security-Patching.md) | Windows security patching (critical cumulative updates) | Youssef Karem |
| [`Entra-ID`](./04-IT-Support-Tickets/Entra-ID/) | [`KITH-5`](./04-IT-Support-Tickets/Entra-ID/KITH-05-MFA-Reset.md) | MFA reset (lost authenticator access) | Sara Jack |
| | [`KITH-6`](./04-IT-Support-Tickets/Entra-ID/KITH-06-Conditional-Access-Lockout.md) | Conditional Access block (error 53003) | Sara Jack |
| [`Microsoft-365`](./04-IT-Support-Tickets/Microsoft-365/) | [`KITH-7`](./04-IT-Support-Tickets/Microsoft-365/KITH-07-M365-License-Provisioning.md) | M365 license provisioning (Business Standard) | Sara Jack |
| | [`KITH-8`](./04-IT-Support-Tickets/Microsoft-365/KITH-08-Shared-Mailbox-Delegation.md) | Shared mailbox delegation (`support@karemit.com`) | Sara Jack |
| [`Network-Troubleshooting`](./04-IT-Support-Tickets/Network-Troubleshooting/) | [`KITH-9`](./04-IT-Support-Tickets/Network-Troubleshooting/KITH-09-DNS-Resolution-Failure.md) | DNS resolution failure (internal UNC shares) | Mohamed Eslam |
| | [`KITH-10`](./04-IT-Support-Tickets/Network-Troubleshooting/KITH-10-DHCP-IP-Conflict.md) | DHCP IP conflict (APIPA address) | Mohamed Eslam |
| [`Windows-Troubleshooting`](./04-IT-Support-Tickets/Windows-Troubleshooting/) | [`KITH-11`](./04-IT-Support-Tickets/Windows-Troubleshooting/KITH-11-GPO-Mapped-Drive-Issue.md) | GPO mapped drive issue (Finance `Z:`) | Mohamed Eslam |
| | [`KITH-12`](./04-IT-Support-Tickets/Windows-Troubleshooting/KITH-12-Print-Spooler-Crash.md) | Print spooler crash (stuck print queue) | Mohamed Eslam |

Every runbook follows one structure: metadata, reported issue, root cause analysis, resolution steps, customer communication, and verification evidence.

---

## 🛠️ Core Engineering Competencies Demonstrated

**🔐 Identity & Access Management**
- Active Directory design: OU hierarchy, users, security groups, and Recycle Bin object recovery
- Least-privilege delegation of control (Sales password-reset delegation)
- Account lockout response, user onboarding, MFA reset, and Conditional Access troubleshooting (error `53003`)
- Role-based access in Jira (`Administrators` vs. `Service Desk Team`)

**☁️ Hybrid Cloud & M365 Administration**
- Entra Connect Sync with a custom UPN suffix and AD group replication
- Microsoft 365 license assignment, Conditional Access (MFA baseline), and tenant governance
- Exchange Online shared mailboxes with Full Access and Send As delegation
- Teams policy governance and Intune MDM enrollment with compliance enforcement

**🖥️ Endpoint RMM & Patch Compliance**
- Action1 agent deployment, hardware and software inventory auditing
- CVE vulnerability detection and critical patch remediation
- Silent remote software deployment and user-notified managed reboots

**🌐 Network Services & Group Policy**
- DNS as the Active Directory dependency: SRV records, resolution failures, and `ipconfig` diagnostics
- DHCP lease and APIPA conflict troubleshooting
- Group Policy hardening (screen lock, USB block), NTFS share permissions, and mapped drives
- Domain join and RSAT remote administration

**🎫 ITIL Service Desk Operations**
- Incident vs. service request separation, request types, queues, and customer portal
- SLA design: first response and resolution, with pause conditions
- Runbook-driven resolution, customer communication, and evidence-backed closure
- Change accountability: every build action traceable to a ticket

---
## Lab Constraints & Lessons Learned
* **Host Resource Optimization:** `DC-01` was provisioned with 2 GB RAM on a VMware NAT network to balance concurrent virtual machines on the host workstation (acknowledging that production Domain Controllers require static IP addressing and dedicated memory).
* **Dynamic IP & DNS Troubleshooting:** During lab testing, a DHCP lease shift on the Domain Controller (`.139` to `.137`) temporarily disrupted client domain resolution, reinforcing how strictly Active Directory authentication depends on accurate DNS server bindings.
* **Hybrid Identity Enforcement:** Verified firsthand that Entra ID `Security Defaults` must be disabled before enforcing granular `Conditional Access` policies.

## 👤 Author

<div align="center">

**Youssef Karem**

[![GitHub](https://img.shields.io/badge/GitHub-K--AREM-181717?style=for-the-badge&logo=github&logoColor=white)](https://github.com/yysef19)
[![LinkedIn](https://img.shields.io/badge/LinkedIn-Youssef_Karem-0A66C2?style=for-the-badge&logo=linkedin&logoColor=white)](https://www.linkedin.com/in/youssef-karem-27702b329/)

<sub>Released under the terms of the repository [LICENSE](./LICENSE).</sub>

</div>

![Footer](https://capsule-render.vercel.app/api?type=waving&color=0:0f172a,50:1e3a8a,100:0284c7&height=100&section=footer)
