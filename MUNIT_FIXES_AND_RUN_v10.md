# MUnit repair v10

## Runtime issues addressed
- `process-catalog-file` now returns its final summary as `application/java`, matching the Java Map it constructs. This prevents selectors such as `payload.changed` or `sizeOf(payload.rejected)` from attempting to parse a `LinkedHashMap` as a JSON stream.
- The product API normalizes a JSON string before using selectors such as `p.sku`. Already-deserialized payload objects are preserved.
- MUnit attribute selectors for namespaced `doc:name` fields use the expression form `#["doc:name"]` (XML stores the canonical form in each mock).
- MUnit `existingProduct` target-variable keys use an expression-valued key.
- HTTP requester mocks in the isolated CDN subflow tests have no attribute filters, so tests do not accidentally call the local CDN endpoint while simulating success/connectivity/429 responses.

## Install
1. Import this ZIP as a separate existing Mule project. The project name includes `v10`.
2. Stop any manually running copy of the app, and move old CSVs out of `/Users/sai/retail-catalog-files/inbound` before testing. The file listener should not ingest data during MUnit runs.
3. Right-click `src/test/munit/catalog-process-munit.xml` and choose **Run MUnit Suite**.
4. In MUnit Coverage, click Generate Report. Also run `mvn clean test` to enforce the configured 100% application/resource/flow coverage thresholds.

## Validation boundary
The XML and archive were validated statically in this environment. The Mule runtime/MUnit execution is not available here, so test pass rate and 100% runtime coverage have not been verified. Treat the generated report in Studio as the source of truth.
