// ===========================================================================
// Clinical profiles. Each derives from its ZM-Core parent where ZM-Core's
// constraints fit a summary. Procedure and DiagnosticReport derive from the
// base resources: ZM-Core requires a performer (and, for DiagnosticReport,
// basedOn and issued), which historical entries in a summary often lack.
// ===========================================================================

Profile: ZMPSPatient
Parent: ZMCorePatient
Id: zm-ps-patient
Title: "ZM-PS Patient"
Description: "The patient a Zambia Patient Summary is about. Adds to ZM-Core Patient what a receiving clinician needs to be sure of identity: date of birth and sex."
* ^experimental = true
* identifier ^short = "At least one national or programme identifier (NRC, NUPN, ART number, SmartCare id, ZCR id)"
* birthDate 1..1 MS
* birthDate ^short = "Date of birth; a partial date (year or year-month) is allowed when the full date is unknown"
* gender 1..1 MS
* generalPractitioner MS
* generalPractitioner only Reference(ZMCorePractitioner or ZMCorePractitionerRole or ZMCoreOrganization)
* generalPractitioner ^short = "Facility or clinician responsible for ongoing care"
* communication MS
* communication.language MS

Profile: ZMPSCondition
Parent: ZMCoreCondition
Id: zm-ps-condition
Title: "ZM-PS Condition"
Description: "A problem or diagnosis in a Zambia Patient Summary. Coded in ICD-10 (ZHIP section 7.2) or SNOMED CT."
* ^experimental = true
* insert SubjectIsPatient
* clinicalStatus MS
* verificationStatus MS
* category MS
* severity MS
* code from ZMPSProblemsVS (preferred)
* code.text MS
* onset[x] MS
* abatement[x] MS
* recordedDate MS

Profile: ZMPSAllergyIntolerance
Parent: ZMCoreAllergyIntolerance
Id: zm-ps-allergy-intolerance
Title: "ZM-PS Allergy Intolerance"
Description: "An allergy or intolerance. Record 'no known allergies' with the section's emptyReason 'nilknown', not with a placeholder AllergyIntolerance."
* ^experimental = true
* patient only Reference(ZMPSPatient)
* verificationStatus MS
* type MS
* category MS
* criticality MS
* code from ZMPSAllergySubstancesVS (preferred)
* code.text MS
* onset[x] MS
* reaction MS
* reaction.substance MS
* reaction.manifestation MS
* reaction.severity MS

Profile: ZMPSMedicationStatement
Parent: MedicationStatement
Id: zm-ps-medication-statement
Title: "ZM-PS Medication Statement"
Description: "A medicine the patient is taking or has recently taken, such as an ART regimen or TB treatment. ZM-Core has no MedicationStatement profile, so this derives from the base resource."
* ^experimental = true
* status MS
* category MS
* medication MS
* medication.concept MS
* medication from ZMPSMedicationsVS (preferred)
* medication.concept.text MS
* medication only CodeableReference(ZMCoreMedication)
* insert SubjectIsPatient
* effective[x] MS
* effective[x] ^short = "When the medicine was taken; a period with no end means current"
* dateAsserted MS
* informationSource MS
* reason MS
* dosage MS
* dosage.text MS
* dosage.timing MS
* dosage.route MS
* dosage.doseAndRate MS
* adherence MS

Profile: ZMPSMedicationRequest
Parent: ZMCoreMedicationRequest
Id: zm-ps-medication-request
Title: "ZM-PS Medication Request"
Description: "A current prescription. Use it when the source system only holds prescriptions; prefer ZM-PS Medication Statement when it knows what the patient actually takes."
* ^experimental = true
* subject only Reference(ZMPSPatient)
* status MS
* intent MS
* medication.concept MS
* medication from ZMPSMedicationsVS (preferred)
* authoredOn MS
* dosageInstruction MS
* dosageInstruction.text MS
* dispenseRequest MS

Profile: ZMPSImmunization
Parent: ZMCoreImmunization
Id: zm-ps-immunization
Title: "ZM-PS Immunization"
Description: "A vaccine given to the patient, from the child health card, SmartCare or the immunisation registry."
* ^experimental = true
* patient only Reference(ZMPSPatient)
* status MS
* vaccineCode MS
* vaccineCode from ZMPSVaccinesVS (preferred)
* vaccineCode.text MS
* occurrence[x] MS
* lotNumber MS
* performer MS
* protocolApplied MS
* protocolApplied.targetDisease MS
* protocolApplied.doseNumber MS

Profile: ZMPSObservationResultLaboratory
Parent: ZMCoreObservation
Id: zm-ps-observation-result-laboratory
Title: "ZM-PS Laboratory Result"
Description: "A laboratory result. Coded in LOINC; the local laboratory code may be sent as a second coding."
* ^experimental = true
* status MS
* category 1..* MS
* category ^slicing.discriminator.type = #value
* category ^slicing.discriminator.path = "$this"
* category ^slicing.rules = #open
* category contains laboratory 1..1 MS
* category[laboratory] = $obs-category#laboratory
* code from ZMPSLaboratoryResultsVS (extensible)
* insert SubjectIsPatient
* effective[x] 1..1 MS
* value[x] MS
* dataAbsentReason MS
* interpretation MS
* referenceRange MS
* performer MS
* specimen MS

Profile: ZMPSObservationViralLoad
Parent: ZMPSObservationResultLaboratory
Id: zm-ps-observation-viral-load
Title: "ZM-PS HIV Viral Load"
Description: "The most recent HIV-1 viral load, which a receiving ART clinic needs to continue care. Carries restricted-health security labelling (see Security and privacy)."
* ^experimental = true
* obeys zmps-vl-1
* code = $loinc#20447-9 "HIV 1 RNA [#/volume] (viral load) in Serum or Plasma by NAA with probe detection"
* value[x] only Quantity or CodeableConcept
* valueQuantity.system = $ucum
* valueQuantity.code = #{copies}/mL

Profile: ZMPSObservationCD4
Parent: ZMPSObservationResultLaboratory
Id: zm-ps-observation-cd4
Title: "ZM-PS CD4 Count"
Description: "The most recent CD4 count."
* ^experimental = true
* code = $loinc#24467-3 "CD3+CD4+ (T4 helper) cells [#/volume] in Blood"
* value[x] only Quantity
* valueQuantity.system = $ucum
* valueQuantity.code = #/uL

Profile: ZMPSDiagnosticReport
Parent: DiagnosticReport
Id: zm-ps-diagnostic-report
Title: "ZM-PS Diagnostic Report"
Description: "A laboratory or imaging report that groups results."
* ^experimental = true
* status MS
* category MS
* code MS
* insert SubjectIsPatient
* effective[x] MS
* performer MS
* performer only Reference(ZMCorePractitioner or ZMCorePractitionerRole or ZMCoreOrganization)
* result MS
* result only Reference(ZMPSObservationResultLaboratory)
* conclusion MS

Profile: ZMPSProcedure
Parent: Procedure
Id: zm-ps-procedure
Title: "ZM-PS Procedure"
Description: "A past procedure, such as a caesarean section or a voluntary medical male circumcision."
* ^experimental = true
* status MS
* code 1..1 MS
* code from ZMPSProceduresVS (preferred)
* code.text MS
* insert SubjectIsPatient
* occurrence[x] 1..1 MS
* performer MS
* bodySite MS

Profile: ZMPSDeviceUsage
Parent: DeviceUsage
Id: zm-ps-device-usage
Title: "ZM-PS Device Usage"
Description: "An implant or device the patient uses, such as a contraceptive implant or a pacemaker."
* ^experimental = true
* status MS
* patient MS
* patient only Reference(ZMPSPatient)
* timing[x] MS
* device MS
* device from ZMPSMedicalDevicesVS (preferred)

Profile: ZMPSObservationPregnancyStatus
Parent: ZMCoreObservation
Id: zm-ps-observation-pregnancy-status
Title: "ZM-PS Pregnancy Status"
Description: "Whether the patient is pregnant. Needed for prescribing and for PMTCT follow-up."
* ^experimental = true
* status MS
* code = $loinc#82810-3 "Pregnancy status"
* insert SubjectIsPatient
* effective[x] 1..1 MS
* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from ZMPSPregnancyStatusVS (extensible)
* hasMember MS
* hasMember only Reference(ZMPSObservationPregnancyEdd)

Profile: ZMPSObservationPregnancyEdd
Parent: ZMCoreObservation
Id: zm-ps-observation-pregnancy-edd
Title: "ZM-PS Expected Delivery Date"
Description: "The expected date of delivery."
* ^experimental = true
* status MS
* code = $loinc#11778-8 "Delivery date Estimated"
* insert SubjectIsPatient
* value[x] 1..1 MS
* value[x] only dateTime

Profile: ZMPSObservationTobaccoUse
Parent: ZMCoreObservation
Id: zm-ps-observation-tobacco-use
Title: "ZM-PS Tobacco Use"
Description: "Tobacco smoking status."
* ^experimental = true
* status MS
* code = $loinc#72166-2 "Tobacco smoking status"
* insert SubjectIsPatient
* effective[x] MS
* value[x] 1..1 MS
* value[x] only CodeableConcept
* valueCodeableConcept from ZMPSTobaccoUseVS (extensible)

Profile: ZMPSObservationAlcoholUse
Parent: ZMCoreObservation
Id: zm-ps-observation-alcohol-use
Title: "ZM-PS Alcohol Use"
Description: "Alcohol intake in standard drinks per day."
* ^experimental = true
* status MS
* code = $loinc#74013-4 "Alcoholic drinks per day"
* insert SubjectIsPatient
* effective[x] MS
* value[x] 1..1 MS
* value[x] only Quantity
* valueQuantity.system = $ucum
* valueQuantity.code = #{drinks}/d

Profile: ZMPSCarePlan
Parent: ZMCoreCarePlan
Id: zm-ps-care-plan
Title: "ZM-PS Care Plan"
Description: "The plan of care and follow-up instructions, including the counter-referral instructions that close the loop in ZHIP-UC-03."
* ^experimental = true
* subject only Reference(ZMPSPatient)
* status MS
* intent MS
* title MS
* description MS
* period MS
* activity MS
* activity.plannedActivityReference MS

Profile: ZMPSFlag
Parent: Flag
Id: zm-ps-flag
Title: "ZM-PS Alert"
Description: "An alert the receiving clinician must see, such as a clinical risk or a safeguarding concern. Do not use it to restate an allergy: allergies belong in the allergies section."
* ^experimental = true
* status MS
* category MS
* code MS
* code.text MS
* insert SubjectIsPatient
* period MS
* author MS

Profile: ZMPSReferralRequest
Parent: ZMCoreServiceRequest
Id: zm-ps-referral-request
Title: "ZM-PS Referral Request"
Description: "The referral a patient summary travels with (ZHIP profile 5): reason, urgency, destination and requester. The destination is a facility from the facility registry, never free text."
* ^experimental = true
* identifier ^short = "Referral number, unique within the issuing system"
* status MS
* intent = #order
* category = $sct#3457005 "Patient referral"
* priority 1..1 MS
* priority ^short = "Urgency: routine | urgent | asap | stat"
* code MS
* code ^short = "The service the patient is referred for"
* subject only Reference(ZMPSPatient)
* authoredOn 1..1 MS
* requester MS
* performer 1..* MS
* performer ^short = "Receiving facility (Organization from the facility registry) or service"
* reason 1..* MS
* reason ^short = "Reason for referral, coded or as text"
* supportingInfo MS
* supportingInfo ^short = "The patient summary Bundle, when the referral is sent on its own"
