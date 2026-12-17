// ===========================================================================
// ZM-PS value sets. They follow ZHIP section 7.2: ICD-10 for diagnoses,
// SNOMED CT where licensing allows, LOINC for laboratory tests and
// observations, the national medicines master (ZAMMSA SKU) with ATC, and UCUM.
// Bindings are preferred or extensible, not required, until the national
// terminology service publishes the programme value sets.
// ===========================================================================

ValueSet: ZMPSProblemsVS
Id: zm-ps-problems
Title: "ZM-PS Problems"
Description: "Codes for problems and diagnoses in a Zambia Patient Summary: ICD-10, which ZHIP section 7.2 keeps mandated for diagnoses, and SNOMED CT clinical findings where a system already codes in SNOMED CT."
* ^status = #draft
* ^experimental = true
* include codes from system $icd10
* include codes from system $sct where concept is-a #404684003 "Clinical finding"

ValueSet: ZMPSAllergySubstancesVS
Id: zm-ps-allergy-substances
Title: "ZM-PS Allergy and Intolerance Substances"
Description: "Substances and medicines that cause allergies or intolerances: SNOMED CT substances and pharmaceutical products, ATC classes, and products from the national medicines master."
* ^status = #draft
* ^experimental = true
* include codes from system $sct where concept is-a #105590001 "Substance"
* include codes from system $sct where concept is-a #373873005 "Pharmaceutical / biologic product"
* include codes from system $atc
* include codes from system $zammsa

ValueSet: ZMPSMedicationsVS
Id: zm-ps-medications
Title: "ZM-PS Medicines"
Description: "Medicines in a Zambia Patient Summary: products from the national medicines master (ZAMMSA SKU, as published in ZM-Core) and ATC codes. ZHIP section 7.2 names the national master as the source, mapped to ATC."
* ^status = #draft
* ^experimental = true
* include codes from system $zammsa
* include codes from system $atc

ValueSet: ZMPSVaccinesVS
Id: zm-ps-vaccines
Title: "ZM-PS Vaccines"
Description: "Vaccines given under the Zambia Expanded Programme on Immunisation and other campaigns: ATC vaccine codes and SNOMED CT vaccine products."
* ^status = #draft
* ^experimental = true
* include codes from system $atc
* include codes from system $sct where concept is-a #787859002 "Vaccine product"

ValueSet: ZMPSLaboratoryResultsVS
Id: zm-ps-laboratory-results
Title: "ZM-PS Laboratory Tests"
Description: "LOINC codes for laboratory tests. ZHIP section 7.2 requires the national laboratory catalogue to be mapped to LOINC; local codes may be sent alongside the LOINC code."
* ^status = #draft
* ^experimental = true
* include codes from system $loinc

ValueSet: ZMPSProceduresVS
Id: zm-ps-procedures
Title: "ZM-PS Procedures"
Description: "SNOMED CT procedures."
* ^status = #draft
* ^experimental = true
* include codes from system $sct where concept is-a #71388002 "Procedure"

ValueSet: ZMPSMedicalDevicesVS
Id: zm-ps-medical-devices
Title: "ZM-PS Medical Devices"
Description: "SNOMED CT devices, for implants and devices a patient uses."
* ^status = #draft
* ^experimental = true
* include codes from system $sct where concept is-a #49062001 "Device"

ValueSet: ZMPSPregnancyStatusVS
Id: zm-ps-pregnancy-status
Title: "ZM-PS Pregnancy Status"
Description: "LOINC answers for pregnancy status (LOINC 82810-3)."
* ^status = #draft
* ^experimental = true
* $loinc#LA15173-0 "Pregnant"
* $loinc#LA26683-5 "Not pregnant"
* $loinc#LA4489-6 "Unknown"

ValueSet: ZMPSTobaccoUseVS
Id: zm-ps-tobacco-use
Title: "ZM-PS Tobacco Use"
Description: "LOINC answers for tobacco smoking status (LOINC 72166-2)."
* ^status = #draft
* ^experimental = true
* $loinc#LA18976-3 "Current every day smoker"
* $loinc#LA18977-1 "Current some day smoker"
* $loinc#LA15920-4 "Former smoker"
* $loinc#LA18978-9 "Never smoker"

ValueSet: ZMPSSectionEmptyReasonVS
Id: zm-ps-section-empty-reason
Title: "ZM-PS Section Empty Reason"
Description: "Why a section has no entries. 'nilknown' records a positive statement that the patient has none (for example no known allergies); the other codes record that the information is missing."
* ^status = #draft
* ^experimental = true
* $list-empty-reason#nilknown "Nil Known"
* $list-empty-reason#notasked "Not Asked"
* $list-empty-reason#withheld "Information Withheld"
* $list-empty-reason#unavailable "Unavailable"
