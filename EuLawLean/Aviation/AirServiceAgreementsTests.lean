import EuLawLean.Aviation.AirServiceAgreements

/-!
# Regulation (EC) No 847/2004: tests

Worked cases for `AirServiceAgreements.lean`: the one-month notification, the fifteen working
days, the designation boundary, the committee route, eight weeks, confidentiality, Gibraltar
and the entry into force.
-/

namespace EuLaw.Aviation.AirServiceAgreementsTests

open EuLaw.Time EuLaw.Aviation.AirServiceAgreements

/-! ## Art. 1(2): one calendar month -/

#guard earliestNegotiation ⟨2026, 3, 1⟩ == ⟨2026, 4, 1⟩
#guard !negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 3, 31⟩
#guard negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 4, 1⟩
#guard negotiationInTime ⟨2026, 3, 1⟩ ⟨2026, 5, 15⟩
-- 31 January plus one month has no 31 February: the last day of February opens it.
#guard earliestNegotiation ⟨2026, 1, 31⟩ == ⟨2026, 2, 28⟩
#guard earliestNegotiation ⟨2024, 1, 31⟩ == ⟨2024, 2, 29⟩

/-! ## Art. 1(4): fifteen working days -/

-- From Monday 2 March 2026, fifteen working days (no holidays) end on Monday 23 March.
#guard objectionDeadline [] ⟨2026, 3, 2⟩ == (⟨2026, 3, 23⟩ : Date).toDays
-- A Saturday start moves to the following working days.
#guard (⟨2026, 3, 7⟩ : Date).toDays + 15 ≤ objectionDeadline [] ⟨2026, 3, 7⟩

/-! ## Art. 2: equal treatment -/

#guard equalTreatmentApplies true true
#guard !equalTreatmentApplies false true
#guard !equalTreatmentApplies true false

/-! ## Art. 3: designation boundary -/

#guard !reducesDesignation 3 3
#guard reducesDesignation 3 2
#guard !reducesDesignation 3 4
#guard reducesDesignation 1 0

/-! ## Art. 4: conclusion -/

#guard !needsCommittee true
#guard needsCommittee false

/-! ## Art. 5: distribution -/

#guard distributionLawful true true
#guard !distributionLawful false true
#guard !distributionLawful true false

/-! ## Art. 6: eight weeks -/

#guard eightWeeksDays == 56
#guard communicatedInTime ⟨2026, 1, 1⟩ ⟨2026, 2, 26⟩
#guard !communicatedInTime ⟨2026, 1, 2⟩ ⟨2026, 2, 26⟩
#guard communicatedInTime ⟨2026, 1, 2⟩ ⟨2026, 2, 27⟩

/-! ## Art. 8: confidentiality -/

#guard !mayShare true false
#guard mayShare true true
#guard mayShare false false

/-! ## Art. 9: Gibraltar -/

#guard !appliesToGibraltar true false
#guard appliesToGibraltar true true
#guard appliesToGibraltar false false

/-! ## Art. 10: entry into force -/

#guard publication == ⟨2004, 4, 30⟩
#guard entryOn publication == ⟨2004, 5, 30⟩

end EuLaw.Aviation.AirServiceAgreementsTests
