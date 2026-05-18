# Query Authoring Guide

## Required Header

Every query file under `queries/` must begin with operator context:

```kusto
// Threat: Detects the behavior this query is meant to surface.
// MITRE ATT&CK: T####.### - Technique Name
// Tuning notes: Expected false positives and how to tune thresholds or allowlists.
```

The header is intentionally short. A responder should understand why the hunt exists before reading the KQL.

## File Placement

Place each query under the folder for its primary data table:

```text
queries/SigninLogs/
queries/AuditLogs/
queries/EmailEvents/
queries/DeviceProcessEvents/
queries/IdentityLogonEvents/
```

If a query joins multiple tables, place it under the table that provides the main suspicious event stream.

## Naming

Use descriptive kebab-case names:

```text
password-spray-from-single-source.kql
high-privilege-oauth-consent-grant.kql
powershell-encoded-command-execution.kql
```

## Query Structure

Prefer this shape:

```kusto
let lookback = 1d;
let threshold = 5;
TableName
| where Timestamp >= ago(lookback)
| where ...
| summarize ...
| project ...
```

## Tuning Guidance

Good tuning notes should name likely benign sources, not just say "tune as needed."

Examples:

- Exclude known VPN egress IPs or trusted identity providers
- Raise thresholds for high-volume service accounts
- Allowlist known administrative automation hosts
- Adjust lookback windows for smaller tenants

## MITRE ATT&CK Mapping

Use the most specific technique that fits the behavior. If a hunt is broad, map it to the parent technique and explain the limitation in the tuning notes.

Examples:

- `T1059.001 - PowerShell`
- `T1110.003 - Password Spraying`
- `T1218.011 - Rundll32`
- `T1566 - Phishing`

