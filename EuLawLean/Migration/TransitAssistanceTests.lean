import EuLawLean.Migration.TransitAssistance

/-!
# Directive 2003/110/EC (transit for removal by air): tests

Invented but realistic cases checked with `#guard`: dates (Arts. 10, 12), requests and refusals
(Art. 3), time limits (Art. 4), assistance and costs (Art. 5), readmission (Art. 6) and escorts
(Art. 7).
-/

namespace EuLaw.Migration.TransitAssistance.Tests

open EuLaw.Time EuLaw.Migration.TransitAssistance

/-! ## Dates (Arts. 10 and 12) -/

#guard entryIntoForce == ⟨2003, 12, 6⟩
#guard transposedInTime ⟨2005, 12, 5⟩ && !transposedInTime ⟨2005, 12, 6⟩

/-! ## Request and refusal (Art. 3) -/

-- Belgium removes a person to Lagos; no direct flight, connection at Frankfurt.
#guard mayRequest false false
-- A direct flight Brussels to Lagos is available.
#guard !mayRequest true false
-- The connection needs a transfer from Orly to Roissy.
#guard !mayRequest false true

#guard !mayRefuse []
#guard mayRefuse [.threat] && mayRefuse [.practicalImpossibility, .criminalProceedings]
#guard mustProposeDate .practicalImpossibility && !mustProposeDate .threat

/-! ## Time limits (Art. 4) -/

-- Request received on 3 March for a transit on 5 March: in time.
#guard requestInTime false ⟨2026, 3, 3⟩ ⟨2026, 3, 5⟩
-- Received on 4 March: too late, unless urgent and justified.
#guard !requestInTime false ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩
#guard requestInTime true ⟨2026, 3, 4⟩ ⟨2026, 3, 5⟩

#guard answerDeadlineHours 0 == 48 && answerDeadlineHours 24 == 72
-- An extension beyond 48 hours is capped.
#guard answerDeadlineHours 100 == 96

#guard mayStart .approved 0 1 false false
#guard !mayStart .refused 0 200 true true
-- No answer after 50 hours, start notified: the transit may begin.
#guard mayStart .pending 0 50 false true
-- Without notification it may not.
#guard !mayStart .pending 0 50 false false
-- 50 hours, but the deadline was extended by 24 hours.
#guard !mayStart .pending 24 50 false true
-- A bilateral arrangement allows starting at once by notification.
#guard mayStart .pending 0 1 true true

/-! ## Assistance and costs (Art. 5) -/

#guard durationOk false 24 && !durationOk false 25
#guard durationOk true 72 && !durationOk true 73
#guard !consultationNeeded .emergencyMedicalCare && consultationNeeded .meetAndEscort
#guard requestingStatePays false .sustenance && requestingStatePays false .emergencyMedicalCare
-- Escort staff costs that cannot be quantified are not charged to the requesting State.
#guard !requestingStatePays false .meetAndEscort && requestingStatePays true .meetAndEscort

/-! ## Readmission (Art. 6) -/

#guard mustReadmit .onwardFailed && mustReadmit .unauthorisedEntry
#guard mustReadmit .refusedOrRevoked && mustReadmit .otherwiseImpossible
#guard !mustReadmit .completed

/-! ## Escorts (Art. 7) -/

#guard ({} : EscortConduct).lawful
#guard !({ armed := true } : EscortConduct).lawful
#guard !({ civilianClothes := false } : EscortConduct).lawful
-- Force in self-defence.
#guard ({ usedForce := true, selfDefence := true } : EscortConduct).lawful
-- Restraining the person who tries to run, with no local officer at the gate.
#guard ({ usedForce := true, officersAbsentOrSupported := true,
          proportionateToSeriousRisk := true } : EscortConduct).lawful
-- Force without any of those justifications.
#guard !({ usedForce := true, officersAbsentOrSupported := true } : EscortConduct).lawful

end EuLaw.Migration.TransitAssistance.Tests
