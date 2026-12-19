#!/usr/bin/env bash
# Read-only inventory | run per region
# ATT&CK: T1580 | OWASP LLM: LLM06
aws bedrock-agent list-agents
aws amplify list-apps
aws apprunner list-services
for f in $(aws lambda list-functions --query 'Functions[].FunctionName' --output text); do
  aws lambda list-function-url-configs --function-name "$f" \
    --query 'FunctionUrlConfigs[?AuthType==`NONE`].FunctionUrl' --output text
done
