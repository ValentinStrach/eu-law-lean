import EuLawLean.IP.CraftGI

/-!
# Tests: geographical indications for craft and industrial products, Regulation (EU) 2023/2411

Realistic scenarios checked at build time with `#guard`. Assessments left to the authorities
(link with the origin, evocation, good faith, well-foundedness) are inputs of each case. Closing
days are given explicitly; weekends are always closed.
-/

namespace EuLaw.IP.CraftGITests

open EuLaw.Time
open EuLaw.IP.CraftGI

/-- Day number of a date, to compare with computed deadlines. -/
def d (y m dd : Nat) : Nat := Date.toDays ⟨y, m, dd⟩

/-- Closing days used in the examples (New Year's Day 2027 and 2028). -/
def closed : List Date := [⟨2027, 1, 1⟩, ⟨2028, 1, 1⟩]

/-! ## Dates (Art. 73) -/

-- Entry into force on 16 November 2023; the derogation rules apply from then, the rest from
-- 1 December 2025.
#guard inForce == ⟨2023, 11, 16⟩
#guard applies .art19_1_2 ⟨2023, 11, 16⟩ && !applies .art19_1_2 ⟨2023, 11, 15⟩
#guard !applies .other ⟨2025, 11, 30⟩ && applies .other ⟨2025, 12, 1⟩
#guard memberStateReport 0 == ⟨2029, 12, 2⟩ && memberStateReport 1 == ⟨2034, 12, 2⟩
#guard commissionReview 1 == ⟨2035, 12, 2⟩

/-! ## Scope and eligibility (Arts. 3, 4, 6) -/

/-- Hand-blown glass (Art. 4(1)(a)). -/
def handBlown : Making :=
  { entirelyByHand := true, toolsOrMechanical := false, manualImportant := false,
    standardised := false }
#guard handBlown.isCraftOrIndustrial
-- Serial production by machines (Art. 4(1)(b)).
#guard ({ handBlown with entirelyByHand := false, standardised := true }).isCraftOrIndustrial
-- Tools without an important manual contribution and no standardised process: neither limb.
#guard !({ handBlown with entirelyByHand := false, toolsOrMechanical := true }).isCraftOrIndustrial

-- Stone quarried elsewhere but cut and polished in the area: eligible (one step suffices).
#guard oneStepProduct.eligible
-- The same product with no step in the area is not.
/-- Art. 6(1)(c): the same product with no step in the area. -/
def noStepProduct : Product :=
  { oneStepProduct with steps := [⟨"extraction", false⟩, ⟨"cutting", false⟩] }
#guard !noStepProduct.eligible
-- A cheese is outside the Regulation (Art. 3(2)).
/-- Art. 3(2): an agricultural product, outside the Regulation. -/
def cheese : Product := { oneStepProduct with kind := .agriculturalOrFood }
#guard !cheese.eligible
-- Reputation not essentially attributable to the origin: not eligible.
#guard !({ oneStepProduct with linkWithOrigin := false }).eligible

/-! ## Applicant, route and documents (Arts. 8, 9, 13, 19 to 22) -/

#guard Applicant.producerGroup.valid
#guard !(Applicant.singleProducer true false).valid
#guard (Applicant.designated true).valid
#guard !packagingRuleOk true false && packagingRuleOk false false
#guard route (.memberState false) == .twoPhase && route (.memberState true) == .direct
#guard route (.thirdCountry false) == .thirdCountry
#guard officeDocs .thirdCountry true |>.contains .powerOfAttorney
#guard !(officeDocs .thirdCountry false |>.contains .powerOfAttorney)
#guard (officeDocs .direct false).length == 3
-- Derogation request of 29 November 2024 in time, of 2 December 2024 late.
#guard derogationRequestOk ⟨2024, 11, 29⟩ true true
#guard !derogationRequestOk ⟨2024, 12, 2⟩ true true
#guard !derogationRequestOk ⟨2024, 11, 29⟩ false true
-- Single point of contact asked on 4 January 2027: two months to 4 March 2027 (Thursday), four
-- months to 4 May 2027 (Tuesday) when extended.
#guard assistanceEnd closed ⟨2027, 1, 4⟩ false == d 2027 3 4
#guard assistanceEnd closed ⟨2027, 1, 4⟩ true == d 2027 5 4

/-! ## Oppositions and time limits (Arts. 15, 23, 25 to 27) -/

#guard !nationalPeriodLawful 1 && nationalPeriodLawful 2 && nationalPeriodLawful 3
-- National publication on 31 December 2026, two months: 28 February 2027 is a Sunday, so the
-- period ends on Monday 1 March 2027.
#guard nationalOppositionEnd closed ⟨2026, 12, 31⟩ 2 == d 2027 3 1
-- Union publication on 30 November 2026: three months to 28 February 2027 (Sunday), extended to
-- 1 March 2027. Same end for a notice of comments.
#guard oppositionEnd closed ⟨2026, 11, 30⟩ == d 2027 3 1
#guard commentsEnd closed ⟨2026, 11, 30⟩ == d 2027 3 1
-- Opposition by an Italian association against a French application after a French national
-- phase: admissible if lodged on 1 March 2027 with the full Annex III statement.
/-- Art. 25(2): an association established in another Member State. -/
def italianAssociation : Opponent := .person .otherMemberState true
/-- Admissibility of an opposition against the publication of 30 November 2026 (helper). -/
def adm (lodged : Date) (annex : Bool) (gs : List Ground) : Bool :=
  oppositionAdmissible closed .twoPhase ⟨2026, 11, 30⟩ lodged italianAssociation annex gs
#guard adm ⟨2027, 3, 1⟩ true [.jeopardisesNameOrMark]
-- One day late, or without the Annex III information, it is not.
#guard !adm ⟨2027, 3, 2⟩ true [.jeopardisesNameOrMark]
#guard !adm ⟨2027, 3, 1⟩ false [.jeopardisesNameOrMark]
-- Existing products on the market for only four years: no valid ground; five years suffice.
#guard !adm ⟨2027, 1, 5⟩ true [.jeopardisesProducts 4]
#guard adm ⟨2027, 1, 5⟩ true [.jeopardisesProducts 5]
-- A French producer could only oppose in the French national phase, but may oppose a direct
-- application before the Office.
/-- Art. 15(1): a national opponent of the French national phase. -/
def frenchProducer : Opponent := .person .nationalPhaseState true
#guard frenchProducer.national && !frenchProducer.mayOpposeAtUnion .twoPhase
#guard frenchProducer.mayOpposeAtUnion .direct
-- Consultations: three months, at most six with an extension.
#guard maxConsultationMonths 0 == 3 && maxConsultationMonths 2 == 5 && maxConsultationMonths 9 == 6
#guard consultationEnd ⟨2027, 4, 15⟩ 3 == ⟨2027, 10, 15⟩
-- Outcome to be communicated within one month of 15 October 2027: 15 November 2027 (Monday).
#guard outcomeEnd closed ⟨2027, 10, 15⟩ == d 2027 11 15
-- Correction within two months of 15 November 2027: 15 January 2028 is a Saturday, so Monday
-- 17 January 2028.
#guard correctionEnd closed ⟨2027, 11, 15⟩ == d 2028 1 17
-- Examination: application received 1 February 2027, no suspension; delay to be explained on
-- 2 August 2027, not on 1 August, and not at all if exempted under Art. 24.
#guard !mustExplainDelay ⟨2027, 2, 1⟩ 0 false ⟨2027, 8, 1⟩
#guard mustExplainDelay ⟨2027, 2, 1⟩ 0 false ⟨2027, 8, 2⟩
#guard !mustExplainDelay ⟨2027, 2, 1⟩ 30 false ⟨2027, 8, 2⟩
#guard !mustExplainDelay ⟨2027, 2, 1⟩ 0 true ⟨2027, 8, 2⟩

/-! ## Decisions (Arts. 29, 30) -/

#guard officeDecision true .none == .register
#guard officeDecision false .none == .reject
#guard officeDecision true (.agreement true true) == .register
#guard officeDecision true (.agreement false true) == .reject
#guard officeDecision true (.noAgreement false) == .register
#guard officeDecision true (.noAgreement true) == .reject
#guard decider true true false true == .commission
#guard decider false true true true == .office
#guard decider true false true false == .office

/-! ## Transitional periods (Art. 28) -/

-- A competitor marketing under the name for eight years: up to five years.
/-- Art. 28(1): a competitor marketing under the name for eight years. -/
def competitor : TransitionFacts :=
  { admissibleOpposition := true, jeopardisesName := false, yearsMarketed := 8,
    yearsLegalUse := 8, noReputationProfit := true, consumerNotMisled := true }
#guard maxTransitionYears competitor == 5
-- Thirty years of fair use, no free-riding, no misleading: up to fifteen.
#guard maxTransitionYears { competitor with yearsMarketed := 30, yearsLegalUse := 30 } == 15
-- Without an admissible opposition: none.
#guard maxTransitionYears { competitor with admissibleOpposition := false } == 0
-- Compliance period of a Member State: ten years after five years of continuous use invoked
-- nationally, from submission to the Office on 1 March 2027 to 1 March 2037.
#guard maxComplianceYears false 6 true == 10 && maxComplianceYears false 6 false == 0
#guard maxComplianceYears true 6 false == 10
#guard transitionalLabellingOk true true true && !transitionalLabellingOk true true false
#guard complianceEnd ⟨2027, 3, 1⟩ 12 == ⟨2037, 3, 1⟩

/-! ## Amendments and cancellation (Arts. 31, 32) -/

/-- Art. 31(3)(a): an amendment changing the protected name. -/
def nameChange : Amendment :=
  { revisesSingleDocument := true, changesName := true, riskToLink := false,
    restrictsMarketing := false, temporaryCause := false }
#guard nameChange.kind == .union
#guard ({ nameChange with revisesSingleDocument := false }).kind == .standard false
#guard ({ nameChange with changesName := false, temporaryCause := true }).kind == .standard true
#guard CancellationGround.registeredGeneric.mandatory
#guard !(CancellationGround.notMarketed 6).mandatory
#guard mayInitiate false (.notMarketed 5) .ownInitiative
#guard !mayInitiate false (.notMarketed 4) .ownInitiative
#guard !mayInitiate false .registeredHomonym .ownInitiative
#guard mayInitiate false .registeredHomonym .interestedPerson
#guard !mayInitiate false .ownerRequest .authority && mayInitiate false .ownerRequest .owner
#guard !mayInitiate true .complianceNotEnsured .authority

/-! ## Appeals (Art. 33) -/

-- Decision published on Monday 10 January 2028: notice and fee by 10 March 2028 (Friday),
-- grounds by 10 May 2028 (Wednesday); uncontested, it takes effect on 11 March 2028.
#guard appealNoticeEnd closed ⟨2028, 1, 10⟩ == d 2028 3 10
#guard appealGroundsEnd closed ⟨2028, 1, 10⟩ == d 2028 5 10
#guard uncontestedEffect closed ⟨2028, 1, 10⟩ == d 2028 3 11
#guard appealInTime closed ⟨2028, 1, 10⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 10⟩ ⟨2028, 5, 10⟩
-- Fee paid one day late: the appeal is not duly submitted.
#guard !appealInTime closed ⟨2028, 1, 10⟩ ⟨2028, 3, 1⟩ ⟨2028, 3, 11⟩ ⟨2028, 5, 10⟩
#guard generalCourtEnd closed ⟨2028, 6, 5⟩ == d 2028 8 7
#guard panelSize .opposition == 3 && panelSize .other == 1
#guard advisoryMandateLawful 5 && !advisoryMandateLawful 6
#guard retentionEnd ⟨2028, 2, 29⟩ == ⟨2038, 2, 28⟩

/-! ## Temporary and transitional national protection (Arts. 18, 70) -/

#guard temporaryProtection true ⟨2027, 2, 1⟩ (some ⟨2027, 11, 1⟩) ⟨2027, 6, 1⟩
#guard !temporaryProtection true ⟨2027, 2, 1⟩ (some ⟨2027, 11, 1⟩) ⟨2027, 11, 1⟩
#guard !temporaryProtection false ⟨2027, 2, 1⟩ none ⟨2027, 6, 1⟩
-- Without a request national specific protection exists on 1 December 2026, not on 2 December.
#guard nationalProtectionSubsists ⟨2026, 12, 1⟩ none false none
#guard !nationalProtectionSubsists ⟨2026, 12, 2⟩ none false none
-- A Member State informs on 2 December 2026 and extends protection: it continues until the
-- registration decision becomes final on 1 May 2028; Union protection counts from
-- 2 December 2026.
#guard nationalProtectionSubsists ⟨2027, 6, 1⟩ (some ⟨2026, 12, 2⟩) true (some ⟨2028, 5, 1⟩)
#guard !nationalProtectionSubsists ⟨2028, 5, 1⟩ (some ⟨2026, 12, 2⟩) true (some ⟨2028, 5, 1⟩)
#guard !nationalProtectionSubsists ⟨2027, 6, 1⟩ (some ⟨2026, 12, 3⟩) true none
#guard unionProtectionStart ⟨2026, 12, 2⟩ true == some ⟨2026, 12, 2⟩
#guard unionProtectionStart ⟨2026, 12, 3⟩ true == none
#guard transitionalRegistration true false == .register

/-! ## Conflicts (Arts. 42 to 44) -/

/-- Arts. 42 to 44: a name without any conflict. -/
def plainName : NameFacts :=
  { generic := false, homonymOf := none, sufficientDistinction := false, homonymMisleads := false,
    misleadsAgainstReputedMark := false }
#guard plainName.registrable
#guard !({ plainName with generic := true }).registrable
#guard !({ plainName with homonymOf := some .registered }).registrable
#guard ({ plainName with homonymOf := some .registered, sufficientDistinction := true }).registrable
#guard ({ plainName with homonymOf := some (.appliedFor false) }).registrable
#guard !({ plainName with misleadsAgainstReputedMark := true }).registrable
-- GI application received by the Office on 1 March 2027.
-- Mark filed 2 March 2027: refused; filed 28 February 2027 in good faith: coexists; filed the
-- same day: neither paragraph; filed 2 March with a priority of 1 February: coexists.
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none true true false == .refuseOrInvalidate
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none true true false == .coexist
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none true false false == .noCoexistenceRight
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 2, 28⟩ none true true true == .noCoexistenceRight
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 3, 1⟩ none true true false == .sameDay
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ (some ⟨2027, 2, 1⟩) true true false == .coexist
#guard markVsGI ⟨2027, 3, 1⟩ ⟨2027, 3, 2⟩ none false true false == .noConflict
#guard MarkType.certification.expresslyAllowedWithGI && MarkType.collective.expresslyAllowedWithGI

/-! ## Protection (Arts. 40, 41, 48) -/

/-- Art. 40(1)(b): an evocation showing the true origin and the word "style". -/
def evocative : Use :=
  { conduct := .imitation true true true, entitledUse := false, onlyGenericComponent := false,
    component := none, coexistingMark := false }
-- "Style" porcelain with the true origin shown still infringes.
#guard evocative.infringes
#guard !({ evocative with entitledUse := true }).infringes
#guard !({ evocative with conduct := .imitation false true true }).infringes
#guard !({ evocative with onlyGenericComponent := true }).infringes
-- A misleading container (Art. 40(1)(c)) is caught even for the generic component.
#guard ({ evocative with conduct := .falseIndication, onlyGenericComponent := true }).infringes
-- A watch with a protected dial: lawful if honest; in the sales designation only with consent.
/-- Art. 41: a protected dial used in the sales designation of a watch without consent. -/
def dial : ComponentUse :=
  { compliantComponent := true, honest := true, harmsReputation := false,
    inSalesDesignation := true, consent := false }
#guard !dial.lawful && ({ dial with consent := true }).lawful
#guard !({ evocative with component := some { dial with consent := true } }).infringes
#guard ({ evocative with component := some dial }).infringes
#guard ({ evocative with conduct := .commercialUse false true }).infringes
#guard !({ evocative with conduct := .commercialUse false false }).infringes
#guard mayStopTransit true true true && !mayStopTransit true false true
#guard !symbolAllowed (some ⟨2027, 9, 1⟩) ⟨2027, 8, 31⟩ && symbolAllowed (some ⟨2027, 9, 1⟩) ⟨2027, 9, 1⟩
#guard !symbolAllowed none ⟨2027, 9, 1⟩
#guard componentSymbolOk true false && !componentSymbolOk true true

/-! ## Controls and fees (Arts. 51 to 60, 65) -/

-- Self-declaration of 1 February 2026: current until 1 February 2029.
#guard selfDeclarationCurrent (some ⟨2026, 2, 1⟩) ⟨2029, 2, 1⟩ false
#guard !selfDeclarationCurrent (some ⟨2026, 2, 1⟩) ⟨2029, 2, 2⟩ false
#guard !selfDeclarationCurrent (some ⟨2026, 2, 1⟩) ⟨2027, 2, 1⟩ true
#guard !selfDeclarationCurrent none ⟨2027, 2, 1⟩ false
#guard verification false false == .selfDeclaration && verification false true == .officialControls
#guard verification true false == .thirdCountryVerification
#guard mustRevoke false false true && !mustRevoke false false false
#guard accreditationOk false true false && !accreditationOk true true false
#guard illegalContent true true && !illegalContent true false
#guard officeMustCharge .directRegistration && officeMustCharge .appeal
#guard !officeMustCharge (.cancellation .direct) && officeMayCharge (.cancellation .direct)
#guard !officeMayCharge (.cancellation .twoPhase)

end EuLaw.IP.CraftGITests
