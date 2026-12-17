### Overview

A Zambia Patient Summary is a [ZM-PS Bundle](StructureDefinition-zm-ps-bundle.html) of type `document`. Its first entry is a [ZM-PS Composition](StructureDefinition-zm-ps-composition.html), which acts as the table of contents. The Bundle also holds the Patient and every resource the Composition refers to, so the document can be read without any further lookups.

```
Bundle (type = document, identifier, timestamp)
├── Composition (type = LOINC 60591-5 Patient summary Document)
│   ├── subject   → Patient
│   ├── author    → Practitioner | PractitionerRole | Organization | Device
│   ├── custodian → Organization (facility registry)
│   └── section[] → entries
├── Patient
├── Organization, Practitioner …
└── Condition, AllergyIntolerance, MedicationStatement, Observation …
```

### Sections

| Section | LOINC | Cardinality | Entries |
|---|---|---|---|
| Problems | 11450-4 | **1..1** | [Condition](StructureDefinition-zm-ps-condition.html) |
| Allergies and intolerances | 48765-2 | **1..1** | [AllergyIntolerance](StructureDefinition-zm-ps-allergy-intolerance.html) |
| Medicines | 10160-0 | **1..1** | [MedicationStatement](StructureDefinition-zm-ps-medication-statement.html), [MedicationRequest](StructureDefinition-zm-ps-medication-request.html) |
| Immunisations | 11369-6 | 0..1 | [Immunization](StructureDefinition-zm-ps-immunization.html) |
| Results | 30954-2 | 0..1 | [Laboratory result](StructureDefinition-zm-ps-observation-result-laboratory.html), [viral load](StructureDefinition-zm-ps-observation-viral-load.html), [CD4](StructureDefinition-zm-ps-observation-cd4.html), [DiagnosticReport](StructureDefinition-zm-ps-diagnostic-report.html) |
| Procedures | 47519-4 | 0..1 | [Procedure](StructureDefinition-zm-ps-procedure.html) |
| Medical devices | 46264-8 | 0..1 | [DeviceUsage](StructureDefinition-zm-ps-device-usage.html) |
| Vital signs | 8716-3 | 0..1 | FHIR core vital-signs profiles |
| Past illness | 11348-0 | 0..1 | [Condition](StructureDefinition-zm-ps-condition.html) |
| Pregnancy | 10162-6 | 0..1 | [Pregnancy status](StructureDefinition-zm-ps-observation-pregnancy-status.html), [expected delivery date](StructureDefinition-zm-ps-observation-pregnancy-edd.html) |
| Social history | 29762-2 | 0..1 | [Tobacco use](StructureDefinition-zm-ps-observation-tobacco-use.html), [alcohol use](StructureDefinition-zm-ps-observation-alcohol-use.html) |
| Plan of care | 18776-5 | 0..1 | [CarePlan](StructureDefinition-zm-ps-care-plan.html) |
| Alerts | 104605-1 | 0..1 | [Flag](StructureDefinition-zm-ps-flag.html) |
| Reason for referral | 42349-1 | 0..1 | [Referral request](StructureDefinition-zm-ps-referral-request.html) |

### Rules every section follows

- Each section has a title, a LOINC code and a human-readable narrative (`section.text`). The narrative is what a clinician reads if their system can't process the entries, so it must say everything the entries say.
- A section has entries, or an `emptyReason` (invariant `zmps-section-1`). Use `nilknown` for a positive statement such as "no known allergies"; use `notasked`, `withheld` or `unavailable` when the information is missing. Never send a placeholder entry such as an AllergyIntolerance coded "no known allergy".
- Sections don't nest.

### Must Support

A creator that holds data for a Must Support element sends it. A consumer displays it, or stores it without loss. A consumer doesn't reject a summary because an optional section is absent.
