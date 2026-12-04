# ADR 0002: Agents propose and people approve writes

## Decision

Agent intents are classified server-side. Write-class intents open a human approval session; read-class intents can be answered directly; unknown intents are denied.

## Consequences

Agents cannot name tools, skip maker-checker control, or execute arbitrary remediation paths. Some useful automations require explicit workflow and policy changes before they can act.

## Alternatives rejected

Direct tool execution was rejected because model-generated intent is not sufficient authorization for state-changing operations.
