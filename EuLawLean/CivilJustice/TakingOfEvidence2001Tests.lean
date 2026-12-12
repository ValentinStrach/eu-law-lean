import EuLawLean.CivilJustice.TakingOfEvidence2001

/-! # Historical evidence requests under Regulation 1206/2001 -/

namespace EuLaw.CivilJustice.TakingOfEvidence2001.Tests

open EuLaw.Time
open BrusselsIa (Country)

-- Old Art. 24(1) and (2) and recast Art. 34(1): staged start and two repeal dates.
#guard !generallyApplies .arts19_21_22 ⟨2001, 6, 30⟩
#guard generallyApplies .arts19_21_22 ⟨2001, 7, 1⟩
#guard !generallyApplies .other ⟨2003, 12, 31⟩
#guard !generallyApplies .art6 ⟨2003, 12, 31⟩
#guard generallyApplies .other ⟨2004, 1, 1⟩
#guard generallyApplies .art6 ⟨2004, 1, 1⟩
#guard generallyApplies .other ⟨2022, 6, 30⟩
#guard !generallyApplies .other ⟨2022, 7, 1⟩
#guard !generallyApplies .arts19_21_22 ⟨2022, 7, 1⟩
#guard generallyApplies .art6 ⟨2022, 7, 1⟩
#guard generallyApplies .art6 ⟨2025, 4, 30⟩
#guard !generallyApplies .art6 ⟨2025, 5, 1⟩

private abbrev channel := TakingOfEvidence.channel TakingOfEvidence.implementingActInForce
#guard channel ⟨2003, 12, 31⟩ .none == .beforeApplication
#guard channel ⟨2004, 1, 1⟩ .none == .reg1206Art6
#guard channel ⟨2025, 4, 30⟩ .none == .reg1206Art6
#guard channel ⟨2025, 5, 1⟩ .none == .decentralisedIT
#guard channel ⟨2025, 5, 1⟩ .disruption == .alternativeMeans

-- Art. 6: an unaccepted quicker channel cannot displace an accepted one. Ties are allowed.
private def secureFax : Means := ⟨"secure fax", true, true, true, 5⟩
private def post : Means := ⟨"post", true, true, true, 1440⟩
private def unacceptedEmail : Means := ⟨"email", true, false, true, 1⟩
private def available := [secureFax, post, unacceptedEmail]
#guard transmissionComplies available secureFax true true
#guard !transmissionComplies available post true true
#guard !transmissionComplies available unacceptedEmail true true
#guard !transmissionComplies available secureFax true false
#guard !transmissionComplies available secureFax false true
#guard !transmissionComplies [] secureFax true true
private def securePortal := { secureFax with name := "secure portal" }
#guard transmissionComplies [secureFax, securePortal] secureFax true true
#guard transmissionComplies [secureFax, securePortal] securePortal true true
#guard transmissionComplies [secureFax, { secureFax with transmissionTime := 1, possible := false }]
  secureFax true true
#guard transmissionComplies [secureFax, { secureFax with transmissionTime := 1, appropriate := false }]
  secureFax true true

-- Art. 1: a German court asks a UK court to hear a witness in contemplated civil proceedings.
private def request : CourtRequest :=
  ⟨.DE, .UK, true, true, .contemplated, .viaCourt true⟩
-- Only membership facts used by these cases are listed. The UK was bound up to the cut-off.
private def states : List Country := [.DE, .FR, .UK, .DK]
#guard request.inScope states
#guard !({ request with requestedState := .US } : CourtRequest).inScope (.US :: states)
#guard !({ request with requestedState := .DK } : CourtRequest).inScope states
#guard !({ request with requestedState := .DE } : CourtRequest).inScope states
#guard !({ request with use := .notForJudicialProceedings } : CourtRequest).inScope states
#guard !({ request with route := .viaCourt false } : CourtRequest).inScope states
#guard !({ request with requestedByCourtUnderItsOwnLaw := false } : CourtRequest).inScope states
#guard !({ request with civilOrCommercial := false } : CourtRequest).inScope states
#guard ({ request with route := .direct } : CourtRequest).inScope states

-- Art. 17: requests for direct taking use form I and a designated recipient. A hearing requires
-- notice of voluntariness. Lack of the necessary Art. 4 information permits refusal.
#guard directRequestProperlySubmitted .designatedDirectTakingAuthority true
#guard directRequestProperlySubmitted .designatedDirectTakingCentralBody true
#guard !directRequestProperlySubmitted .requestedCourt true
#guard !directRequestProperlySubmitted .designatedDirectTakingAuthority false
#guard directTakingVoluntary true false true true
#guard !directTakingVoluntary true false true false
#guard !directTakingVoluntary true true true true
#guard directTakingVoluntary true false false false
#guard directRefusalPermitted true false false
#guard !directRefusalPermitted true true false

-- Withdrawal Agreement Arts. 68(b) and 126: the court's January receipt is too late, but the
-- requested State's central body received the same request on the last Brussels calendar day.
private def finalDay : Date := ⟨2020, 12, 31⟩
private def nextDay : Date := ⟨2021, 1, 1⟩
private def execution : Date := ⟨2026, 12, 1⟩
private def pending : WithdrawalCase :=
  { request, membersAtRequest := states,
    receipts := [⟨.requestedStateCentralBody, finalDay⟩, ⟨.requestedCourt, nextDay⟩] }
#guard pending.continues nextDay .UK
#guard !pending.continues finalDay .UK
#guard pending.continues execution .DE
#guard !pending.continues execution .DK
#guard !pending.continues execution .US
#guard ({ pending with receipts := [⟨.requestedCourt, finalDay⟩] } : WithdrawalCase).continues execution .UK
#guard ({ pending with
    request := { request with route := .direct }
    receipts := [⟨.designatedDirectTakingCentralBody, finalDay⟩] } : WithdrawalCase).continues execution .UK
#guard ({ pending with
    request := { request with route := .direct }
    receipts := [⟨.designatedDirectTakingAuthority, finalDay⟩] } : WithdrawalCase).continues execution .UK
#guard !({ pending with receipts := [⟨.other, finalDay⟩, ⟨.requestedCourt, nextDay⟩] } :
  WithdrawalCase).continues execution .UK
#guard !({ pending with receipts := [] } : WithdrawalCase).continues execution .UK
#guard !({ pending with receipts := [⟨.requestedCourt, ⟨2003, 12, 31⟩⟩] } :
  WithdrawalCase).continues execution .UK
#guard !({ pending with request := { request with civilOrCommercial := false } } :
  WithdrawalCase).continues execution .UK

-- Art. 68 opening words: a UK connection in the Member State can also arise elsewhere in the
-- case, even where neither requesting nor requested court is in the UK.
private def continental := { pending with request := { request with requestedState := .FR } }
#guard !continental.continues execution .DE
#guard ({ continental with otherUKConnection := true } : WithdrawalCase).continues execution .DE
#guard continental.continues execution .UK

-- The old Art. 6 still governs a communication made in 2026 on this saved request.
#guard !generallyApplies .art6 execution && pending.savedTransmissionComplies execution .UK
  available secureFax true true
#guard !pending.savedTransmissionComplies execution .UK available post true true
#guard !({ pending with receipts := [⟨.requestedCourt, nextDay⟩] } :
  WithdrawalCase).savedTransmissionComplies execution .UK available secureFax true true

end EuLaw.CivilJustice.TakingOfEvidence2001.Tests
