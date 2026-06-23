Instance: PHCoreServerCapabilityStatement
InstanceOf: CapabilityStatement
Title: "PH Core Server Capability Statement"
Description: "Defines the expected capabilities of a PH Core FHIR server conforming to the core Philippine health profiles."
Usage: #definition
* id = "ph-core-server"
* url = "https://fhir.doh.gov.ph/phcore/CapabilityStatement/ph-core-server"
* name = "PHCoreServerCapabilityStatement"
* title = "PH Core Server Capability Statement"
* status = #draft
* experimental = false
* date = "2025-01-01"
* publisher = "UP Manila National TeleHealth Center"
* description = "Defines the expected capabilities of a PH Core FHIR server. A conformant PH Core Server SHALL implement all required capabilities and SHOULD implement all recommended capabilities."
* kind = #requirements
* fhirVersion = #4.0.1
* format[+] = #json
* format[+] = #xml

* rest[+].mode = #server
* rest[=].documentation = "PH Core Server REST capabilities. Conformance verbs (SHALL, SHOULD, MAY) apply to each listed interaction and search parameter."

// ============================================================
// Patient
// ============================================================
* rest[=].resource[+].type = #Patient
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-patient"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "identifier"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Patient-identifier"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "name"
* rest[=].resource[=].searchParam[=].type = #string
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Patient-name"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "birthdate"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/individual-birthdate"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "gender"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/individual-gender"

// ============================================================
// Organization
// ============================================================
* rest[=].resource[+].type = #Organization
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-organization"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "identifier"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Organization-identifier"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "name"
* rest[=].resource[=].searchParam[=].type = #string
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Organization-name"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #MAY
* rest[=].resource[=].searchParam[=].name = "active"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Organization-active"

// ============================================================
// Practitioner
// ============================================================
* rest[=].resource[+].type = #Practitioner
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitioner"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "identifier"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Practitioner-identifier"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "name"
* rest[=].resource[=].searchParam[=].type = #string
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Practitioner-name"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #MAY
* rest[=].resource[=].searchParam[=].name = "active"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Practitioner-active"

// ============================================================
// PractitionerRole
// ============================================================
* rest[=].resource[+].type = #PractitionerRole
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-practitionerrole"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "practitioner"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/PractitionerRole-practitioner"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "organization"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/PractitionerRole-organization"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #MAY
* rest[=].resource[=].searchParam[=].name = "specialty"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/PractitionerRole-specialty"

// ============================================================
// Condition
// ============================================================
* rest[=].resource[+].type = #Condition
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-condition"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "encounter"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Condition-encounter"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "code"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-code"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "clinical-status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Condition-clinical-status"

// ============================================================
// Encounter
// ============================================================
* rest[=].resource[+].type = #Encounter
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-encounter"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Encounter-status"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "class"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Encounter-class"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "date"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-date"

// ============================================================
// Observation
// ============================================================
* rest[=].resource[+].type = #Observation
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-observation"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "encounter"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "code"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-code"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "category"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Observation-category"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "date"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-date"

// ============================================================
// ServiceRequest
// ============================================================
* rest[=].resource[+].type = #ServiceRequest
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-serviceRequest"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/ServiceRequest-status"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "encounter"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "code"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-code"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "category"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/ServiceRequest-category"

// ============================================================
// Task
// ============================================================
* rest[=].resource[+].type = #Task
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-task"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Task-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Task-status"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "focus"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Task-focus"

// ============================================================
// Provenance
// ============================================================
* rest[=].resource[+].type = #Provenance
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-provenance"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Provenance-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "target"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Provenance-target"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "recorded"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Provenance-recorded"

// ============================================================
// Procedure
// ============================================================
* rest[=].resource[+].type = #Procedure
* rest[=].resource[=].profile = "https://fhir.doh.gov.ph/phcore/StructureDefinition/ph-core-procedure"

* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #read
* rest[=].resource[=].interaction[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].interaction[=].code = #search-type

* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "_id"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Resource-id"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHALL
* rest[=].resource[=].searchParam[=].name = "patient"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-patient"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "status"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/Procedure-status"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "encounter"
* rest[=].resource[=].searchParam[=].type = #reference
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "code"
* rest[=].resource[=].searchParam[=].type = #token
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-code"
* rest[=].resource[=].searchParam[+].extension[$exp].valueCode = #SHOULD
* rest[=].resource[=].searchParam[=].name = "date"
* rest[=].resource[=].searchParam[=].type = #date
* rest[=].resource[=].searchParam[=].definition = "http://hl7.org/fhir/SearchParameter/clinical-date"
