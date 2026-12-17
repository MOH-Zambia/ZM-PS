### Purpose of use

A summary is disclosed to the receiving facility for the provision and continuity of care only (ZHIP-UC-03, section 5). An interface authorised for referral isn't thereby authorised for any other purpose.

### Authentication and transport

Participants authenticate at the integration mediator with OAuth 2.0 / OpenID Connect (client credentials, SMART backend services scopes such as `system/Bundle.cr` and `system/Patient.r`), or mutual TLS for high-trust system-to-system exchange. Transport is always encrypted. This matches the access control already enforced on the national HAPI FHIR servers.

### Security labels

Some content is restricted: HIV status, viral load, ART regimen, TB, mental health and reproductive health. A creator labels each restricted resource in `meta.security` with:

- `http://hapi.moh.gov.zm/fhir/CodeSystem/zm-communication-data-classification#restricted-health` (from ZM-Core)
- `http://terminology.hl7.org/CodeSystem/v3-Confidentiality#R`

and labels the Composition and the Bundle (`meta.security`) with the highest confidentiality of any entry. FHIR R5 removed `Composition.confidentiality`, so the label is the only place this is recorded.

A consumer applies the labels before display. Where the consent and policy service (building block 8) says a category may not be shown, the consumer hides the entries and the section narrative and says that information was withheld. It doesn't silently drop the section.

### Consent

Consent for restricted categories is evaluated at the point of access by the consent and policy service, not assumed at the point of integration. ZM-Core's Communication Consent profile is the starting point for recording it.

### Audit and provenance

Every exchange carries a correlation identifier (`X-Correlation-ID`) and is written to the audit service (building block 9) with source, destination, user, purpose and outcome. Use ZM-Core's Communication AuditEvent and Provenance profiles.

### Test data

Test summaries must use synthetic patients and carry the `v3-ActReason#HTEST` security tag. Never use real or pseudonymised patient records as examples.
