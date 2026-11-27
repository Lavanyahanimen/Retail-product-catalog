# CDN DataWeave syntax fix (v5)

Fixed the two DataWeave expressions in `src/main/mule/catalog-cdn-system.xml` inside the `on-error-continue` handler.

- `TOO_MANY_REQUESTS` now has its closing quote.
- DataWeave conditional syntax now uses `if (condition) value else value`, not `if condition then value else value`.

The HTTP/HTTPS messages seen in the console are non-fatal transport-security warnings for local HTTP connectors. They are separate from the startup-blocking DataWeave parse errors. The local mock CDN uses HTTP intentionally for local testing; configure HTTPS and certificates before exposing it outside localhost/dev environments.

The XML was checked for well-formedness and both invalid expressions were replaced. The Mule runtime/MUnit suite was not available here, so please run the application in Anypoint Studio to confirm runtime startup.
