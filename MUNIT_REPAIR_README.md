# Retail Product Catalog — MUnit Repair Pack

## Latest coverage update
- Added a MUnit test for the validation error route (`VALIDATION:INVALID_BOOLEAN`).
- Added a MUnit test that simulates `DB:CONNECTIVITY` at the import-audit insert.
- Existing tests already exercise the global handler's `ANY` fallback and `DB:QUERY_EXECUTION` route.
- The test suite now contains 28 uniquely named tests. Runtime pass/fail and coverage still need to be confirmed in Studio.

## What changed
- Replaced tests that attempted to call listener-based flows through `flow-ref` with HTTP tests that explicitly enable each flow source.
- Added tests for new, invalid, unchanged, changed/customer-facing, changed/non-customer-facing, full-extract delisting, full-extract-with-rejected-row, empty-file, CDN-success, CDN-retry-failure, REST API validation/not-found/database-error, product-count, and local CDN endpoint paths.
- Fixed `rejectedCount` initialization before it is written to `catalog_import_runs`.
- Fixed product POST logic to preserve SKU before `db:insert` replaces the payload with a DB result.
- Fixed CDN error status handling to evaluate the DataWeave expression rather than persist a literal string.
- Improved the global error handler to log correlation ID, error type, and description at ERROR level and propagate the failure.
- Aligned the schema reference SQL with the column names used by the current Mule flows.
- Corrected MUnit mock selector syntax: `attributeName="doc:name"` and literal target-variable keys, so mocks can match the processors they intend to replace.
- Configured coverage reporting and a 100% gate for the flows/resources included in the unit-test suite.

## Important coverage boundary
`catalog-experience.xml` is not excluded by the current POM coverage configuration. The suite includes tests for its processing chain, but actual filesystem polling and file moves still require a smoke test on your Mac using the directories in `catalog.properties`. The 100% gate is configured for application, resource, and flow coverage; confirm the actual measured coverage in the MUnit report.

## Run the suite in Anypoint Studio
1. Import this ZIP as a new existing Mule project.
2. Check `src/main/resources/catalog.properties` and ensure the configured inbound/processing folders exist.
3. Confirm MySQL is running. MUnit mocks the DB operations under test, but some connector setups still need valid config values at app initialization.
4. Stop any normally running Mule application first so ports 8081 and 8089 are available. Right-click `src/test/munit/catalog-process-munit.xml` and choose **Run MUnit Suite**.
5. If using Maven, run `mvn clean test` from the project root (requires Maven and access to MuleSoft repositories).
6. Read the console output and HTML report under `target/site/munit/coverage/`.

## Runtime verification note
The XML files were statically parsed and the test names, flow references, enabled flow-source names, and mock doc:name values were checked against the project. Mule runtime execution was not possible here because Maven is not installed and this environment cannot validate your local MySQL and Anypoint Studio setup. Do not interpret the configured coverage gate as an already measured 100% result. Run the MUnit suite in your Mule runtime; the 100% gate will fail the build until all included resources/flows achieve that measured coverage. If a test fails, use the first MUnit failure message and line number for the next fix.

## Database schema
`db/catalog_schema_reference.sql` is for a fresh/test database. It uses `CREATE TABLE IF NOT EXISTS` and does not migrate incompatible tables already in your database. Inspect existing table columns before applying it to an existing database.

## Report freshness
The old generated `reports/` snapshots from the uploaded ZIP are not included in the repaired ZIP because they predate this test suite. Run MUnit to generate a current coverage report.


## v7 fixes after first Studio execution
- `process-catalog-file` returns its map with `application/java`, matching its actual Java-map payload type; this avoids JSON stream-reader failures when assertions access `payload.changed` / `payload.parsed`.
- Mocks for `Find Existing SKU` now return a result array as mock payload, so the DB operation's `target="existingProduct"` receives the query result.
- POST/API and CDN MUnit requests write payload objects to JSON text before sending an `application/json` request.
- Added an MUnit-only probe flow which deliberately raises `MULE:EXPRESSION` and references `Retail_Global_Error_Handler` so its logger is exercised by the suite.

Runtime results must still be checked in Anypoint Studio; static XML validation does not prove 100% coverage.
