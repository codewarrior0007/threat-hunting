# Query Template

Copy this header to the top of every new `.kql` file.

```kql
// Name:
// Purpose:
// Platform:     Defender Advanced Hunting (Timestamp) | Sentinel Logs (TimeGenerated)
// Tables:       (and required connectors)
// MITRE:        (technique IDs)
// Caveats:      (false positives, blind spots, data requirements)
// Last tested:  YYYY-MM-DD
```

## Rules for contributions

- No tenant names, workspace IDs, device names, usernames or screenshots of real data.
- Link to threat feeds; never commit copies of IOC lists.
- State the time-field swap (`Timestamp` / `TimeGenerated`) in the header.
- Describe what a hit means and what it does not mean.
