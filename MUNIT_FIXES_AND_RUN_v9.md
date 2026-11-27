# MUnit repair v9

## Fixes in this build
- Product API normalizes JSON request payloads whether they arrive as a decoded object or JSON text.
- Catalog DB lookup logging measures the existing-product result as an array, with a safe empty-list default.
- The `Find Existing SKU` MUnit mocks use literal `existingProduct` variable keys and return DB-shaped arrays for target-variable behavior.
- Project name changed to `retail-product-catalog51-configured-v9` to help distinguish it from the old project.

## Run it without mixing versions
1. Import this ZIP as a new existing Mule project. Confirm the project name ends in `-v9`.
2. In Package Explorer, expand `src/main/mule` and verify that `catalog-product-system.xml` contains `var p = if (payload is Object) payload else read(payload as String, "application/json")`.
3. Verify `src/main/mule/catalog-process.xml` contains `sizeOf(vars.existingProduct default [])`.
4. Open `src/test/munit/catalog-process-munit.xml` (not the old `catalog-process-munit-repaired-v7.xml`).
5. Right-click that file and choose Run MUnit Suite. Then Generate Report in MUnit Coverage.

## Validation status
XML files were parsed as XML and the archive was checked. This environment does not have the Mule runtime/Maven test execution configured, so runtime test pass rate and final coverage have not been verified. The configured 100% coverage gate is a target; it will fail until every measured resource and flow is exercised.
