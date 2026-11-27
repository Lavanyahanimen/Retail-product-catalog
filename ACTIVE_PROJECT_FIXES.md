# Active-project fixes (Mule 4.12.2)

This package is based on the supplied Retail Product Catalog project and targets the three scripting errors visible in the latest Studio screenshot.

## Corrections
- Save File Name: uses DataWeave double-quoted string syntax for the fallback.
- Preserve Source Text: directly converts the file-listener text payload to String; the listener is configured with `outputMimeType="text/plain"`.
- Validate and Hash Catalog Records: validates the fields produced by the parser and converts the serialized business fields to Binary before SHA-256 hashing; hash is stored as Base64 text.
- Unique Eclipse project name and Maven artifactId to avoid sharing coordinates with duplicate catalog project copies.
- MySQL Connector/J uses matching `com.mysql:mysql-connector-j:8.4.0` dependency/shared-library coordinates.

## Import
Import this ZIP as a separate existing Mule project. Do not overwrite/delete your current copy. Then verify that `catalog.properties` paths exist on your Mac and database credentials in `catalog-product-system.xml` match your local MySQL setup.

## Validation performed here
- XML well-formedness validated for all five Mule XML files, `pom.xml`, and `.project`.
- ZIP container verified.
- This environment does not have the user's Mule runtime or local MySQL, so no claim is made that the Mule deployment, SQL statements, or CDN integration has passed runtime testing.

## Remaining requirements to complete/test
The current baseline does not yet fully implement all hackathon requirements: before/after field-level history, run audit table persistence, customer-facing-field delta classification, review holds for large price changes, full-extract delisting, configurable rate-limited CDN invalidation with 429 retry handling, pending invalidation tracking, and complete MUnit scenario coverage.
