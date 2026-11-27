# MUnit 0/0 parsing fix (v6)

## Cause
Anypoint Studio reported schema errors in `src/test/munit/catalog-process-munit.xml` at lines 554, 630, and 690. Each error was caused by an empty `<munit:behavior></munit:behavior>` block. MUnit's behavior section is for processors/mocks; an empty behavior section is invalid against the Mule schema.

## Change made
Removed only those three empty behavior sections. Tests that do not need mocks now go directly from `munit:test` / flow-source setup to `munit:execution`. Existing non-empty behavior sections and test assertions were left intact.

## Apply/run
1. Stop the MUnit run and save the project.
2. Replace `src/test/munit/catalog-process-munit.xml` with the same path from this package, or use the standalone `catalog-process-munit-fixed-v6.xml`.
3. Right-click the project > Maven > Update Project (if available), then Project > Clean.
4. Right-click `catalog-process-munit.xml` > Run MUnit Suite.
5. Check the MUnit view for tests discovered and then inspect MUnit Coverage.

The MUnit dashboard showed 0/0 because the suite failed to parse before tests could be discovered. Fixing XML/schema parsing allows test discovery, but does not prove all tests pass or prove 100% coverage. A full coverage claim requires a successful runtime run and its generated coverage report.
