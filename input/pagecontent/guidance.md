### Generating a summary

A creator builds a summary from its own record at the moment the summary is needed. It:

1. Selects the patient's active problems, allergies and current medicines. These three sections are required, even when empty.
2. Adds the optional sections it holds data for. For results, it sends the most recent value of each test that matters to the receiving clinician, not the whole laboratory history. For an ART patient that means the latest viral load and CD4 count.
3. Writes a narrative for each section and for the Composition.
4. Gives the Bundle a persistent `identifier` and a `timestamp`, and each entry a `fullUrl` (`urn:uuid:` or the absolute URL of the resource on its server).
5. Records the author and the custodian facility. The custodian is an Organization from the facility registry.

### Retrieving a summary on demand

A server that holds the patient's record supports the [`Patient/$summary`](OperationDefinition-zm-ps-summary.html) operation, modelled on the IPS `$summary`, and returns a ZM-PS Bundle:

```
GET [base]/Patient/123/$summary?profile=http://hapi.moh.gov.zm/fhir/StructureDefinition/zm-ps-bundle
Authorization: Bearer <token>
X-Correlation-ID: 6f1d0c2e-…
```

This covers the profile 5 exception "patient arrives before the referral is transmitted": the receiving facility asks the source system, through the integration mediator, for a summary.

### Sending a summary with a referral

Two patterns are permitted (ZHIP-UC-03, section 7):

| Pattern | How | When |
|---|---|---|
| Document push | `POST [base]/Bundle` of the ZM-PS Bundle to the shared clinical document service; the referral's `supportingInfo` points to it | Where building block 13 is approved for referral |
| API workflow | The referral (ServiceRequest) and a Task are created at the receiver; the Task's `input` carries the ZM-PS Bundle | Facility-to-facility through the integration mediator |

In both cases the creator retries on failure with the same Bundle `identifier`, so the receiver can discard duplicates (profile 5, Annex B "Reliability").

### Receiving a summary

A consumer:

- Validates the Bundle against ZM-PS and rejects it with an OperationOutcome when a required section or the patient is missing.
- Displays the narrative for every section, including sections it doesn't understand.
- Shows the summary's date and author prominently: a summary is a snapshot, not a live record.
- Applies security labels before display (see [Security and privacy](security.html)).
- Doesn't import entries into its own record without clinician review.

### Counter-referral

When the receiving facility finishes, it sends a new ZM-PS document back to the referring facility. The plan-of-care section carries the outcome and the follow-up instructions, and `Composition.relatesTo` may point to the original summary.

### Mapping from source systems

| ZM-PS element | SmartCare Pro | CHiP |
|---|---|---|
| Patient.identifier | SmartCare patient id, ART number, NRC | CHiP client id, NRC |
| Problems | Diagnoses (ICD-10) | Screening outcomes |
| Medicines | ART regimen, dispensations | Not held |
| Results | Viral load, CD4 from the lab interface | Not held |

These mappings are indicative and must be confirmed with each system owner.
