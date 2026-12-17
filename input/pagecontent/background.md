### The problem

When a patient is referred today, the receiving facility usually starts from a handwritten referral note and the patient's recollection. Counter-referral, the note that tells the referring clinician what happened, is the half most often missing (ZHIP-UC-03, section 2).

### Users and systems

| Role | Examples | What they do with a summary |
|---|---|---|
| Summary creator | SmartCare Pro, CHiP, a hospital EHR | Assembles a summary from its own record and sends it with the referral |
| Summary consumer | The receiving facility's EHR or a viewer | Displays the summary to the receiving clinician, and may import entries |
| Integration mediator | ZHIP building block 1 | Authenticates both sides, checks purpose of use, routes and audits |
| Shared clinical document service | ZHIP building block 13 | Stores summaries for later retrieval, where approved for referral |
| Facility registry | ZHFR / MFL (building block 5) | Identifies sending and receiving facilities |
| Client registry | ZCR (building block 3) | Resolves the patient to a national identity |
| Consent and policy service | Building block 8 | Decides, at the point of access, whether restricted categories may be shown |

### In scope

- A summary sent with a referral, an onward referral, or a counter-referral.
- A summary generated on demand when a patient arrives without a referral (the "patient arrives before the referral" test in profile 5).
- A summary stored in the shared clinical document service.

### Out of scope

- The referral workflow itself (acceptance, decline, redirection, appointment). ZM-PS carries the referral as a ServiceRequest so the document makes sense on its own; the workflow belongs in a separate ZHIP referral profile built on ZM-Core ServiceRequest, Task and Appointment.
- Discharge summaries, which need more content (hospital course, discharge medicines). They can reuse these section profiles.
- Cross-border exchange. See [Relationship to the IPS](ips-mapping.html).
