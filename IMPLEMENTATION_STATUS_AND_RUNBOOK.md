# Retail Product Catalog – import and test runbook

## Import
1. In Anypoint Studio, use File > Import > Anypoint Studio project from File System (or Existing Maven Projects) and select this project folder after extracting the ZIP.
2. Keep the project as a separate copy. The Maven artifactId was made unique to avoid workspace coordinate conflicts.
3. Confirm Java 17 and Mule runtime 4.12.x are selected.
4. Open `src/main/resources/catalog.properties`. Change the inbound/processing/completed/error folders to folders that exist on your machine.
5. Open `catalog-product-system.xml` and set the MySQL credentials in `Database_Config` to your local credentials. Do not commit real passwords.
6. Compare `db/catalog_schema_reference.sql` to your existing `retail_catalog` schema. Back up your database first; do not blindly recreate existing tables.
7. Confirm MySQL Connector/J is resolved in Maven Dependencies.
8. Run the app. Test `GET http://localhost:8081/product-count`, then GET `/products?sku=SKU-MUG-WHITE-001`, then POST `/products` using a new SKU.
9. Place a pipe-delimited `.csv` file in the configured inbound folder. Expected field order: `sku|productName|categoryCode|brand|price|currency|taxClass|stockStatus|productStatus|shortDescription|imagePath|updatedAt`.

## Important verification status
The project XML files were checked for well-formed XML in the packaging environment. This is not a Mule deployment/build test: this environment cannot run your Anypoint Studio/Mule runtime or connect to your local MySQL instance. Import and run the project in Studio and inspect its Problems/Console before treating it as deployable.

The current import subflow implements pipe-delimited parsing, basic field validation, SHA-256 content hashing, SKU lookup, insert/update/unchanged classification, counters and a basic change-history row. The reference SQL schema is included.

This revision does **not** yet implement every hackathon requirement end-to-end: category lookup against a category table, customer-facing-field-only change detection, full before/after history JSON, configurable price-change review hold, complete run-audit persistence, robust file-stability checking, configurable full-extract delisting, CDN batching and provider-specific request payload, 429/Retry-After backoff, retrying pending invalidations, threshold alerts, and complete MUnit tests. CDN properties are placeholders; keep CDN invalidation disabled until configured for your actual provider. Do not claim these features are production-ready.
