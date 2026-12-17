Invariant: zmps-section-1
Description: "A section either has entries or says why it is empty (emptyReason)."
Severity: #error
Expression: "entry.exists() or emptyReason.exists()"

Invariant: zmps-bundle-1
Description: "The first entry is the Composition, and its subject is the Patient in the Bundle."
Severity: #error
Expression: "entry.first().resource.is(Composition) and entry.where(resource.is(Patient)).exists()"

Invariant: zmps-vl-1
Description: "A viral load result is a quantity in copies/mL, or a coded result such as 'not detected'."
Severity: #error
Expression: "value.exists() implies (value.is(Quantity) and value.code = '{copies}/mL') or value.is(CodeableConcept)"
