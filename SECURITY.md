# Security policy

## Reporting

Email security concerns to work.arvhaz@gmail.com with the affected endpoint and a reproduction. Do not attach production customer data, live credentials, or private audit rows.

## Scope

The public demo uses isolated visitor organizations and deterministic book-versus-custodian scenarios. A production deployment must keep Postgres row-level security enabled, rotate runtime keys, configure rate limiting at the edge, and connect audit retention to the operator's compliance requirements.

## Boundary

Signet controls who can approve a write and records the decision path. It does not prove that an approved remediation is financially correct; that judgment remains with the accountable operator.
