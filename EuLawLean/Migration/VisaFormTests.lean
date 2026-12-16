import EuLawLean.Migration.VisaForm

/-!
# Regulation (EC) No 333/2002 (forms for affixing a visa): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 8, 9), scope and recognition
(Arts. 1, 5), the form and machine-readable data (Arts. 1(2), 4), specifications, printing
bodies and committee (Arts. 2, 3, 6), holders' rights (Art. 4) and other uses (Art. 7).
-/

namespace EuLaw.Migration.VisaForm.Tests

open EuLaw.Time EuLaw.Migration.VisaForm

/-! ## Dates (Arts. 8 and 9) -/

#guard entryIntoForce == ⟨2002, 2, 23⟩

-- Art. 2(a) measures adopted on 3 June 2002 (hypothetical date): deadline 3 June 2004.
#guard uniformDeadline ⟨2002, 6, 3⟩ == ⟨2004, 6, 3⟩
#guard !uniformMandatory (some ⟨2002, 6, 3⟩) ⟨2004, 6, 3⟩
#guard uniformMandatory (some ⟨2002, 6, 3⟩) ⟨2004, 6, 4⟩
-- Measures adopted on 29 February 2004: the deadline falls on 28 February 2006.
#guard uniformDeadline ⟨2004, 2, 29⟩ == ⟨2006, 2, 28⟩
-- No measures adopted yet: no obligation, even years later.
#guard !uniformMandatory none ⟨2010, 1, 1⟩

-- A form in the old national format issued in 2003 stays valid by default.
#guard earlierAuthorisationValid false
-- The Member State decided to withdraw the old forms.
#guard !earlierAuthorisationValid true

/-! ## Scope and recognition (Arts. 1 and 5) -/

-- France does not recognise a passport issued by an unrecognised territorial authority.
#guard carrier false == .form
-- Germany recognises an ordinary national passport: the visa goes in the passport.
#guard carrier true == .travelDocument

/-- Art. 5: a document recognised by Spain but not by Greece. -/
def recognises : Recognition := fun s => s == "ES"
#guard carrierFor recognises "ES" == .travelDocument
#guard carrierFor recognises "EL" == .form

-- A father travelling with two children.
#guard sheets { separateSheets := true } 2 == 3
#guard sheets {} 2 == 1
#guard sheets { separateSheets := true } 0 == 1

/-! ## The form (Arts. 1(2) and 4, second paragraph) -/

-- Machine-readable surname that also appears in the travel document.
#guard mrzAllowed ⟨false, true⟩
-- A machine-readable fingerprint template, in neither the Annex nor the travel document.
#guard !mrzAllowed ⟨false, false⟩

#guard formCompliant { matchesAnnex := true, mrz := [⟨true, false⟩, ⟨false, true⟩] }
#guard !formCompliant { matchesAnnex := true, mrz := [⟨true, false⟩, ⟨false, false⟩] }
-- A national form not following the Annex model.
#guard !formCompliant { matchesAnnex := false }

/-! ## Specifications, printing bodies and committee (Arts. 2, 3 and 6) -/

#guard art2Procedure == (6, 2)
#guard committeePeriodMonths == 2

#guard mayAccessSpecs .printingBody && mayAccessSpecs .authorisedByCommission &&
  mayAccessSpecs .authorisedByMemberState
-- A journalist asks for the security features.
#guard !mayAccessSpecs .other

/-- Art. 3: Belgium and Luxembourg share one printing body; the Netherlands has its own. -/
def bodies : List Designation :=
  [⟨"BE", "Printer A", true⟩, ⟨"LU", "Printer A", true⟩, ⟨"NL", "Printer B", true⟩]
#guard designationsOk ["BE", "LU", "NL"] bodies
-- Two bodies designated by the Netherlands: not allowed.
#guard !designationsOk ["NL"] [⟨"NL", "Printer B", true⟩, ⟨"NL", "Printer C", true⟩]
-- The Netherlands changes body and informs the others.
#guard designationsOk ["BE", "LU", "NL"] (changeBody bodies "NL" "Printer C" true)
#guard (changeBody bodies "NL" "Printer C" true).length == 3
-- The change was not communicated.
#guard !designationsOk ["BE", "LU", "NL"] (changeBody bodies "NL" "Printer C" false)

/-! ## Holders' rights (Art. 4, first paragraph) -/

#guard holderEntitled .verify false
-- A misspelt name: correction appropriate.
#guard holderEntitled .correct true
#guard !holderEntitled .delete false

/-! ## Other uses (Art. 7) -/

#guard useLawful .art1 false
-- The format reused for a laissez-passer with a distinct colour and heading.
#guard useLawful .other true
#guard !useLawful .other false

end EuLaw.Migration.VisaForm.Tests
