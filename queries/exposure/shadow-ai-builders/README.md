# Shadow AI builders

## KQL

| Query | Purpose | Tables | Platform |
|---|---|---|---|
| [01](KQL/01-builder-platform-traffic.kql) | Builder-platform traffic | `DeviceNetworkEvents` | Defender, Sentinel |
| [02](KQL/02-builder-platform-uploads.kql) | Upload volume to builder platforms | `CommonSecurityLog` | Sentinel |
| [03](KQL/03-llm-api-from-scripts.kql) | LLM API calls from scripts | `DeviceNetworkEvents` | Defender, Sentinel |
| [04](KQL/04-ai-coding-tools-non-devs.kql) | AI coding tools run by non-developers | `DeviceProcessEvents` | Defender, Sentinel |
| [05](KQL/05-env-files-created.kql) | Secret files created or modified | `DeviceFileEvents` | Defender, Sentinel |
| [06](KQL/06-package-installs-non-devs.kql) | Package installs by non-developers | `DeviceProcessEvents` | Defender, Sentinel |
| [07](KQL/07-dev-servers-listening.kql) | Dev-style servers listening on endpoints | `DeviceNetworkEvents` | Defender, Sentinel |
| [08](KQL/08-app-registrations-consent.kql) | New app registrations and consents | `AuditLogs` | Sentinel |
| [09](KQL/09-llm-api-spikes.kql) | Hourly LLM API call spikes | `DeviceNetworkEvents` | Defender, Sentinel |
| [10](KQL/10-mail-forwarding-rules.kql) | New mail forwarding rules | `OfficeActivity` | Sentinel |
| [11](KQL/11-graph-sendmail-by-apps.kql) | Mail sent by apps through Graph | `MicrosoftGraphActivityLogs` | Sentinel |
| [12](KQL/12-orphaned-apps-disabled-owners.kql) | Apps created by now-disabled accounts | `AuditLogs`, `IdentityInfo` | Sentinel |

## AWS

| Query | Purpose | Source | Platform |
|---|---|---|---|
| [01](AWS/01-resolver-builder-and-llm-domains.txt) | Builder and LLM API DNS lookups | `Route 53 Resolver query logs` | AWS |
| [02](AWS/02-lambda-function-url-no-auth.txt) | Lambda Function URLs with no auth | `CloudTrail` | AWS |
| [03](AWS/03-agent-and-app-creation.txt) | New agents and apps | `CloudTrail` | AWS |
| [04](AWS/04-iam-user-and-key-creation.txt) | IAM user and access key creation | `CloudTrail` | AWS |
| [05](AWS/05-inventory.sh) | Read-only inventory | `AWS CLI` | AWS |

## GCP

| Query | Purpose | Source | Platform |
|---|---|---|---|
| [01](GCP/01-dns-builder-domains.txt) | Builder-platform DNS lookups | `Cloud DNS query logs` | GCP |
| [02](GCP/02-audit-new-services-keys-apis.txt) | New services, keys and enabled APIs | `Cloud Audit Logs` | GCP |
| [03](GCP/03-asset-inventory.sh) | Read-only inventory and public IAM | `gcloud asset` | GCP |
| [04](GCP/04-secops-udm-builder-domains.txt) | Builder-platform DNS lookups | `UDM` | Google SecOps |

Starter queries. Validate field names and tune thresholds before use.
