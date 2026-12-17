### Code systems

ZM-PS follows the terminology direction in ZHIP section 7.2.

| Domain | Primary | Also accepted | Binding |
|---|---|---|---|
| Problems and diagnoses | ICD-10 | SNOMED CT clinical findings | preferred |
| Allergy substances | ATC, national medicines master | SNOMED CT substances and products | preferred |
| Medicines | National medicines master (ZAMMSA SKU), ATC | | preferred |
| Vaccines | ATC | SNOMED CT vaccine products | preferred |
| Laboratory tests | LOINC | local code as a second coding | extensible |
| Procedures | SNOMED CT | local code | preferred |
| Units | UCUM | | required where fixed |
| Section codes | LOINC | | fixed |

Bindings are preferred or extensible, not required, until the national terminology service publishes programme value sets. Always send `text` alongside codes, so that a consumer without the code system can still display the concept.

### Identifier systems

ZM-PS uses the identifier systems defined in ZM-Core:

| Identifier | System |
|---|---|
| NRC | `http://hapi.moh.gov.zm/fhir/sid/nrc` |
| NUPN | `http://hapi.moh.gov.zm/fhir/sid/nupn` |
| ART number | `http://hapi.moh.gov.zm/fhir/sid/art-number` |
| SmartCare patient id | `http://hapi.moh.gov.zm/fhir/sid/smartcare-patient-id` |
| Zambia Client Registry id | `http://hapi.moh.gov.zm/fhir/sid/zcr-id` |
| Facility master code | `http://hapi.moh.gov.zm/fhir/sid/facility-master-code` |
| Employee number | `http://hapi.moh.gov.zm/fhir/sid/employee-number` |

ZM-PS adds two:

| Identifier | System |
|---|---|
| Patient summary | `http://hapi.moh.gov.zm/fhir/sid/patient-summary-id` |
| Referral | `http://hapi.moh.gov.zm/fhir/sid/referral-id` |

New national identifier systems need architecture and standards review (ZHIP section 5). These two are proposals for that review.
