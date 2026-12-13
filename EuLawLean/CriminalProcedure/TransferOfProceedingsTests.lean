import EuLawLean.CriminalProcedure.TransferOfProceedings

/-! Tests for Regulation (EU) 2024/3011 on the transfer of proceedings in criminal matters,
consolidated 18 December 2024. -/

namespace EuLaw.CriminalProcedure.TransferOfProceedings

open EuLaw.Time

-- Art. 5: criteria, request and proposals.
#guard criteria.length == 11
#guard criteria.contains .offenceTerritory == true
#guard criteria.contains .victims == true
#guard requestMayBeIssued true == true
#guard requestMayBeIssued false == false
#guard proposalObliges ⟨true, true, true⟩ == false

-- Art. 11: decision.
#guard decisionReasoned .accepted == true
#guard decisionReasoned .refused == true
#guard mayRequestInformation true == true
#guard mayRequestInformation false == false

-- Art. 13: time limits.
#guard decisionDeadline [] ⟨2026, 1, 5⟩ == (⟨2026, 3, 6⟩ : Date).toDays
#guard maxDecisionDays == 90
#guard periodStart none ⟨2026, 1, 5⟩ == (⟨2026, 1, 5⟩ : Date)
#guard periodStart (some ⟨2026, 2, 1⟩) ⟨2026, 1, 5⟩ == (⟨2026, 2, 1⟩ : Date)

-- Art. 36: entry into force and application.
#guard published == (⟨2024, 12, 18⟩ : Date)
#guard entryIntoForce == (⟨2025, 1, 7⟩ : Date)
#guard applicationDate == (⟨2027, 2, 1⟩ : Date)

end EuLaw.CriminalProcedure.TransferOfProceedings
