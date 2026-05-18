# KQL Hunting Queries

A public collection of Microsoft Sentinel and Microsoft 365 Defender KQL hunting queries.

This repo is scaffolded for 15 to 30 original hunts organized by primary data table:

- `SigninLogs`
- `AuditLogs`
- `EmailEvents`
- `DeviceProcessEvents`
- `IdentityLogonEvents`

Each query file includes:

- A comment explaining the threat it catches
- A MITRE ATT&CK technique mapping
- Tuning notes for false positives

The starter files are original draft outlines. They are intentionally easy to replace as you mine public sources for inspiration and write your own queries.

## Repository Layout

```text
.
|-- docs/
|   |-- query-authoring-guide.md
|   `-- source-notes.md
|-- queries/
|   |-- AuditLogs/
|   |-- DeviceProcessEvents/
|   |-- EmailEvents/
|   |-- IdentityLogonEvents/
|   `-- SigninLogs/
|-- scripts/
|   `-- validate-queries.ps1
|-- templates/
|   `-- query-template.kql
`-- .github/
    |-- ISSUE_TEMPLATE/
    |-- workflows/
    `-- PULL_REQUEST_TEMPLATE.md
```

## Query Index

| Table | Starter hunt |
| --- | --- |
| `SigninLogs` | [Impossible travel sign-in heuristic](queries/SigninLogs/impossible-travel-signin-heuristic.kql) |
| `SigninLogs` | [MFA fatigue followed by success](queries/SigninLogs/mfa-fatigue-followed-by-success.kql) |
| `SigninLogs` | [Legacy authentication successful sign-in](queries/SigninLogs/legacy-authentication-success.kql) |
| `AuditLogs` | [High privilege OAuth consent grant](queries/AuditLogs/high-privilege-oauth-consent-grant.kql) |
| `AuditLogs` | [Privileged role assignment outside change window](queries/AuditLogs/privileged-role-assignment-outside-change-window.kql) |
| `AuditLogs` | [Mailbox forwarding rule created](queries/AuditLogs/mailbox-forwarding-rule-created.kql) |
| `EmailEvents` | [High confidence phish delivered](queries/EmailEvents/high-confidence-phish-delivered.kql) |
| `EmailEvents` | [New external sender burst](queries/EmailEvents/new-external-sender-burst.kql) |
| `EmailEvents` | [Malware delivery cluster](queries/EmailEvents/malware-delivery-cluster.kql) |
| `DeviceProcessEvents` | [PowerShell encoded command execution](queries/DeviceProcessEvents/powershell-encoded-command-execution.kql) |
| `DeviceProcessEvents` | [LOLBin download or execution behavior](queries/DeviceProcessEvents/lolbin-download-or-execution-behavior.kql) |
| `DeviceProcessEvents` | [Rundll32 scriptlet or JavaScript execution](queries/DeviceProcessEvents/rundll32-scriptlet-or-javascript-execution.kql) |
| `IdentityLogonEvents` | [Password spray from single source](queries/IdentityLogonEvents/password-spray-from-single-source.kql) |
| `IdentityLogonEvents` | [Privileged account unusual host logon](queries/IdentityLogonEvents/privileged-account-unusual-host-logon.kql) |
| `IdentityLogonEvents` | [Brute force followed by success](queries/IdentityLogonEvents/brute-force-followed-by-success.kql) |

## Validate Query Metadata

Run the local validator before committing:

```powershell
.\scripts\validate-queries.ps1
```

The validator checks every file under `queries/` for the required comment fields and a recognizable table reference.

## Authoring Rules

Every query should start with this metadata block:

```kusto
// Threat: Detects ...
// MITRE ATT&CK: T####.### - Technique Name
// Tuning notes: ...
```

See [the authoring guide](docs/query-authoring-guide.md) and [the template](templates/query-template.kql) for details.

## Inspiration Policy

Use public repositories, vendor blogs, incident reports, and research for ideas, but write original KQL in this repo. If a query is materially inspired by a public source, note that source in the query comments or PR description.

## License

MIT

