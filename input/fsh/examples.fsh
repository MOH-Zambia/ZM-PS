// ===========================================================================
// Examples. Every person, identifier and facility below is SYNTHETIC. The
// identifiers use number ranges that the issuing registries do not allocate,
// and the facilities use example codes. Do not load these into a server that
// holds real records without a tag that marks them as test data.
// ===========================================================================

Alias: $zm-class = http://hapi.moh.gov.zm/fhir/CodeSystem/zm-communication-data-classification

// --- Parties ---------------------------------------------------------------

Instance: zmps-example-patient
InstanceOf: ZMPSPatient
Title: "Example patient: Natasha Mwale (synthetic)"
Description: "A synthetic adult woman on ART, being referred from a rural health centre to a district hospital."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Natasha Mwale</b> (synthetic), female, born 12 April 1991. SmartCare id EXAMPLE-SC-000001; ART number 9999-9999-99999-9. Chongwe, Lusaka Province. Usual facility: Example Rural Health Centre.</p></div>"
* meta.security[0] = $v3-ActReason#HTEST "test health data"
* identifier[smartcarePatientId].system = $sid-smartcare
* identifier[smartcarePatientId].value = "EXAMPLE-SC-000001"
* identifier[artNumber].system = $sid-art
* identifier[artNumber].value = "9999-9999-99999-9"
* name[0].use = #official
* name[0].family = "Mwale"
* name[0].given[0] = "Natasha"
* gender = #female
* birthDate = "1991-04-12"
* telecom[0].system = #phone
* telecom[0].value = "+260 970 000 000"
* address[0].city = "Chongwe"
* address[0].district = "Chongwe"
* address[0].state = "Lusaka"
* address[0].country = "ZM"
* communication[0].language = urn:ietf:bcp:47#en "English"
* generalPractitioner = Reference(zmps-example-org-rhc)

Instance: zmps-example-org-rhc
InstanceOf: ZMCoreOrganization
Title: "Example referring facility (synthetic)"
Description: "A synthetic rural health centre."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Example Rural Health Centre</b> (synthetic), facility master code EXAMPLE-0001.</p></div>"
* identifier[facilityMasterCode].system = $sid-facility
* identifier[facilityMasterCode].value = "EXAMPLE-0001"
* active = true
* type[0] = $org-type#prov "Healthcare Provider"
* name = "Example Rural Health Centre"

Instance: zmps-example-org-dh
InstanceOf: ZMCoreOrganization
Title: "Example receiving facility (synthetic)"
Description: "A synthetic district hospital."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Example District Hospital</b> (synthetic), facility master code EXAMPLE-0002.</p></div>"
* identifier[facilityMasterCode].system = $sid-facility
* identifier[facilityMasterCode].value = "EXAMPLE-0002"
* active = true
* type[0] = $org-type#prov "Healthcare Provider"
* name = "Example District Hospital"

Instance: zmps-example-practitioner
InstanceOf: ZMCorePractitioner
Title: "Example clinician (synthetic)"
Description: "A synthetic clinical officer at the referring facility."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Joseph Zulu</b> (synthetic), clinical officer, employee number EXAMPLE-EMP-0001.</p></div>"
* identifier[employeeNumber].system = $sid-employee
* identifier[employeeNumber].value = "EXAMPLE-EMP-0001"
* name[official].use = #official
* name[official].family = "Zulu"
* name[official].given[0] = "Joseph"
* gender = #male

// --- Clinical content ------------------------------------------------------

Instance: zmps-example-condition-hiv
InstanceOf: ZMPSCondition
Title: "Example condition: HIV disease"
Description: "HIV disease, active, on ART."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>HIV disease (ICD-10 B24), active, confirmed, since 3 June 2019. <i>Restricted health information.</i></p></div>"
* meta.security[0] = $zm-class#restricted-health "Restricted health information"
* meta.security[1] = $v3-Confidentiality#R "restricted"
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* category[0] = $condition-category#problem-list-item
* code = $icd10#B24 "Unspecified human immunodeficiency virus [HIV] disease"
* code.text = "HIV disease"
* subject = Reference(zmps-example-patient)
* onsetDateTime = "2019-06-03"
* recordedDate = "2019-06-03"

Instance: zmps-example-condition-hypertension
InstanceOf: ZMPSCondition
Title: "Example condition: hypertension"
Description: "Essential hypertension, the reason for referral."
Usage: #example
* clinicalStatus = $condition-clinical#active
* verificationStatus = $condition-ver-status#confirmed
* category[0] = $condition-category#problem-list-item
* code = $icd10#I10 "Essential (primary) hypertension"
* code.text = "Hypertension, poorly controlled"
* subject = Reference(zmps-example-patient)
* onsetDateTime = "2025-02-18"

Instance: zmps-example-condition-tb
InstanceOf: ZMPSCondition
Title: "Example past illness: pulmonary TB, treated"
Description: "Pulmonary tuberculosis, treatment completed."
Usage: #example
* clinicalStatus = $condition-clinical#resolved
* verificationStatus = $condition-ver-status#confirmed
* code = $icd10#A15.0 "Tuberculosis of lung, confirmed by sputum microscopy with or without culture"
* code.text = "Pulmonary TB, treatment completed"
* subject = Reference(zmps-example-patient)
* onsetDateTime = "2020-01-15"
* abatementDateTime = "2020-07-20"

Instance: zmps-example-allergy-cotrimoxazole
InstanceOf: ZMPSAllergyIntolerance
Title: "Example allergy: cotrimoxazole"
Description: "Rash on cotrimoxazole."
Usage: #example
* clinicalStatus = $allergy-clinical#active
* verificationStatus = $allergy-verification#confirmed
* type = http://hl7.org/fhir/allergy-intolerance-type#allergy
* category[0] = #medication
* criticality = #high
* code = $atc#J01EE01 "sulfamethoxazole and trimethoprim"
* code.text = "Cotrimoxazole"
* patient = Reference(zmps-example-patient)
* reaction[0].manifestation[0].concept = $sct#271807003 "Eruption of skin"
* reaction[0].severity = #moderate

Instance: zmps-example-medication-art
InstanceOf: ZMPSMedicationStatement
Title: "Example medicine: TLD"
Description: "Tenofovir/lamivudine/dolutegravir, one tablet daily."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>TLD (tenofovir/lamivudine/dolutegravir) one tablet by mouth once daily, since 1 September 2021. <i>Restricted health information.</i></p></div>"
* meta.security[0] = $zm-class#restricted-health "Restricted health information"
* status = #recorded
* medication.concept = $atc#J05AR27 "lamivudine, tenofovir disoproxil and dolutegravir"
* medication.concept.text = "TLD (tenofovir 300 mg / lamivudine 300 mg / dolutegravir 50 mg) tablet"
* subject = Reference(zmps-example-patient)
* effectivePeriod.start = "2021-09-01"
* dateAsserted = "2026-12-10"
* reason[0].reference = Reference(zmps-example-condition-hiv)
* dosage[0].text = "One tablet by mouth once daily"
* dosage[0].timing.repeat.frequency = 1
* dosage[0].timing.repeat.period = 1
* dosage[0].timing.repeat.periodUnit = #d
* dosage[0].route = $sct#26643006 "Oral route"

Instance: zmps-example-medication-amlodipine
InstanceOf: ZMPSMedicationStatement
Title: "Example medicine: amlodipine"
Description: "Amlodipine 10 mg daily."
Usage: #example
* status = #recorded
* medication.concept = $atc#C08CA01 "amlodipine"
* medication.concept.text = "Amlodipine 10 mg tablet"
* subject = Reference(zmps-example-patient)
* effectivePeriod.start = "2025-02-18"
* reason[0].reference = Reference(zmps-example-condition-hypertension)
* dosage[0].text = "10 mg by mouth once daily"

Instance: zmps-example-immunization-td
InstanceOf: ZMPSImmunization
Title: "Example immunisation: tetanus-diphtheria"
Description: "Td booster."
Usage: #example
* status = #completed
* vaccineCode = $atc#J07AM51 "tetanus toxoid, combinations with diphtheria toxoid"
* vaccineCode.text = "Td"
* patient = Reference(zmps-example-patient)
* occurrenceDateTime = "2024-03-05"
* protocolApplied[0].doseNumber = "3"

Instance: zmps-example-viral-load
InstanceOf: ZMPSObservationViralLoad
Title: "Example result: viral load suppressed"
Description: "HIV-1 viral load below the limit of detection."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>HIV-1 viral load, 2 October 2026: target not detected. <i>Restricted health information.</i></p></div>"
* meta.security[0] = $zm-class#restricted-health "Restricted health information"
* meta.security[1] = $v3-Confidentiality#R "restricted"
* status = #final
* category[laboratory] = $obs-category#laboratory
* subject = Reference(zmps-example-patient)
* performer[0] = Reference(zmps-example-org-rhc)
* effectiveDateTime = "2026-10-02"
* valueCodeableConcept = $sct#260415000 "Not detected"
* valueCodeableConcept.text = "Target not detected"

Instance: zmps-example-cd4
InstanceOf: ZMPSObservationCD4
Title: "Example result: CD4 count"
Description: "CD4 count."
Usage: #example
* text.status = #generated
* text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>CD4 count, 14 April 2026: 612 cells/µL. <i>Restricted health information.</i></p></div>"
* meta.security[0] = $zm-class#restricted-health "Restricted health information"
* status = #final
* category[laboratory] = $obs-category#laboratory
* subject = Reference(zmps-example-patient)
* performer[0] = Reference(zmps-example-org-rhc)
* effectiveDateTime = "2026-04-14"
* valueQuantity = 612 '/uL' "cells/µL"

Instance: zmps-example-bp
InstanceOf: http://hl7.org/fhir/StructureDefinition/bp
Title: "Example vital sign: blood pressure"
Description: "Blood pressure 168/104 mmHg."
Usage: #example
* status = #final
* category[VSCat] = $obs-category#vital-signs
* code = $loinc#85354-9 "Blood pressure panel with all children optional"
* subject = Reference(zmps-example-patient)
* performer[0] = Reference(zmps-example-org-rhc)
* effectiveDateTime = "2026-12-15T09:30:00+02:00"
* component[SystolicBP].code = $loinc#8480-6 "Systolic blood pressure"
* component[SystolicBP].valueQuantity = 168 'mm[Hg]' "mmHg"
* component[DiastolicBP].code = $loinc#8462-4 "Diastolic blood pressure"
* component[DiastolicBP].valueQuantity = 104 'mm[Hg]' "mmHg"

Instance: zmps-example-pregnancy
InstanceOf: ZMPSObservationPregnancyStatus
Title: "Example pregnancy status: not pregnant"
Description: "Not pregnant."
Usage: #example
* status = #final
* subject = Reference(zmps-example-patient)
* performer[0] = Reference(zmps-example-org-rhc)
* effectiveDateTime = "2026-12-15"
* valueCodeableConcept = $loinc#LA26683-5 "Not pregnant"

Instance: zmps-example-care-plan
InstanceOf: ZMPSCarePlan
Title: "Example care plan"
Description: "Follow-up plan for the referring clinic."
Usage: #example
* status = #active
* intent = #plan
* title = "Hypertension and ART follow-up"
* description = "Review blood pressure fortnightly at the referring facility. Continue ART; next viral load due April 2027."
* subject = Reference(zmps-example-patient)
* period.start = "2026-12-15"

Instance: zmps-example-referral
InstanceOf: ZMPSReferralRequest
Title: "Example referral"
Description: "Urgent referral for review of uncontrolled hypertension."
Usage: #example
* identifier[0].system = $sid-referral
* identifier[0].value = "EXAMPLE-REF-0001"
* status = #active
* intent = #order
* category[0] = $sct#3457005 "Patient referral"
* priority = #urgent
* code.concept = $sct#11429006 "Consultation"
* code.concept.text = "Medical outpatient review"
* subject = Reference(zmps-example-patient)
* authoredOn = "2026-12-15T10:05:00+02:00"
* requester = Reference(zmps-example-practitioner)
* performer[0] = Reference(zmps-example-org-dh)
* reason[0].reference = Reference(zmps-example-condition-hypertension)
* reason[1].concept.text = "BP above 160/100 despite amlodipine 10 mg for three months"

// --- The document ----------------------------------------------------------

Instance: zmps-example-composition
InstanceOf: ZMPSComposition
Title: "Example patient summary: Composition"
Description: "The Composition of the example referral summary."
Usage: #inline
* id = "zmps-example-composition"
* status = #final
* type = $loinc#60591-5 "Patient summary Document"
* subject = Reference(zmps-example-patient)
* date = "2026-12-15T10:10:00+02:00"
* author[0] = Reference(zmps-example-practitioner)
* title = "Patient summary: Natasha Mwale, 15 December 2026"
* meta.security[0] = $v3-Confidentiality#R "restricted"
* custodian = Reference(zmps-example-org-rhc)
* event[0].period.end = "2026-12-15"

* section[sectionProblems].title = "Active problems"
* section[sectionProblems].code = $loinc#11450-4 "Problem list - Reported"
* section[sectionProblems].text.status = #generated
* section[sectionProblems].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>HIV disease, on ART since September 2021</li><li>Hypertension, poorly controlled (since February 2025)</li></ul></div>"
* section[sectionProblems].entry[0] = Reference(zmps-example-condition-hiv)
* section[sectionProblems].entry[1] = Reference(zmps-example-condition-hypertension)

* section[sectionAllergies].title = "Allergies and intolerances"
* section[sectionAllergies].code = $loinc#48765-2 "Allergies and adverse reactions Document"
* section[sectionAllergies].text.status = #generated
* section[sectionAllergies].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>Cotrimoxazole: skin rash (high criticality)</li></ul></div>"
* section[sectionAllergies].entry[0] = Reference(zmps-example-allergy-cotrimoxazole)

* section[sectionMedications].title = "Current medicines"
* section[sectionMedications].code = $loinc#10160-0 "History of Medication use Narrative"
* section[sectionMedications].text.status = #generated
* section[sectionMedications].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>TLD, one tablet once daily (since September 2021)</li><li>Amlodipine 10 mg once daily (since February 2025)</li></ul></div>"
* section[sectionMedications].entry[0] = Reference(zmps-example-medication-art)
* section[sectionMedications].entry[1] = Reference(zmps-example-medication-amlodipine)

* section[sectionImmunizations].title = "Immunisations"
* section[sectionImmunizations].code = $loinc#11369-6 "History of Immunization note"
* section[sectionImmunizations].text.status = #generated
* section[sectionImmunizations].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>Td, dose 3, 5 March 2024</li></ul></div>"
* section[sectionImmunizations].entry[0] = Reference(zmps-example-immunization-td)

* section[sectionResults].title = "Recent results"
* section[sectionResults].code = $loinc#30954-2 "Relevant diagnostic tests/laboratory data note"
* section[sectionResults].text.status = #generated
* section[sectionResults].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>HIV-1 viral load: not detected (2 October 2026)</li><li>CD4: 612 cells/µL (14 April 2026)</li></ul></div>"
* section[sectionResults].entry[0] = Reference(zmps-example-viral-load)
* section[sectionResults].entry[1] = Reference(zmps-example-cd4)

* section[sectionVitalSigns].title = "Vital signs"
* section[sectionVitalSigns].code = $loinc#8716-3 "Vital signs note"
* section[sectionVitalSigns].text.status = #generated
* section[sectionVitalSigns].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>Blood pressure 168/104 mmHg (15 December 2026)</li></ul></div>"
* section[sectionVitalSigns].entry[0] = Reference(zmps-example-bp)

* section[sectionPastIllness].title = "Past illness"
* section[sectionPastIllness].code = $loinc#11348-0 "History of Past illness note"
* section[sectionPastIllness].text.status = #generated
* section[sectionPastIllness].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><ul><li>Pulmonary TB, January to July 2020, treatment completed</li></ul></div>"
* section[sectionPastIllness].entry[0] = Reference(zmps-example-condition-tb)

* section[sectionPregnancy].title = "Pregnancy"
* section[sectionPregnancy].code = $loinc#10162-6 "History of pregnancies Narrative"
* section[sectionPregnancy].text.status = #generated
* section[sectionPregnancy].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Not pregnant (15 December 2026)</p></div>"
* section[sectionPregnancy].entry[0] = Reference(zmps-example-pregnancy)

* section[sectionProcedures].title = "Procedures"
* section[sectionProcedures].code = $loinc#47519-4 "History of Procedures Document"
* section[sectionProcedures].text.status = #generated
* section[sectionProcedures].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>No procedures recorded.</p></div>"
* section[sectionProcedures].emptyReason = $list-empty-reason#nilknown "Nil Known"

* section[sectionPlanOfCare].title = "Plan of care"
* section[sectionPlanOfCare].code = $loinc#18776-5 "Plan of care note"
* section[sectionPlanOfCare].text.status = #generated
* section[sectionPlanOfCare].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p>Review blood pressure fortnightly. Continue ART; next viral load due April 2027.</p></div>"
* section[sectionPlanOfCare].entry[0] = Reference(zmps-example-care-plan)

* section[sectionReferral].title = "Reason for referral"
* section[sectionReferral].code = $loinc#42349-1 "Reason for referral (narrative)"
* section[sectionReferral].text.status = #generated
* section[sectionReferral].text.div = "<div xmlns=\"http://www.w3.org/1999/xhtml\"><p><b>Urgent</b> referral to Example District Hospital, medical outpatients: blood pressure above 160/100 despite amlodipine 10 mg for three months.</p></div>"
* section[sectionReferral].entry[0] = Reference(zmps-example-referral)

Instance: zmps-example-bundle
InstanceOf: ZMPSBundle
Title: "Example patient summary (referral)"
Description: "A complete synthetic Zambia Patient Summary sent with an urgent referral from a rural health centre to a district hospital."
Usage: #example
* identifier.system = $sid-document
* identifier.value = "EXAMPLE-PS-0001"
* type = #document
* timestamp = "2026-12-15T10:10:00+02:00"
* entry[0].fullUrl = "http://hapi.moh.gov.zm/fhir/Composition/zmps-example-composition"
* entry[0].resource = zmps-example-composition
* entry[1].fullUrl = "http://hapi.moh.gov.zm/fhir/Patient/zmps-example-patient"
* entry[1].resource = zmps-example-patient
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Organization/zmps-example-org-rhc"
* entry[=].resource = zmps-example-org-rhc
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Organization/zmps-example-org-dh"
* entry[=].resource = zmps-example-org-dh
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Practitioner/zmps-example-practitioner"
* entry[=].resource = zmps-example-practitioner
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Condition/zmps-example-condition-hiv"
* entry[=].resource = zmps-example-condition-hiv
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Condition/zmps-example-condition-hypertension"
* entry[=].resource = zmps-example-condition-hypertension
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Condition/zmps-example-condition-tb"
* entry[=].resource = zmps-example-condition-tb
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/AllergyIntolerance/zmps-example-allergy-cotrimoxazole"
* entry[=].resource = zmps-example-allergy-cotrimoxazole
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/MedicationStatement/zmps-example-medication-art"
* entry[=].resource = zmps-example-medication-art
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/MedicationStatement/zmps-example-medication-amlodipine"
* entry[=].resource = zmps-example-medication-amlodipine
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Immunization/zmps-example-immunization-td"
* entry[=].resource = zmps-example-immunization-td
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Observation/zmps-example-viral-load"
* entry[=].resource = zmps-example-viral-load
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Observation/zmps-example-cd4"
* entry[=].resource = zmps-example-cd4
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Observation/zmps-example-bp"
* entry[=].resource = zmps-example-bp
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/Observation/zmps-example-pregnancy"
* entry[=].resource = zmps-example-pregnancy
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/CarePlan/zmps-example-care-plan"
* entry[=].resource = zmps-example-care-plan
* entry[+].fullUrl = "http://hapi.moh.gov.zm/fhir/ServiceRequest/zmps-example-referral"
* entry[=].resource = zmps-example-referral
