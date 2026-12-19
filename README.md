# Threat Hunting

A growing collection of KQL hunting queries for Microsoft Defender Advanced Hunting and Microsoft Sentinel.

## Queries

| Query | Purpose | Tables | Platform |
|---|---|---|---|
| [feed-profile-by-country](queries/threat-intel/feed-profile-by-country.kql) | Profile where ThreatBook ARTEX / CyberStrikeAI feed infrastructure is hosted | `externaldata` only | Defender / Sentinel |
| [feed-ioc-device-match](queries/threat-intel/feed-ioc-device-match.kql) | Find devices that contacted feed-listed IPs | `DeviceNetworkEvents` | Defender (Sentinel: swap `Timestamp`) |
| [public-ssh-exposure](queries/exposure/public-ssh-exposure.kql) | Scope Linux devices accepting SSH from public IPs, by distro | `DeviceNetworkEvents`, `DeviceInfo` | Sentinel (Defender: swap `TimeGenerated`) |
| [teams-turn-relay-abuse](queries/threat-intel/teams-turn-relay-abuse.kql) | Find non-Teams processes contacting Teams TURN relays (possible C2 tunnel) | `DeviceNetworkEvents` | Defender (Sentinel: swap `Timestamp`) |
| [nemesiis-cve-2026-142748](queries/cve/NemesIIS-CVE-2026-142748/) | Hunt IIS servers for NemesIIS (CVE-2026-142748): w3wp.exe child processes, file writes, outbound connections, IIS request logs | `DeviceProcessEvents`, `DeviceFileEvents`, `DeviceNetworkEvents`, `DeviceInfo`, `DeviceTvmSoftwareVulnerabilities`, `W3CIISLog`, `SecurityEvent` | Defender / Sentinel |
| [CVE-2026-52910 pack](queries/cve/BPF-REUSEPORT-CVE-20206-52910/) | Linux kernel BPF reuseport use-after-free | `Syslog`, `DeviceProcessEvents`, `DeviceFileEvents`, `DeviceTvmSoftwareVulnerabilities`, `DeviceInfo` | Sentinel, Defender XDR |
| [Exchange-OWA-CVE-2026-145693](queries/cve/Exchange-OWA-CVE-2026-145693/) | Hunt Exchange SE OWA XSS zero-day (CVE-2026-145693): mitigation tampering, related-campaign C2 and DNS, lure mail, plus PowerShell collection scripts and Sigma rules | `DnsEvents`, `CommonSecurityLog`, `EmailEvents`, `DeviceNetworkEvents`, `DeviceProcessEvents`, `DeviceFileEvents`, `DeviceTvmSoftwareInventory`, `W3CIISLog`, `Event` | Sentinel / Defender XDR |
| [IIS-CVE-2026-105519](queries/cve/IIS-CVE-2026-105519) | Hunt IIS path-equivalence auth bypass (CVE-2026-105519): scope IIS hosts, review Defender IIS alerts, and flag request-log path variants | `DeviceInfo`, `DeviceTvmSoftwareVulnerabilities`, `AlertInfo`, `AlertEvidence`, `W3CIISLog` | Sentinel / Defender XDR |
| [Java4Shell CVE-2026-114938](queries/cve/Java4Shell-CVE-2026-114938) | Exposure, post-exploitation and scanning hunts | `DeviceTvmSoftwareVulnerabilities`, `DeviceInfo`, `DeviceProcessEvents`, `DeviceFileEvents`, `DeviceNetworkEvents`, `W3CIISLog` | Defender, Sentinel |
| [Oracle24Shell CVE-2026-127507](queries/cve/Oracle-CVE-2026-127507/) | Exposure, post-exploitation and scanning hunts | `DeviceTvmSoftwareInventory`, `DeviceTvmSoftwareVulnerabilities`, `DeviceProcessEvents`, `DeviceNetworkEvents`, `DeviceFileEvents`, `OracleListener_CL` | Defender, Sentinel |
| [PHP2Shell CVE-2026-109618 / CVE-2026-109619](queries/cve/PHP-CVE-2026-109618-109619/) | Exposure, post-exploitation, persistence and log hunts | `DeviceTvmSoftwareVulnerabilities`, `DeviceProcessEvents`, `DeviceNetworkEvents`, `DeviceFileEvents`, `Syslog`, `W3CIISLog` | Defender, Sentinel |
| [Shadow AI builders](queries/exposure/shadow-ai-builders) | Employee-built AI apps, agents and tooling hunts | `DeviceNetworkEvents`, `DeviceProcessEvents`, `DeviceFileEvents`, `CommonSecurityLog`, `AuditLogs`, `IdentityInfo`, `OfficeActivity`, `MicrosoftGraphActivityLogs` | Defender, Sentinel, AWS, GCP |

## Notes

- Defender Advanced Hunting tables use `Timestamp`; Log Analytics / Sentinel uses `TimeGenerated`.
- In Sentinel, Defender XDR tables exist only if the Defender XDR connector streams them.
- `externaldata` needs publicly reachable URLs. For recurring detections, load feeds into a Watchlist instead.
- A feed match shows contact, not compromise. Triage before escalating.

## Contributing

See [docs/query-template.md](docs/query-template.md). Do not commit tenant data or copies of threat feeds.

## Disclaimer

Queries are provided as-is for defensive use. Test in your own environment before relying on them.
