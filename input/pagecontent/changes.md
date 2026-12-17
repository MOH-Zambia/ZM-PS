### 0.1.0 (17 December 2026)

First draft for review by the ZHIP Standards and Interoperability Subcommittee:

- Bundle and Composition with 14 sections, three of them required.
- 19 resource profiles on ZM-Core, including HIV viral load, CD4 count and a referral request.
- 11 value sets following ZHIP section 7.2.
- A complete synthetic referral summary.
- Guidance on generation, exchange, security, the relationship to the IPS, and conformance tests.

### Open issues

- The Subcommittee has to decide whether the national summary is the IPS or a Zambian derivative (profile 5, open issue 1).
- The two new identifier systems need architecture review.
- ZM-Core isn't on the package registry; this guide depends on `zm-core#dev` until a ZM-Core release is published.
- Source-system mappings must be confirmed with the SmartCare Pro and CHiP owners.

### Known build findings (17 December 2026)

The IG Publisher (2.2.10) reports 33 errors, none of them in this guide's content:

- 30 come from the local `zm-core#dev` build, whose page links are `file://C:\...` paths. They go away once ZM-Core is published with a web address.
- 1: the package id `zm-core` isn't valid, because FHIR package ids need at least one dot (for example `zm.fhir.core`). This has to be fixed in ZM-Core.
- 2: tx.fhir.org refuses the ICD-10 fragment that this Publisher version sends. Re-test with a current Publisher (`_updatePublisher`).

The warnings are about identifier systems with no NamingSystem (ZM-Core's and the two proposed here), newer versions of the terminology and extensions packages, and seven profiles that have no example yet.
