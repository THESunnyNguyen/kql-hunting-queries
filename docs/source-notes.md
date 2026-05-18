# Source Notes

This repo is designed for original hunting content.

Good inspiration sources include:

- Microsoft Sentinel public detections and hunting queries
- Microsoft 365 Defender advanced hunting examples
- Incident reports and post-incident writeups
- MITRE ATT&CK technique pages
- Vendor research blogs

## Practical Rule

Use sources to understand attacker behavior, data fields, and detection strategy. Write your own KQL, comments, thresholds, and triage context.

If a query is materially inspired by a specific public source, add a short note in the PR description or a comment such as:

```kusto
// Inspiration: Detection strategy informed by public reporting on OAuth consent phishing.
```

Avoid copying complete query logic, comments, or metadata from another repository unless the license clearly allows it and attribution is included.

