# Contributing

Thanks for helping improve these KQL hunts.

## Query Requirements

Each query must:

- Live in `queries/<PrimaryTable>/`
- Use a descriptive kebab-case filename ending in `.kql`
- Include `Threat`, `MITRE ATT&CK`, and `Tuning notes` comments at the top
- Prefer clear `let` statements for thresholds, allowlists, and lookback windows
- Avoid copying queries verbatim from public repositories

## Pull Request Checklist

- [ ] Query is original or substantially rewritten
- [ ] Threat comment explains what behavior the hunt catches
- [ ] MITRE ATT&CK mapping includes a technique ID and technique name
- [ ] Tuning notes identify likely false positives
- [ ] Query has been reviewed against the expected schema for the target table
- [ ] `.\scripts\validate-queries.ps1` passes locally

## Style Notes

- Keep query comments practical and operator-focused
- Put environment-specific values in `let` statements near the top
- Prefer readable detection logic over dense one-liners
- Name output columns so triage context is obvious

