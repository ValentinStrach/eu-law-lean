import EuLawLean.Citizenship.ConsularProtection

/-!
# Directive (EU) 2015/637 and Directive (EU) 2019/997: tests

Realistic situations in an invented third country. Member States are numbered: 1 France,
2 Germany, 3 Estonia, 4 Malta, 5 Ireland, 6 Italy. Amounts are in cents.
-/

namespace EuLaw.Citizenship.ConsularProtectionTests

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Citizenship.ConsularProtection

/-- The posts in the capital: a French embassy, a German embassy, an Estonian honorary consul,
    a Maltese embassy closed after an attack, and an Italian consulate in a region cut off by
    fighting (recital 8: the citizen cannot reach it safely). -/
def posts : List Post :=
  [ { state := 1, kind := .embassy },
    { state := 2, kind := .embassy },
    { state := 3, kind := .honoraryConsul },
    { state := 4, kind := .embassy, effective := false },
    { state := 6, kind := .consulate, accessible := false } ]

/-! ## Arts. 4 and 6 -/

-- France and Germany are represented.
#guard represented posts 1
#guard represented posts 2
-- Estonia has only an honorary consul: not represented (Art. 6, first limb).
#guard !represented posts 3
-- Malta's embassy cannot act in the case: not represented (Art. 6, second limb).
#guard !represented posts 4
-- Ireland has no post at all.
#guard !represented posts 5
-- Italy's consulate is out of safe reach (recital 8).
#guard !represented posts 6
-- An Estonian tourist is unrepresented; a French one is not.
#guard unrepresented posts ⟨[3]⟩
#guard !unrepresented posts ⟨[1]⟩
-- Recital 8: an Irish-French dual national is represented (through France); an Irish-Maltese
-- dual national is unrepresented.
#guard !unrepresented posts ⟨[5, 1]⟩
#guard unrepresented posts ⟨[5, 4]⟩
-- A person with no Member State nationality is not a Union citizen.
#guard !unrepresented posts ⟨[]⟩
-- If the Estonian honorary consul were joined by a permanent Estonian consulate, Estonia would be
-- represented.
#guard represented ({ state := 3, kind := .consulate } :: posts) 3

/-! ## Arts. 2(2) and 7(1) -/

/-- Only Germany applies the Directive to its honorary consuls. -/
def optIn (ms : Nat) : Bool := ms == 2

-- The Estonian tourist may approach the French or German embassy.
#guard canApproach posts optIn ⟨[3]⟩ { state := 1, kind := .embassy }
#guard canApproach posts optIn ⟨[3]⟩ { state := 2, kind := .embassy }
-- A German honorary consul in another city can be approached; a French one cannot be required to
-- act (France has not opted in).
#guard canApproach posts optIn ⟨[3]⟩ { state := 2, kind := .honoraryConsul }
#guard !canApproach posts optIn ⟨[3]⟩ { state := 1, kind := .honoraryConsul }
-- A French citizen cannot claim protection under the Directive (represented).
#guard !canApproach posts optIn ⟨[1]⟩ { state := 2, kind := .embassy }

/-! ## Arts. 3 and 7(3) -/

-- Practical arrangement: Germany is competent for Estonians, the request was made at the French
-- embassy. Not urgent: redirected to Germany. Urgent (hospitalised after an accident): France
-- acts.
#guard handler { requested := 1, designated := some 2 } == .assisting 2
#guard handler { requested := 1, designated := some 2, urgent := true } == .assisting 1
-- Request made at the designated embassy: it acts.
#guard handler { requested := 2, designated := some 2 } == .assisting 2
-- Estonia asks for the case to provide online services; until it confirms, France keeps it.
#guard handler { requested := 1, nationalityAsks := true } == .assisting 1
#guard handler { requested := 1, nationalityAsks := true, nationalityConfirms := true }
  == .nationality

/-! ## Arts. 5 and 8 -/

-- The Estonian's third-country spouse travelling with her: protected as France would protect the
-- spouse of a French national; not if France would not (e.g. no ETD for third-country nationals,
-- recital 9).
#guard companionBasis true ⟨true, false, true⟩ == .derived
#guard companionBasis false ⟨true, false, true⟩ == .none
-- A spouse staying at home is not covered by Art. 5; a companion who is an Italian citizen has an
-- own right.
#guard companionBasis true ⟨true, false, false⟩ == .none
#guard companionBasis true ⟨true, true, true⟩ == .ownRight
-- Passport stolen: nationality verified with Tallinn.
#guard established' { verified := true }
#guard !established' {}

/-! ## Art. 9 and the ETD instrument -/

#guard Assistance.arrest.listed
#guard !Assistance.other.listed
-- Directive 2019/997 applies from 9 December 2025.
#guard etdApplicationDate == ⟨2025, 12, 9⟩
#guard etdInstrument ⟨2025, 12, 8⟩ == .decision96_409
#guard etdInstrument ⟨2025, 12, 9⟩ == .directive2019_997
#guard etdInstrument ⟨2026, 12, 10⟩ == .directive2019_997

/-! ## Arts. 10 and 13 -/

#guard consultationCompliant true false
#guard consultationCompliant false true
#guard !consultationCompliant false false
-- France can be the Lead State, Malta (embassy closed) and Estonia cannot.
#guard validLeadState posts 1
#guard !validLeadState posts 4
#guard !validLeadState posts 3

/-! ## Arts. 14 and 15 -/

/-- A loan of EUR 500 for a hotel and a ticket (French nationals repay), plus EUR 80 of consular
    staff time France never charges its nationals for. -/
def costs : List CostItem := [⟨50000, true⟩, ⟨8000, false⟩]

#guard undertakingAmount costs == 50000
#guard totalCost costs == 58000
-- Request for reimbursement sent on Saturday 14 March 2026: the 12 months end on Sunday
-- 14 March 2027, moved to Monday 15 March 2027 (Reg. 1182/71, Art. 3(4)).
#guard reimbursementDeadline [] ⟨2026, 3, 14⟩ == ⟨2027, 3, 15⟩
-- Art. 14(3): interpreter flown in for a detained citizen.
#guard detentionCostClaimable ⟨true, true, true, true⟩
#guard !detentionCostClaimable ⟨false, true, true, true⟩
-- Art. 15(1): crisis evacuation without any undertaking signed.
#guard reimbursementClaimable true false false
#guard !reimbursementClaimable false false false

-- Evacuation flight costing EUR 120 000 for 400 people, 30 of them Estonian: EUR 9 000 for
-- Estonia; after a UCPM co-financing of EUR 20 000, EUR 7 500.
#guard proRataShare 12000000 0 400 30 == 900000
#guard proRataShare 12000000 2000000 400 30 == 750000
-- Rounding: EUR 10 shared by three single citizens of three States: 333 cents each, 1 cent is
-- lost to rounding (never overcharged).
#guard proRataShare 1000 0 3 1 == 333
#guard sharesSum 1000 0 3 [1, 1, 1] == 999

/-! ## Dates -/

#guard entryIntoForce == ⟨2015, 5, 14⟩
#guard instrumentOn ⟨2018, 4, 30⟩ == .decision95_553
#guard instrumentOn ⟨2018, 5, 1⟩ == .directive2015_637

/-! ## Directive 2019/997 -/

-- Application received Monday 22 December 2025, Christmas holidays: consultation by Wednesday
-- 24 December, response by Wednesday 31 December, issue by Monday 5 January 2026.
#guard Date.ofDays (consultDeadline christmas2025 (⟨2025, 12, 22⟩ : Date).toDays)
  == ⟨2025, 12, 24⟩
#guard Date.ofDays (fastestFullTimeline christmas2025 (⟨2025, 12, 22⟩ : Date).toDays)
  == ⟨2026, 1, 5⟩
-- Received Tuesday 23 December: consultation by Monday 29 December.
#guard Date.ofDays (consultDeadline christmas2025 (⟨2025, 12, 23⟩ : Date).toDays)
  == ⟨2025, 12, 29⟩
-- Validity: a 3-day journey gives 5 days; a 14-day overland journey needs exceptional
-- circumstances.
#guard etdValidity 3 == 5
#guard etdValidityLawful (etdValidity 13) false
#guard !etdValidityLawful (etdValidity 14) false
#guard etdValidityLawful (etdValidity 14) true
-- Objection of the State of nationality; extreme urgency after exhausting contact.
#guard !etdMayIssue true true false false
#guard etdMayIssue false false true true
#guard !etdMayIssue false false true false
-- Data retention for an ETD issued on 10 January 2026.
#guard retentionEndAssisting ⟨2026, 1, 10⟩ == ⟨2026, 7, 9⟩
#guard retentionEndNationality ⟨2026, 1, 10⟩ == ⟨2028, 1, 10⟩

end EuLaw.Citizenship.ConsularProtectionTests
