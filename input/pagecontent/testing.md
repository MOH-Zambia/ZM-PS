### Required level

ZHIP profile 5 requires conformance level 4 (trusted operational). Tests run in the national test environment (building block 11) with synthetic data only.

### Test cases

| Id | Test | Pass when |
|---|---|---|
| ZMPS-T01 | Summary content completeness | The Bundle validates against ZM-PS; problems, allergies and medicines are present, with entries or an empty reason |
| ZMPS-T02 | Narrative matches entries | Every coded entry appears in its section narrative |
| ZMPS-T03 | No known allergies | The allergies section has `emptyReason = nilknown` and no entries |
| ZMPS-T04 | Restricted content | Viral load, HIV condition and ART medicine carry restricted-health labels; a consumer without consent hides them and says so |
| ZMPS-T05 | Referral round trip | Referral with summary → acceptance → counter-referral summary with plan of care returns to the referring facility |
| ZMPS-T06 | Referral declined and redirected | The summary is resent to the new destination with the same identifier |
| ZMPS-T07 | Onward referral | A third facility receives a summary that includes the second facility's findings |
| ZMPS-T08 | Patient arrives before referral | The receiver gets a summary through `Patient/$summary` |
| ZMPS-T09 | Duplicate delivery | Sending the same Bundle twice creates one summary at the receiver |
| ZMPS-T10 | Negative: invalid document | A Bundle without a Composition, or with a Composition whose subject isn't in the Bundle, is rejected with an OperationOutcome |
| ZMPS-T11 | Security | A request without a valid token, or with the wrong audience or scope, is refused |

### Validating locally

```
java -jar validator_cli.jar summary.json -version 5.0 \
  -ig zm-core#dev -ig <path-to>/ZM-PS/output/package.tgz \
  -profile http://hapi.moh.gov.zm/fhir/StructureDefinition/zm-ps-bundle
```
