// Rules shared by every Composition section.
RuleSet: SectionRules(slice, code, display)
* section[{slice}] obeys zmps-section-1
* section[{slice}].title 1..1 MS
* section[{slice}].code 1..1 MS
* section[{slice}].code = $loinc#{code} "{display}"
* section[{slice}].text 1..1 MS
* section[{slice}].entry MS
* section[{slice}].emptyReason MS
* section[{slice}].emptyReason from ZMPSSectionEmptyReasonVS (preferred)
* section[{slice}].section 0..0

// Rules shared by profiles whose subject is the patient.
RuleSet: SubjectIsPatient
* subject 1..1 MS
* subject only Reference(ZMPSPatient)
