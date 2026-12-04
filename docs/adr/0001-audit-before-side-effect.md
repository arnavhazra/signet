# ADR 0001: Write audit rows before remediation side effects

## Decision

Every remediation is represented by an audit row before the allowlisted tool can execute its side effect.

## Consequences

Failed or partial writes still have a visible decision trail. Tool implementations must treat audit insertion as part of the execution contract rather than optional logging.

## Alternatives rejected

Post-write logging was rejected because a process failure between write and log would hide the exact action that mattered.
