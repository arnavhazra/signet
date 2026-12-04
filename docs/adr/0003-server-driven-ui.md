# ADR 0003: Keep workflow rules out of the browser

## Decision

The browser renders server-driven artifacts and posts answers. Binding rules, role checks, workflow versioning, and policy decisions stay in the FastAPI kernel.

## Consequences

The console is simpler and replayable sessions expose the same contract the server enforced. The tradeoff is additional API payload design work for each operator surface.

## Alternatives rejected

Client-side rule evaluation was rejected because browser code cannot be trusted as a control boundary.
