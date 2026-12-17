> **Draft for review.** This guide is a first draft for the ZHIP Standards and Interoperability Subcommittee. It isn't approved for production use, and every example in it is synthetic.

### Summary

The Zambia Patient Summary (ZM-PS) is a FHIR R5 document. It carries the clinical story a clinician needs when a patient moves between facilities: active problems, allergies, current medicines, immunisations, recent results, and the reason for referral.

ZM-PS implements:

- ZHIP profile 5, *Referral and patient summary* (ZHIP-PR-05), section 5 "Minimum content"
- ZHIP use case 3, *Referral and continuity of care* (ZHIP-UC-03), section 6 "Dataset and semantics"

It takes its structure from the HL7 [International Patient Summary](https://hl7.org/fhir/uv/ips/) (IPS) and its resource profiles from [ZM-Core](http://hapi.moh.gov.zm/fhir/ImplementationGuide/zm-core).

### Why a Zambian derivative of the IPS

Profile 5 leaves one question open: should the national patient summary follow the IPS, or a Zambian derivative of it? This guide is a worked proposal for the derivative. It exists for three reasons:

1. **FHIR version.** Every published IPS release, including 2.0.1, is FHIR R4. The national HAPI FHIR servers and ZM-Core are R5, so the IPS can't be loaded onto them or profiled from ZM-Core directly.
2. **National identifiers and terminology.** ZHIP section 7.2 mandates ICD-10 for diagnoses, LOINC for laboratory tests, and the national medicines master mapped to ATC. Zambia doesn't yet hold a national SNOMED CT licence. The IPS binds most elements to SNOMED CT; ZM-PS accepts ICD-10 and ATC alongside it.
3. **Zambian content.** A receiving ART or TB clinic needs the viral load, CD4 count, regimen and the reason for referral. These are first-class in ZM-PS and carry restricted-health security labels.

[Relationship to the IPS](ips-mapping.html) lists every difference, so that a ZM-PS document can be converted to an IPS document when Zambia exchanges summaries across borders.

### Contents

- [Background and scope](background.html): who uses the summary, and for what.
- [Document structure](structure.html): the Bundle, the Composition and its sections.
- [Implementation guidance](guidance.html): how to generate, send, receive and display a summary.
- [Terminology and identifiers](terminology.html): code systems and identifier systems.
- [Security and privacy](security.html): purpose of use, consent, labels and audit.
- [Conformance testing](testing.html): the tests ZHIP profile 5 requires.
- [Artifacts](artifacts.html): profiles, value sets and examples.

### Start here

Look at the [example summary](Bundle-zmps-example-bundle.html), a synthetic urgent referral from a rural health centre to a district hospital. Then read the [Composition profile](StructureDefinition-zm-ps-composition.html).

### Dependencies

{% include dependency-table.xhtml %}

### Intellectual property

{% include ip-statements.xhtml %}
