import EuLawLean.Chemicals.AsbestosPollution

/-!
# Tests: Directive 87/217/EEC on pollution by asbestos

Concrete cases for the definitions (Art. 2), the air and water limit values and the
exemption (Arts. 4 and 5), the methods (Art. 6), the waste rules (Arts. 7 and 8), the national
provisions and the adaptation of the Annex (Arts. 9 and 10), the committee (Arts. 11 and 12),
the proposals (Art. 13), transposition (Art. 14) and addressees (Art. 15).
-/

namespace EuLaw.Chemicals.AsbestosPollution

open EuLaw.Time

/-! ## Art. 1: objective -/

#guard protects true true == true
#guard protects true false == false

/-! ## Art. 2: definitions -/

#guard isUse 100 true false == false
#guard isUse 101 true false == true
#guard isUse 101 false false == false
#guard isWorking false true == true
#guard isWorking true true == false

/-! ## Arts. 3 to 5: technology, air and water limits -/

#guard batNeoc true true == false
#guard batNeoc true false == true
#guard withinAirLimit 100 == true
#guard withinAirLimit 101 == false
#guard mayExempt 4999 500 == true
#guard mayExempt 5000 500 == false
#guard mayExempt 4999 501 == false
#guard withinAqueousLimit 30 == true
#guard withinAqueousLimit 31 == false

/-! ## Arts. 6 to 8: methods, demolition and waste -/

#guard methodValid false true == true
#guard regularMeasurements 0 == false
#guard workOrDemolitionOk false true == true
#guard workOrDemolitionOk true true == false
#guard transportOk false false == true
#guard transportOk true false == false
#guard landfillOk true false false == true
#guard landfillOk false false false == false

/-! ## Arts. 9 to 13: national provisions, Annex, committee, proposals -/

#guard atLeastAsStringent 50 == true
#guard atLeastAsStringent 100 == true
#guard atLeastAsStringent 101 == false
#guard adaptationAllowed 100 30 == true
#guard adaptationAllowed 100 31 == false
#guard committeeOperative { memberStateRepresentatives := true, commissionChair := true, rulesAdopted := true } == true
#guard proposalJustified false true == true
#guard proposalJustified false false == false

/-! ## Arts. 14 and 15: transposition and addressees -/

#guard (deadline true).toDays == (⟨1991, 6, 30⟩ : Date).toDays
#guard (deadline false).toDays == (⟨1988, 12, 31⟩ : Date).toDays
#guard addressed true == true
#guard addressed false == false

end EuLaw.Chemicals.AsbestosPollution
