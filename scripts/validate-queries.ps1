[CmdletBinding()]
param(
  [string]$Root
)

$ErrorActionPreference = "Stop"

if ([string]::IsNullOrWhiteSpace($Root)) {
  $Root = (Resolve-Path (Join-Path $PSScriptRoot "..")).Path
}

$queryRoot = Join-Path $Root "queries"
$requiredFields = @("Threat", "MITRE ATT&CK", "Tuning notes")
$knownTables = @(
  "SigninLogs",
  "AuditLogs",
  "EmailEvents",
  "DeviceProcessEvents",
  "IdentityLogonEvents"
)

if (-not (Test-Path -LiteralPath $queryRoot)) {
  throw "Query root not found: $queryRoot"
}

$files = Get-ChildItem -LiteralPath $queryRoot -Recurse -Filter "*.kql" -File
$failures = New-Object System.Collections.Generic.List[string]

foreach ($file in $files) {
  $content = Get-Content -LiteralPath $file.FullName -Raw
  $relativePath = Resolve-Path -LiteralPath $file.FullName -Relative

  foreach ($field in $requiredFields) {
    $escapedField = [regex]::Escape($field)
    if ($content -notmatch "(?m)^//\s*$escapedField\s*:\s*\S") {
      $failures.Add("$relativePath is missing required header field: $field")
    }
  }

  if ($content -notmatch "(?m)^//\s*MITRE ATT&CK\s*:\s*T\d{4}(?:\.\d{3})?\s+-\s+.+") {
    $failures.Add("$relativePath needs MITRE ATT&CK format like: T1059.001 - PowerShell")
  }

  $tablePattern = "(?m)^\s*(" + (($knownTables | ForEach-Object { [regex]::Escape($_) }) -join "|") + ")\b"
  if ($content -notmatch $tablePattern) {
    $failures.Add("$relativePath does not reference one of the expected primary tables")
  }
}

if ($files.Count -eq 0) {
  $failures.Add("No .kql files found under $queryRoot")
}

if ($failures.Count -gt 0) {
  Write-Host "Query validation failed:" -ForegroundColor Red
  foreach ($failure in $failures) {
    Write-Host " - $failure" -ForegroundColor Red
  }
  exit 1
}

Write-Host "Validated $($files.Count) query files." -ForegroundColor Green
