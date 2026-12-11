import EuLawLean.CivilJustice.Insolvency

/-!
# Insolvency Regulation 2015/848: tests

Debtors and requests modelled on typical cross-border situations and, where stated, on the facts
of the judgments cited in `Insolvency.lean` (simplified). Other parties are fictitious.
-/

namespace EuLaw.CivilJustice.Insolvency.Tests

open EuLaw.Time
open EuLaw.CivilJustice.Insolvency
open EuLaw.CivilJustice.BrusselsIa.Country

/-! ## Scope and Annex A (Arts. 1, 2(4), 84) -/

/-- A French redressement judiciaire opened in 2025 (Annex A, France). -/
def redressement : Proceeding :=
  { state := FR, opened := ⟨2025, 4, 3⟩, publicCollectiveInsolvency := true, divestment := true,
    listedInAnnexA := true }

/-- The same proceeding against a credit institution (Art. 1(2)(b)). -/
def bankProceeding : Proceeding := { redressement with sector := .creditInstitution }

/-- A Danish konkurs: Denmark does not participate. -/
def danishKonkurs : Proceeding :=
  { state := DK, opened := ⟨2025, 4, 3⟩, publicCollectiveInsolvency := true, divestment := true,
    listedInAnnexA := false }

/-- A proceeding opened before 26 June 2017 (Art. 84(2): Regulation 1346/2000 applies). -/
def oldProceeding : Proceeding := { redressement with opened := ⟨2017, 6, 25⟩ }

#guard redressement.inScope
#guard !bankProceeding.inScope
#guard !danishKonkurs.inScope
#guard !oldProceeding.inScope
#guard appliesInTime ⟨2017, 6, 26⟩
#guard annexAListed IE == 10
#guard annexAListed DK == 0
#guard annexAInForce IT ⟨2022, 7, 14⟩ == 13
#guard annexAInForce IT ⟨2026, 12, 11⟩ == 10
#guard annexAInForce LU ⟨2026, 12, 11⟩ == 6
#guard annexAInForce DE ⟨2026, 12, 11⟩ == 5

/-! ## COMI and presumptions (Art. 3(1)) -/

/-- A Dutch BV with its registered office in Amsterdam since 2015. -/
def dutchBV : Debtor := { kind := .company, presumedPlace := NL, movedOn := some ⟨2015, 2, 1⟩ }

/-- A company that moved its registered office to Luxembourg on 1 March 2026 and filed on
    15 May 2026: inside the 3-month look-back. -/
def lastMinuteMove : Debtor :=
  { kind := .company, presumedPlace := LU, movedOn := some ⟨2026, 3, 1⟩ }

/-- The same company with objective, ascertainable evidence that it is run from Belgium. -/
def lastMinuteMoveEvidence : Debtor :=
  { lastMinuteMove with evidence := some { place := BE, objectiveAndAscertainable := true } }

/-- A consumer who moved to Portugal four months before the request. -/
def consumerMoved : Debtor :=
  { kind := .otherIndividual, presumedPlace := PT, movedOn := some ⟨2026, 1, 10⟩ }

/-- Facts of C-253/19 MH and NI (simplified): habitual residence in the United Kingdom, only
    immovable property in Portugal; here with residence in Ireland to stay within the Union. -/
def mhAndNi : Debtor :=
  { kind := .otherIndividual, presumedPlace := IE,
    evidence := some { place := PT, objectiveAndAscertainable := true,
                       onlyImmovableAbroad := true } }

/-- Facts of C-341/04 Eurofood (simplified): an Irish subsidiary doing business in Ireland,
    controlled by an Italian parent. -/
def eurofood : Debtor :=
  { kind := .company, presumedPlace := IE,
    evidence := some { place := IT, objectiveAndAscertainable := true,
                       onlyParentControl := true } }

/-- A letterbox company: no business at its registered office in Cyprus, run from Greece. -/
def letterbox : Debtor :=
  { kind := .company, presumedPlace := CY,
    evidence := some { place := EL, objectiveAndAscertainable := true } }

#guard dutchBV.comi ⟨2026, 5, 15⟩ == some NL
#guard !lastMinuteMove.presumptionApplies ⟨2026, 5, 15⟩
#guard lastMinuteMove.comi ⟨2026, 5, 15⟩ == none
#guard lastMinuteMoveEvidence.comi ⟨2026, 5, 15⟩ == some BE
#guard lastMinuteMove.presumptionApplies ⟨2026, 6, 2⟩
#guard !consumerMoved.presumptionApplies ⟨2026, 5, 20⟩
#guard consumerMoved.presumptionApplies ⟨2026, 7, 11⟩
#guard mhAndNi.comi ⟨2026, 5, 1⟩ == some IE
#guard eurofood.comi ⟨2026, 5, 1⟩ == some IE
#guard letterbox.comi ⟨2026, 5, 1⟩ == some EL

/-! ## Jurisdiction (Arts. 3 and 4) -/

/-- Main proceedings in the Netherlands. -/
def reqMain : Request := { forum := NL, date := ⟨2026, 5, 15⟩, debtor := dutchBV }

/-- Secondary proceedings in Germany, where the BV has a branch, after Dutch main proceedings. -/
def reqSecondary : Request :=
  { forum := DE, date := ⟨2026, 6, 1⟩, debtor := dutchBV, establishments := [DE],
    mainOpenedIn := some NL }

/-- Independent territorial proceedings in Germany requested by a local creditor. -/
def reqTerritorial : Request :=
  { forum := DE, date := ⟨2026, 6, 1⟩, debtor := dutchBV, establishments := [DE],
    localCreditorOrAuthority := true }

/-- Same, but requested by an ordinary creditor with no Art. 3(4) ground. -/
def reqTerritorialNoGround : Request := { reqTerritorial with localCreditorOrAuthority := false }

/-- Request in Austria where the BV has no establishment. -/
def reqNoEstablishment : Request :=
  { forum := AT, date := ⟨2026, 6, 1⟩, debtor := dutchBV, establishments := [DE] }

/-- Request in Denmark. -/
def reqDenmark : Request := { forum := DK, date := ⟨2026, 6, 1⟩, debtor := dutchBV }

/-- Swiss company: COMI outside the participating Member States. -/
def reqSwiss : Request :=
  { forum := DE, date := ⟨2026, 6, 1⟩, debtor := { kind := .company, presumedPlace := CH },
    establishments := [DE], mainOpenedIn := none, localCreditorOrAuthority := true }

/-- Last-minute move to Luxembourg without evidence. -/
def reqForumShopping : Request :=
  { forum := LU, date := ⟨2026, 5, 15⟩, debtor := lastMinuteMove }

#guard jurisdiction reqMain == .main
#guard jurisdiction reqSecondary == .secondary
#guard jurisdiction reqTerritorial == .territorial
#guard jurisdiction reqTerritorialNoGround == .noJurisdiction
#guard jurisdiction reqNoEstablishment == .noJurisdiction
#guard jurisdiction reqDenmark == .outsideRegulation
#guard jurisdiction reqSwiss == .outsideRegulation
#guard jurisdiction reqForumShopping == .comiUndetermined
#guard afterMainOpened (jurisdiction reqTerritorial) == .secondary
#guard statedGround (jurisdiction reqMain) == some 1
#guard statedGround (jurisdiction reqSecondary) == some 2
#guard (jurisdiction reqSecondary).localAssetsOnly
#guard !(jurisdiction reqMain).localAssetsOnly
#guard unitaryRightIncluded (jurisdiction reqMain)
#guard !unitaryRightIncluded (jurisdiction reqSecondary)

/-! ## Judicial review (Art. 5) -/

#guard challengeAvailable .creditor true false
#guard challengeAvailable .debtor true false
#guard !challengeAvailable .other true false
#guard !challengeAvailable .creditor false false
#guard challengeAvailable .other false true

/-! ## Applicable law (Arts. 7 to 18) -/

#guard governingLaw NL .general == .lexConcursus
#guard governingLaw NL (.rightInRem DE) == .unaffected
#guard governingLaw NL (.rightInRem NL) == .lexConcursus
#guard governingLaw NL (.rightInRem DK) == .lexConcursus
#guard governingLaw NL (.setOff true) == .unaffected
#guard governingLaw NL (.reservationOfTitle BE) == .unaffected
#guard governingLaw NL (.immoveableContract ES) == .lawOf ES
#guard governingLaw NL (.employment DE) == .lawOf DE
#guard governingLaw NL (.registeredRight MT) == .lawOf MT
#guard governingLaw NL (.pendingLawsuit FR) == .lawOf FR
#guard avoidable NL { actLaw := DE, unchallengeableUnderActLaw := true, proved := false }
#guard !avoidable NL { actLaw := DE, unchallengeableUnderActLaw := true, proved := true }
#guard avoidable NL { actLaw := DE, unchallengeableUnderActLaw := false, proved := true }

/-! ## Recognition (Arts. 19 and 20) -/

#guard recognised NL DE .main ⟨2026, 5, 20⟩ ⟨2026, 5, 20⟩
#guard !recognised NL DE .main ⟨2026, 5, 20⟩ ⟨2026, 5, 19⟩
#guard !recognised NL DK .main ⟨2026, 5, 20⟩ ⟨2026, 6, 1⟩
#guard sameEffectsIn false
#guard !sameEffectsIn true

/-! ## Undertaking and secondary proceedings (Arts. 36 to 38) -/

/-- Undertaking approved by the German local creditors; notice received Friday 6 November 2026. -/
def undertaking : Undertaking :=
  { inWriting := true, localLanguage := true, statesAssumptions := true, approved := true,
    noticeOfApproval := ⟨2026, 11, 6⟩ }

-- 30 days end on Sunday 6 December 2026, extended to Monday 7 December (Reg 1182/71 Art. 3(4)).
#guard undertaking.binding
#guard Date.ofDays (secondaryRequestDeadline [] undertaking) == ⟨2026, 12, 7⟩
#guard secondaryRequestTimely [] undertaking ⟨2026, 12, 7⟩
#guard !secondaryRequestTimely [] undertaking ⟨2026, 12, 8⟩
#guard secondaryRequestTimely [] { undertaking with approved := false } ⟨2027, 3, 1⟩
#guard secondaryBlocked undertaking true true
#guard !secondaryBlocked undertaking true false
#guard maxSecondaryStayMonths == 3

/-! ## Lodging of claims (Art. 55(6)) -/

-- Publication in the register on 2 March 2026; national periods ending on 1 April and
-- 31 March 2026.
#guard claimsPeriodValid ⟨2026, 3, 2⟩ ⟨2026, 4, 1⟩
#guard !claimsPeriodValid ⟨2026, 3, 2⟩ ⟨2026, 3, 31⟩

/-! ## Group coordination (Arts. 61 to 77) -/

/-- Notice received Monday 7 September 2026; 30 days end on Wednesday 7 October 2026. -/
def parentIP : Member := { noticeReceived := ⟨2026, 9, 7⟩ }
/-- A practitioner objecting on the last day. -/
def subIPObjecting : Member := { noticeReceived := ⟨2026, 9, 7⟩, objectedOn := some ⟨2026, 10, 7⟩ }
/-- A practitioner objecting one day late. -/
def subIPLate : Member := { noticeReceived := ⟨2026, 9, 7⟩, objectedOn := some ⟨2026, 10, 8⟩ }
/-- The three practitioners of the group. -/
def group : List Member := [parentIP, subIPObjecting, subIPLate]

#guard Date.ofDays (objectionDeadline [] ⟨2026, 9, 7⟩) == ⟨2026, 10, 7⟩
#guard parentIP.included []
#guard !subIPObjecting.included []
#guard subIPLate.included []
#guard Date.ofDays (earliestOpening [] group) == ⟨2026, 10, 8⟩
#guard choiceOfCourtValid 4 6
#guard !choiceOfCourtValid 3 6
#guard maxCoordinatorStayMonths == 6
#guard costsDeemedAgreed [] ⟨2026, 9, 7⟩ none
#guard costsDeemedAgreed [] ⟨2026, 9, 7⟩ (some ⟨2026, 10, 8⟩)
#guard !costsDeemedAgreed [] ⟨2026, 9, 7⟩ (some ⟨2026, 10, 7⟩)

end EuLaw.CivilJustice.Insolvency.Tests
