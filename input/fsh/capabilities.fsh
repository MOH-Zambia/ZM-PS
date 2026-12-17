Instance: zm-ps-creator
InstanceOf: CapabilityStatement
Title: "ZM-PS Summary Creator"
Description: "What a system that generates Zambia Patient Summaries must support: the Patient/$summary operation returning a ZM-PS Bundle, and reading the resources it summarises."
Usage: #definition
* url = "http://hapi.moh.gov.zm/fhir/CapabilityStatement/zm-ps-creator"
* name = "ZMPSCreator"
* title = "ZM-PS Summary Creator"
* status = #draft
* experimental = true
* date = "2026-12-17"
* publisher = "Ministry of Health - Zambia"
* kind = #requirements
* fhirVersion = #5.0.0
* format[0] = #application/fhir+json
* implementationGuide = "http://hapi.moh.gov.zm/fhir/ImplementationGuide/zm-ps"
* rest[0].mode = #server
* rest[0].documentation = "A creator is a FHIR server for the patients it holds. It authenticates clients with OAuth 2.0 (SMART backend services) at the integration mediator."
* rest[0].security.description = "OAuth 2.0 / OpenID Connect or mutual TLS. See Security and privacy."
* rest[0].resource[0].type = #Patient
* rest[0].resource[0].supportedProfile = "http://hapi.moh.gov.zm/fhir/StructureDefinition/zm-ps-patient"
* rest[0].resource[0].interaction[0].code = #read
* rest[0].resource[0].interaction[1].code = #search-type
* rest[0].resource[0].searchParam[0].name = "identifier"
* rest[0].resource[0].searchParam[0].definition = "http://hl7.org/fhir/SearchParameter/Patient-identifier"
* rest[0].resource[0].searchParam[0].type = #token
* rest[0].resource[0].operation[0].name = "summary"
* rest[0].resource[0].operation[0].definition = "http://hapi.moh.gov.zm/fhir/OperationDefinition/zm-ps-summary"
* rest[0].resource[0].operation[0].documentation = "Returns a ZM-PS Bundle. SHALL support the profile parameter with the ZM-PS Bundle URL."
* rest[0].resource[0].operation[0].extension[0].url = "http://hl7.org/fhir/StructureDefinition/capabilitystatement-expectation"
* rest[0].resource[0].operation[0].extension[0].valueCode = #SHALL

Instance: zm-ps-consumer
InstanceOf: CapabilityStatement
Title: "ZM-PS Summary Consumer"
Description: "What a system that receives Zambia Patient Summaries must support: accepting a ZM-PS Bundle, or retrieving one with Patient/$summary."
Usage: #definition
* url = "http://hapi.moh.gov.zm/fhir/CapabilityStatement/zm-ps-consumer"
* name = "ZMPSConsumer"
* title = "ZM-PS Summary Consumer"
* status = #draft
* experimental = true
* date = "2026-12-17"
* publisher = "Ministry of Health - Zambia"
* kind = #requirements
* fhirVersion = #5.0.0
* format[0] = #application/fhir+json
* implementationGuide = "http://hapi.moh.gov.zm/fhir/ImplementationGuide/zm-ps"
* rest[0].mode = #client
* rest[0].documentation = "A consumer validates and displays ZM-PS documents, applies security labels before display, and doesn't import entries without clinician review."
* rest[0].resource[0].type = #Bundle
* rest[0].resource[0].supportedProfile = "http://hapi.moh.gov.zm/fhir/StructureDefinition/zm-ps-bundle"
* rest[0].resource[0].interaction[0].code = #read
* rest[0].resource[0].interaction[1].code = #create
* rest[0].resource[1].type = #Patient
* rest[0].resource[1].operation[0].name = "summary"
* rest[0].resource[1].operation[0].definition = "http://hapi.moh.gov.zm/fhir/OperationDefinition/zm-ps-summary"

Instance: zm-ps-summary
InstanceOf: OperationDefinition
Title: "Patient $summary (ZM-PS)"
Description: "Returns a Zambia Patient Summary for one patient, generated from the server's current record. It mirrors the IPS $summary operation; the FHIR R5 core package has no OperationDefinition for it."
Usage: #definition
* url = "http://hapi.moh.gov.zm/fhir/OperationDefinition/zm-ps-summary"
* name = "ZMPSSummary"
* title = "Patient $summary (ZM-PS)"
* status = #draft
* experimental = true
* kind = #operation
* date = "2026-12-17"
* publisher = "Ministry of Health - Zambia"
* code = #summary
* resource[0] = #Patient
* system = false
* type = false
* instance = true
* affectsState = false
* parameter[0].name = #profile
* parameter[0].use = #in
* parameter[0].min = 0
* parameter[0].max = "1"
* parameter[0].type = #canonical
* parameter[0].documentation = "The summary profile to conform to. Defaults to the ZM-PS Bundle."
* parameter[1].name = #return
* parameter[1].use = #out
* parameter[1].min = 1
* parameter[1].max = "1"
* parameter[1].type = #Bundle
* parameter[1].documentation = "A ZM-PS Bundle (type document)."
