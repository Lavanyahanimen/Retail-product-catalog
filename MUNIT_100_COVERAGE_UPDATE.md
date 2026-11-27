# MUnit coverage update

This update adds two tests intended to exercise the remaining global error-handler routes:

- `global_error_handler_validation_error_test` expects `VALIDATION:INVALID_BOOLEAN` from the existing validation probe.
- `global_error_handler_propagates_db_connectivity_error_test` mocks the import-audit DB insert to raise `DB:CONNECTIVITY`.

The existing suite also exercises `DB:QUERY_EXECUTION` propagation and the `ANY` fallback. The suite now has 28 uniquely named tests. The POM keeps the 100% application/resource/flow coverage gate enabled.

## Verify in Anypoint Studio

1. Import this ZIP as a separate Mule project.
2. Check `catalog.properties` and your local MySQL connection configuration.
3. Stop any other running copy of the app and make sure ports 8081 and 8089 are available.
4. Right-click `src/test/munit/catalog-process-munit.xml` and run **MUnit Suite**.
5. Open **MUnit Coverage** and select **Generate Report**.
6. Fix any failures shown in the MUnit Errors/Console view before evaluating the coverage percentage.

## Verification limitation

The XML files were parsed for well-formedness and test names were checked for uniqueness. Maven and the Mule runtime are not installed in the build environment used to prepare this ZIP, so the suite was not executed here. This ZIP is coverage-focused, but a measured 100% result and zero failures cannot be guaranteed until Studio produces the runtime report.
