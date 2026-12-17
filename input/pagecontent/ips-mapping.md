### Approach

ZM-PS keeps the IPS document structure: the same Bundle and Composition pattern, the same LOINC section codes, and the same required sections (problems, allergies, medicines). A ZM-PS document can therefore be converted to an IPS 2.0 document with a mechanical transform, plus an R5-to-R4 conversion.

### Differences

| Area | IPS 2.0 (R4) | ZM-PS 0.1 (R5) | Reason |
|---|---|---|---|
| FHIR version | R4 | R5 | National servers and ZM-Core are R5 |
| Base profiles | IPS profiles on R4 core | ZM-Core profiles | Reuse national identifiers and constraints |
| Diagnoses | SNOMED CT (IPS free set) | ICD-10 first, SNOMED CT accepted | ZHIP section 7.2; no national SNOMED CT licence |
| Medicines | SNOMED CT, ATC | National medicines master, ATC | ZHIP section 7.2 |
| Medication statement | MedicationStatement (R4) | MedicationStatement (R5: `medication` is a CodeableReference, `status` is `recorded`) | R5 resource change |
| Device use | DeviceUseStatement | DeviceUsage | R5 resource rename |
| Allergy reaction | `manifestation` CodeableConcept | `manifestation` CodeableReference | R5 change |
| Empty sections | `emptyReason` | `emptyReason`, required when there are no entries | Make "no known allergies" explicit |
| Viral load, CD4 | Generic laboratory result | Dedicated profiles | Zambian ART care |
| Reason for referral | Not an IPS section | Optional section with a referral request | ZHIP profile 5 minimum content |
| Security labels | Not specified | Restricted-health labelling required | ZHIP security profile |
| Functional status, advance directives, patient story | Optional sections | Not profiled yet | Not in ZHIP minimum content; may be added |

### Converting to IPS

To send a ZM-PS document across borders:

1. Convert each resource from R5 to R4 with the FHIR cross-version maps.
2. Replace ZM-PS profile URLs in `meta.profile` with the matching IPS profiles.
3. Add SNOMED CT codes where the IPS requires them and a map from ICD-10 or ATC exists.
4. Drop the reason-for-referral section, or convert it to an IPS-compatible narrative-only section.
