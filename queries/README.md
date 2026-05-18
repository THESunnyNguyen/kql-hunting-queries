# Query Folders

Queries are organized by their primary table.

## Tables

- `SigninLogs`: Microsoft Entra ID sign-in telemetry
- `AuditLogs`: Entra ID audit and administrative activity
- `EmailEvents`: Microsoft 365 Defender email delivery events
- `DeviceProcessEvents`: Microsoft 365 Defender process execution telemetry
- `IdentityLogonEvents`: Microsoft 365 Defender identity logon telemetry

If a hunt joins across tables, place it with the table that drives the detection and mention joined tables in the query comments.

