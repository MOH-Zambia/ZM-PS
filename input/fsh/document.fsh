// ===========================================================================
// The document: a Bundle of type document whose first entry is the
// Composition. Modelled on the IPS Bundle and Composition, for FHIR R5.
// ===========================================================================

Profile: ZMPSBundle
Parent: Bundle
Id: zm-ps-bundle
Title: "ZM-PS Bundle"
Description: "A Zambia Patient Summary document: a Bundle of type document holding the Composition, the Patient and every resource the sections refer to."
* ^experimental = true
* obeys zmps-bundle-1
* identifier 1..1 MS
* identifier.system 1..1 MS
* identifier.value 1..1 MS
* identifier ^short = "Persistent identifier of this summary, assigned by the system that generated it"
* type = #document
* timestamp 1..1 MS
* timestamp ^short = "When the document was assembled"
* entry 2..* MS
* entry.fullUrl 1..1 MS
* entry.resource 1..1 MS
* entry.search 0..0
* entry.request 0..0
* entry.response 0..0
* entry ^slicing.discriminator.type = #type
* entry ^slicing.discriminator.path = "resource"
* entry ^slicing.ordered = false
* entry ^slicing.rules = #open
* entry ^slicing.description = "The Composition and the Patient are required; every other resource the sections refer to is also included."
* entry contains composition 1..1 MS and patient 1..1 MS
* entry[composition].resource only ZMPSComposition
* entry[patient].resource only ZMPSPatient

Profile: ZMPSComposition
Parent: Composition
Id: zm-ps-composition
Title: "ZM-PS Composition"
Description: "The table of contents of a Zambia Patient Summary: who it is about, who wrote it, and its sections. Problems, allergies and medicines are required; the other sections are included when the source system holds the data."
* ^experimental = true
* identifier MS
* status MS
* type = $loinc#60591-5 "Patient summary Document"
* subject 1..1 MS
* subject only Reference(ZMPSPatient)
* encounter only Reference(ZMCoreEncounter)
* date MS
* author 1..* MS
* author only Reference(ZMCorePractitioner or ZMCorePractitionerRole or ZMCoreOrganization or Device)
* title MS
* title ^short = "Usually 'Patient summary', with the patient's name and date"
* attester MS
* attester.mode MS
* attester.party MS
* attester.party only Reference(ZMCorePractitioner or ZMCorePractitionerRole or ZMCoreOrganization)
* custodian 1..1 MS
* custodian only Reference(ZMCoreOrganization)
* custodian ^short = "Facility or organisation accountable for the summary"
* event MS
* event.period MS
* event ^short = "The period of care the summary covers"
* section 1..* MS
* section ^slicing.discriminator.type = #value
* section ^slicing.discriminator.path = "code"
* section ^slicing.ordered = false
* section ^slicing.rules = #open
* section contains
    sectionProblems 1..1 MS and
    sectionAllergies 1..1 MS and
    sectionMedications 1..1 MS and
    sectionImmunizations 0..1 MS and
    sectionResults 0..1 MS and
    sectionProcedures 0..1 MS and
    sectionMedicalDevices 0..1 MS and
    sectionVitalSigns 0..1 MS and
    sectionPastIllness 0..1 MS and
    sectionPregnancy 0..1 MS and
    sectionSocialHistory 0..1 MS and
    sectionPlanOfCare 0..1 MS and
    sectionAlerts 0..1 MS and
    sectionReferral 0..1 MS

* insert SectionRules(sectionProblems, 11450-4, Problem list - Reported)
* section[sectionProblems] ^short = "Current problems and diagnoses (required)"
* section[sectionProblems].entry only Reference(ZMPSCondition)

* insert SectionRules(sectionAllergies, 48765-2, Allergies and adverse reactions Document)
* section[sectionAllergies] ^short = "Allergies and intolerances (required)"
* section[sectionAllergies].entry only Reference(ZMPSAllergyIntolerance)

* insert SectionRules(sectionMedications, 10160-0, History of Medication use Narrative)
* section[sectionMedications] ^short = "Current and recent medicines (required)"
* section[sectionMedications].entry only Reference(ZMPSMedicationStatement or ZMPSMedicationRequest)

* insert SectionRules(sectionImmunizations, 11369-6, History of Immunization note)
* section[sectionImmunizations] ^short = "Immunisations"
* section[sectionImmunizations].entry only Reference(ZMPSImmunization)

* insert SectionRules(sectionResults, 30954-2, Relevant diagnostic tests/laboratory data note)
* section[sectionResults] ^short = "Recent laboratory results, such as viral load and CD4"
* section[sectionResults].entry only Reference(ZMPSObservationResultLaboratory or ZMPSDiagnosticReport)

* insert SectionRules(sectionProcedures, 47519-4, History of Procedures Document)
* section[sectionProcedures] ^short = "Past procedures"
* section[sectionProcedures].entry only Reference(ZMPSProcedure)

* insert SectionRules(sectionMedicalDevices, 46264-8, History of medical device use)
* section[sectionMedicalDevices] ^short = "Implants and devices"
* section[sectionMedicalDevices].entry only Reference(ZMPSDeviceUsage)

* insert SectionRules(sectionVitalSigns, 8716-3, Vital signs note)
* section[sectionVitalSigns] ^short = "Recent vital signs"
* section[sectionVitalSigns].entry only Reference($vitalsigns)

* insert SectionRules(sectionPastIllness, 11348-0, History of Past illness note)
* section[sectionPastIllness] ^short = "Resolved problems, such as completed TB treatment"
* section[sectionPastIllness].entry only Reference(ZMPSCondition)

* insert SectionRules(sectionPregnancy, 10162-6, History of pregnancies Narrative)
* section[sectionPregnancy] ^short = "Current pregnancy status and expected delivery date"
* section[sectionPregnancy].entry only Reference(ZMPSObservationPregnancyStatus or ZMPSObservationPregnancyEdd)

* insert SectionRules(sectionSocialHistory, 29762-2, Social history note)
* section[sectionSocialHistory] ^short = "Tobacco and alcohol use"
* section[sectionSocialHistory].entry only Reference(ZMPSObservationTobaccoUse or ZMPSObservationAlcoholUse)

* insert SectionRules(sectionPlanOfCare, 18776-5, Plan of care note)
* section[sectionPlanOfCare] ^short = "Care plan and follow-up instructions"
* section[sectionPlanOfCare].entry only Reference(ZMPSCarePlan)

* insert SectionRules(sectionAlerts, 104605-1, Alert)
* section[sectionAlerts] ^short = "Alerts the receiving clinician must see"
* section[sectionAlerts].entry only Reference(ZMPSFlag)

* section[sectionReferral] obeys zmps-section-1
* section[sectionReferral].title 1..1 MS
* section[sectionReferral].code 1..1 MS
* section[sectionReferral].code = $loinc#42349-1 "Reason for referral (narrative)"
* section[sectionReferral].text 1..1 MS
* section[sectionReferral].entry MS
* section[sectionReferral].emptyReason MS
* section[sectionReferral].emptyReason from ZMPSSectionEmptyReasonVS (preferred)
* section[sectionReferral].section 0..0
* section[sectionReferral] ^short = "Reason, urgency and destination of the referral (ZHIP-UC-03)"
* section[sectionReferral].entry only Reference(ZMPSReferralRequest)
