import EuLawLean.CivilJustice.InsolvencyForms

/-! # Insolvency forms in cross-border proceedings: concrete cases -/

namespace EuLaw.CivilJustice.InsolvencyForms.Tests

open EuLaw.Time (Date)
open EuLaw.CivilJustice.InsolvencyForms

private def opened : Date := ⟨2026, 8, 3⟩
private def german : Case :=
  { state := .DE, opened, debtor := .legalPerson, publicCollectiveInsolvency := true,
    courtControl := true, listedInAnnexA := true }
private def personal : Case := { german with debtor := .individualWithoutBusinessOrProfession }
private def professional : Case := { german with debtor := .individualWithActivity true false }

-- Art. 2 and corrected Art. 84(1): the proceedings, not the later letter, are dated.
#guard formUse { german with opened := ⟨2017, 6, 26⟩ } opened (.lodgeClaim [.IE]) ==
  some (.optional .claim)
#guard formUse { german with opened := ⟨2017, 6, 25⟩ } opened (.lodgeClaim [.IE]) == none
#guard formUse german ⟨2026, 8, 2⟩ (.lodgeClaim [.IE]) == none
#guard formUse { german with sector := .creditInstitution } opened (.lodgeClaim [.IE]) == none
#guard formUse { german with listedInAnnexA := false } opened (.lodgeClaim [.IE]) == none
#guard formUse { german with state := .DK } opened (.lodgeClaim [.IE]) == none
#guard formUse german opened (.lodgeClaim [.DK]) == none

-- Withdrawal Agreement Art. 67(3)(c): a UK trade creditor lodges in continued main or
-- secondary proceedings in 2026. A later main opening cannot preserve UK participation.
private def cutoff : Date := ⟨2020, 12, 31⟩
#guard formUse { german with opened := cutoff } opened (.lodgeClaim [.UK]) == some (.optional .claim)
#guard formUse { german with opened := ⟨2021, 1, 1⟩ } opened (.lodgeClaim [.UK]) == none
#guard formUse { german with level := .territorial (some cutoff) } opened (.lodgeClaim [.UK]) ==
  some (.optional .claim)
#guard formUse { german with level := .territorial none } opened (.lodgeClaim [.UK]) == none
#guard formUse { german with state := .UK, opened := cutoff } opened (.lodgeClaim [.DE]) ==
  some (.optional .claim)

-- Annex I: an Irish tax authority is a foreign creditor. Unknown creditors may still file.
#guard formUse german opened (.notify [.IE] true true) == some (.required .notice)
#guard formUse german opened (.notify [.IE] false true) == none
#guard formUse german opened (.lodgeClaim [.IE]) == some (.optional .claim)
#guard formUse german opened (.notify [.DE] true true) == none
#guard formUse german opened (.lodgeClaim [.US]) == none
-- Both conditions of Art. 54(4) matter, and the known foreign creditor must still be informed.
#guard formUse personal opened (.notify [.IE] true false) == some (.optional .notice)
#guard formUse personal opened (.notify [.IE] true true) == some (.required .notice)
#guard formUse professional opened (.notify [.IE] true false) == some (.required .notice)
#guard noticeFormatAndEnclosure german opened [.IE] true true true .instructionsWhereAvailable == some true
#guard noticeFormatAndEnclosure german opened [.IE] true true false .enclosed == some false
#guard noticeFormatAndEnclosure personal opened [.IE] true false false .enclosed == some true
#guard noticeFormatAndEnclosure personal opened [.IE] true false false .neither == some false

-- Annex II: an Irish supplier sends its claim by an accepted alternative means. Personal ID
-- and bank details may be omitted. Claiming set-off calls for mutual claims and the net amount.
private def ordinary : List Detail := [.identityAndContact, .amountAndDates, .natureOfClaim]
#guard claimInformationComplete {} ordinary
#guard !claimInformationComplete { setOff := true } ordinary
#guard claimInformationComplete { setOff := true } (.mutualClaimsAndNetAmount :: ordinary)
#guard !claimInformationComplete { interest := true } ordinary
#guard !claimInformationComplete { securityOrReservationOfTitle := true } ordinary
#guard claimInformationComplete { interest := true, securityOrReservationOfTitle := true }
  (.interestDetails :: .securityDetails :: ordinary)

-- Annex III: the Austrian group member's practitioner receives notice on Friday 1 May.
-- The 30th day is Sunday 31 May 2026. Monday 1 June is a supplied court holiday.
#guard formUse german opened (.groupObjection true) == some (.optional .groupObjection)
#guard formUse german opened (.groupObjection false) == none
private def received : Date := ⟨2026, 5, 1⟩
private def holidays : List Date := [⟨2026, 6, 1⟩]
#guard objectionComplies holidays received ⟨2026, 6, 2⟩ .coordinator true false
#guard !objectionComplies holidays received ⟨2026, 6, 3⟩ .coordinator false false
#guard !objectionComplies holidays received ⟨2026, 6, 2⟩ .inclusion true false
#guard objectionComplies holidays received ⟨2026, 6, 2⟩ .both true true
#guard !objectionComplies holidays received ⟨2026, 4, 30⟩ .inclusion false false

-- Annex IV: a self-employed designer's private insolvency is unrelated to the business.
-- The register may require an individual request, and the State decides whether it requires
-- a legitimate interest. Neither condition applies to the designer's corporate client.
#guard formUse professional opened (.electronicRegisterRequest .requestRequired true) ==
  some (.required .registerRequest)
#guard registerInterestRequired professional opened .requestRequired true == some false
#guard registerInterestRequired professional opened .requestAndLegitimateInterest true == some true
#guard registerInterestRequired professional opened .directAccess true == none
#guard registerInterestRequired personal opened .requestAndLegitimateInterest true == some true
#guard registerInterestRequired german opened .requestAndLegitimateInterest true == none
#guard registerInterestRequired { professional with debtor := .individualWithActivity true true }
  opened .requestAndLegitimateInterest true == none

-- The interconnection provision applies on 26 June 2019. Operational access to this
-- register is a separate fact, even after the statutory date; 2017 is the forms' own date.
private def earlierPersonal : Case := { personal with opened := ⟨2017, 6, 26⟩ }
#guard !registerInterconnectionDue ⟨2019, 6, 25⟩
#guard registerInterconnectionDue ⟨2019, 6, 26⟩
#guard formUse earlierPersonal ⟨2019, 6, 26⟩ (.electronicRegisterRequest .requestRequired false) == none
#guard formUse earlierPersonal ⟨2019, 6, 26⟩ (.electronicRegisterRequest .requestRequired true) ==
  some (.required .registerRequest)

end EuLaw.CivilJustice.InsolvencyForms.Tests
