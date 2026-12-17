# Zambia Patient Summary (ZM-PS)

A FHIR R5 implementation guide for the Zambia Patient Summary: the clinical summary that travels with a patient between facilities. It implements ZHIP profile 5 (*Referral and patient summary*) and use case ZHIP-UC-03 (*Referral and continuity of care*). It's modelled on the HL7 International Patient Summary and built on [ZM-Core](https://github.com/MOH-Zambia/ZM-Core).

**Status:** draft 0.1.0, for review by the ZHIP Standards and Interoperability Subcommittee. Every example is synthetic.

## What's in it

| Path | Contents |
|---|---|
| `sushi-config.yaml` | IG metadata, dependencies, pages and menu |
| `input/fsh/document.fsh` | Bundle and Composition (14 sections) |
| `input/fsh/profiles.fsh` | Clinical profiles on ZM-Core parents |
| `input/fsh/terminology.fsh` | Value sets (ICD-10, LOINC, ATC, SNOMED CT) |
| `input/fsh/examples.fsh` | A complete synthetic referral summary |
| `input/fsh/capabilities.fsh` | Creator and consumer CapabilityStatements |
| `input/pagecontent/` | Narrative pages |

## Build

Requirements: Java 17 or later, Node.js 18 or later, and [SUSHI](https://fshschool.org) 3.

The guide depends on `zm-core#dev`, which isn't on the FHIR package registry yet. Build ZM-Core first (`_genonce` in the ZM-Core repository); its IG Publisher run installs `zm-core#dev` in `~/.fhir/packages`.

```sh
sushi .                 # FSH only: quick check
./_updatePublisher.sh   # once: download the IG Publisher
./_genonce.sh           # full build into output/
```

On Windows use the `.bat` versions. Open `output/index.html` to read the guide, and `output/qa.html` for validation results.

## Licence

CC0-1.0. See `LICENSE`.
