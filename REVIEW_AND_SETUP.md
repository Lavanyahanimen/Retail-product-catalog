# Retail Product Catalog – repaired starter project

This copy fixes several configuration and DataWeave issues from the source project, loads `catalog.properties`, uses a unique Maven artifactId to avoid duplicate-coordinate conflicts in the Studio workspace, and includes the `/product-count` endpoint.

XML well-formedness was checked. This does not mean the app has been successfully deployed: Mule runtime, connector versions, MySQL schema/credentials, and DataWeave execution must be tested in Anypoint Studio against your local environment.

See `IMPLEMENTATION_STATUS_AND_RUNBOOK.md` for setup steps and a clear list of requirements still needing implementation. Use a backup/test database. CDN host/token are placeholders and must be configured for your provider before calling the CDN flow.
