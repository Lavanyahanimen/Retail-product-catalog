# Retail Product Catalog — MUnit Coverage Runbook

## What is in this version
The suite now includes 28 tests covering:
- new, invalid, unchanged, changed customer-facing, and changed non-customer-facing records
- full extract delisting and the safe skip-delisting case when rows are rejected
- header-only catalog handling
- CDN request success and exhausted retry handling
- containment of CDN audit-write errors during catalog processing
- GET product: missing SKU, found, not found, database failure
- POST product: success, validation failure, duplicate/SQL conflict, unexpected database failure
- product count and the local CDN mock endpoint
- the catalog file listener's processing chain and local error handler
- the global error handler's `ANY` fallback, validation, database connectivity, and database query propagation behavior

The SQL schema reference was aligned with the SQL statements in the Mule flows, and the CDN error-status assignment is an expression rather than a string literal.

## Run in Anypoint Studio
1. Import this ZIP as a **new project**; do not replace the working copy until you have a backup.
2. Confirm the project uses Mule runtime 4.12.2 / Java 17 and that Maven dependencies resolve.
3. Stop any normally running copy of the Mule app first, then make sure local HTTP ports 8081 and 8089 are free for tests that enable API/listener sources.
4. Right-click `src/test/munit/catalog-process-munit.xml` → **Run MUnit Suite**.
5. After tests finish, open **MUnit Coverage** and generate/open the report. Maven also writes HTML/JSON reports under `target/site/munit/coverage/`.

## Coverage gate
The POM requires 100% application, resource, and flow coverage, with build failure enabled. No Mule configuration file is deliberately excluded from the report. This is a strict gate: a failing coverage threshold means the report has found an uncovered processor or flow that must be tested.

## Verification boundary
The XML is well-formed and the test names / mock selectors were checked statically against the project source. This environment does not have Maven or the Mule runtime installed, so the suite has **not** been executed here. The added tests target the currently uncovered global-handler routes, but 100% runtime coverage and a zero-failure suite must be confirmed by the MUnit report in Anypoint Studio.

## If a test fails
Start with the first failing test in the Console/MUnit Errors view. The most useful diagnostic is the full exception and the exact failing test name. Resolve runtime/test failures first; then use the generated coverage report to cover the remaining processor(s). Do not remove a resource from coverage merely to make the percentage display 100%.
