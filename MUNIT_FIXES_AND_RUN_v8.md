# MUnit repair v8 — fixes based on the Studio coverage report

## Fixes
- DB lookup logger tolerates a null result and logs `sizeOf(vars.existingProduct default [])`.
- `existingProduct` is initialized to an empty list before the targeted DB select.
- All six MUnit mocks for `Find Existing SKU` now populate the `existingProduct` target variable using `munit-tools:variables`, as required for processors with a target variable.
- Catalog import summary is serialized to valid JSON bytes and marked `application/json`; it no longer advertises `application/json` while containing a Java `LinkedHashMap`.
- POST API MUnit bodies serialize JSON and cast the result to String before sending through HTTP.
- The `Normalize Request` transform explicitly parses string payloads as JSON and leaves already-decoded objects unchanged.

## Run
1. Import as a new project or update the same XML files in a backup copy.
2. Check `catalog.properties` and MySQL connectivity before running the whole app.
3. Run `src/test/munit/catalog-process-munit.xml` with **Run MUnit Suite**.
4. Review the Errors tab first, then generate MUnit Coverage.
5. Add additional branch tests for any red processors shown by Coverage until all in-scope processors are covered.

## Validation status
The XML in this archive passed XML well-formedness validation. Maven and the Mule runtime are not installed in the preparation environment, so the suite could not be executed here; no 100% coverage claim is made until Anypoint Studio shows all tests passing and coverage at 100%.
