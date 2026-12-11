import EuLawLean.Procurement.DefenceProcurement

/-!
# Tests: Directive 2009/81/EC (defence and security procurement)

Invented procurements of a Ministry of Defence in 2026 and 2028, under the consolidated text
(thresholds of Delegated Regulation 2025/2487) and under the text as amended by Directive
2026/2383. Public holidays 25 and 26 December 2026 and 1 January 2027 are illustrative.
-/

namespace EuLaw.Procurement.DefenceProcurement.Tests

open EuLaw.Time EuLaw.Procurement EuLaw.Procurement.DefenceProcurement

/-! ## 1. Scope and thresholds (Arts. 1, 2 and 8) -/

-- Art. 1(6): a vehicle adapted for military purposes and intended as war material.
#guard isMilitaryEquipment true true
-- Art. 1(6): a standard office car is not military equipment, even for the army.
#guard !isMilitaryEquipment false true
-- Art. 1(7): a border surveillance system for security purposes holding classified data.
#guard isSensitive true true

/-- Art. 2(a): EUR 3 000 000 for armoured vehicles. -/
def vehicles : Contract := { subject := .militaryEquipment, type := .supplies, value := 3000000 }
#guard applies .consolidated vehicles
#guard applies .amended2026 vehicles

/-- Art. 2(a): EUR 1 000 000 of ammunition. -/
def ammunition : Contract := { subject := .militaryEquipment, type := .supplies, value := 1000000 }
-- Above EUR 432 000 today, below EUR 2 000 000 after Directive 2026/2383.
#guard applies .consolidated ammunition
#guard !applies .amended2026 ammunition

/-- Art. 2(d): EUR 6 000 000 of works on a military airfield. -/
def airfield : Contract := { subject := .militaryPurposes, type := .works, value := 6000000 }
-- Above EUR 5 404 000, below EUR 10 000 000.
#guard applies .consolidated airfield
#guard !applies .amended2026 airfield

-- Art. 8: "no less than": exactly EUR 432 000 is covered, one euro less is not.
#guard aboveThreshold .consolidated .services 432000
#guard !aboveThreshold .consolidated .services 431999
#guard aboveThreshold .amended2026 .works 10000000
-- In 2024 and 2025 (before Delegated Regulation 2025/2487) EUR 440 000 was below EUR 443 000.
#guard !thresholds2024.covered (procurementOf .supplies) 440000
#guard thresholds2026.covered (procurementOf .supplies) 440000

/-- Art. 2: office stationery for the ministry (not military, not sensitive). -/
def stationery : Contract := { subject := .other, type := .supplies, value := 900000 }
#guard !applies .consolidated stationery

/-- Art. 2 opening words, Art. 346 TFEU: a nuclear deterrent component. -/
def deterrent : Contract := { vehicles with treatyDerogation := true }
#guard !applies .consolidated deterrent

/-! ## 2. Exclusions (Arts. 11 to 13) -/

/-- Art. 13(b): equipment for an intelligence service. -/
def intel : Contract := { vehicles with exclusions := [.intelligence] }
#guard !applies .consolidated intel
-- Art. 11: the same exclusion invoked to circumvent the Directive does not work.
#guard applies .consolidated { intel with circumvention := true }

/-- Art. 13(c): a two-State R&D programme for a new drone. -/
def droneProgramme : CoopProgramme := { memberStates := 2 }
#guard droneProgramme.excluded .consolidated
#guard droneProgramme.excluded .amended2026

/-- Art. 13(c) as amended: a substantial upgrade of an existing frigate class. -/
def frigateUpgrade : CoopProgramme := { memberStates := 3, newProduct := false, substantialUpgrade := true }
#guard !frigateUpgrade.excluded .consolidated
#guard frigateUpgrade.excluded .amended2026

/-- Art. 13(c) as amended: a Member State joining the drone programme after the R&D phase. -/
def lateJoiner : CoopProgramme := { droneProgramme with joinedAfterRnD := true }
#guard !lateJoiner.excluded .consolidated
#guard lateJoiner.excluded .amended2026

/-- Art. 13(c) as amended: follow-up of an R&D project managed and funded by the Union, procured by
    a single Member State. -/
def unionProject : CoopProgramme := { memberStates := 1, unionManaged := true }
#guard !unionProject.excluded .consolidated
#guard unionProject.excluded .amended2026

-- Art. 13(d): local fuel bought for a training exercise outside the Union: excluded only after
-- Directive 2026/2383; for deployed forces in both versions.
#guard !(Exclusion.deployment false true true true).applies .consolidated
#guard (Exclusion.deployment false true true true).applies .amended2026
#guard (Exclusion.deployment true false true true).applies .consolidated
-- Art. 13(d): not where operational needs do not require local operators.
#guard !(Exclusion.deployment true false false true).applies .amended2026

/-- Art. 13(f): sale of surplus tanks by another government. -/
def g2gTanks : Contract := { vehicles with value := 40000000, exclusions := [.governmentToGovernment true] }
#guard !applies .consolidated g2gTanks

-- Art. 13(h): insurance of the fleet is not excluded; a loan is.
#guard !(Exclusion.financial true).applies .consolidated
#guard (Exclusion.financial false).applies .consolidated
-- Art. 13(j): R&D services wholly paid for the ministry's own use are not excluded.
#guard !(Exclusion.researchServices true true).applies .consolidated
#guard (Exclusion.researchServices false true).applies .consolidated

/-! ## 3. Mixed contracts and lots (Arts. 3 and 9) -/

-- Art. 3(1): radar plus ordinary IT, single contract objectively justified.
#guard mixedOutcome .generalDirectives true false == .thisDirective
-- Art. 3(2): defence part plus a part outside every Directive.
#guard mixedOutcome .unregulated true false == .notThisDirective
-- Art. 3(3): a single contract chosen to escape Directive 2014/24.
#guard mixedOutcome .generalDirectives true true == .separateAwards

/-- Art. 9(5)(a): a barracks renovation in lots, two small lots exempted. -/
def barracksLots : List Value.Lot :=
  [⟨5000000, false⟩, ⟨900000, true⟩, ⟨300000, true⟩, ⟨1200000, false⟩]
-- Aggregate EUR 7 400 000, exempt EUR 1 200 000 (16 %): both lots below EUR 1 000 000.
#guard smallLotsOk .consolidated .works barracksLots
#guard !lotCovered .consolidated .works barracksLots ⟨300000, true⟩
#guard lotCovered .consolidated .works barracksLots ⟨1200000, false⟩

/-- Art. 9(5)(b): uniforms in lots, a EUR 200 000 lot exempted. -/
def uniformLots : List Value.Lot := [⟨800000, false⟩, ⟨200000, true⟩]
-- EUR 200 000 exceeds the EUR 80 000 ceiling, but not the EUR 360 000 one after 2026/2383
-- (20 % of EUR 1 000 000 is respected).
#guard !smallLotsOk .consolidated .supplies uniformLots
#guard smallLotsOk .amended2026 .supplies uniformLots

/-! ## 4. Procedures (Arts. 25, 27 and 28) -/

/-- Art. 27(1): a complex command system, the Member State allows the dialogue. -/
def c2System : Circumstances :=
  { type := .supplies, dialogueProvided := true, particularlyComplex := true, otherProceduresFail := true }
#guard available .consolidated c2System .competitiveDialogue
#guard !available .consolidated { c2System with dialogueProvided := false } .competitiveDialogue
-- Art. 25: the open procedure only after Directive 2026/2383.
#guard !available .consolidated c2System .openProcedure
#guard available .amended2026 c2System .openProcedure

-- Art. 28(1)(c): urgent ammunition replenishment in a crisis.
#guard available .consolidated { type := .supplies, ground := some .crisisUrgency } .negotiatedWithoutNotice
-- Art. 28(3)(a): additional deliveries for six years without exceptional circumstances.
#guard !(NegotiatedGround.additionalDeliveries 6 false).allowed .consolidated .supplies
#guard (NegotiatedGround.additionalDeliveries 6 true).allowed .consolidated .supplies
-- Art. 28(3)(b): commodity markets are for supplies only.
#guard !NegotiatedGround.commodityMarket.allowed .consolidated .services
-- Art. 28(4)(b): repetition of maintenance services on 1 March 2026, original concluded on
-- 1 March 2021: still within five years (the anniversary itself); one day later too late.
#guard (NegotiatedGround.repetition ⟨2021, 3, 1⟩ ⟨2026, 3, 1⟩ true false).allowed .consolidated .services
#guard !(NegotiatedGround.repetition ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ true false).allowed .consolidated .services
#guard (NegotiatedGround.repetition ⟨2021, 3, 1⟩ ⟨2026, 3, 2⟩ true false).allowed .amended2026 .services
-- Not disclosed at the first call for competition: never allowed.
#guard !(NegotiatedGround.repetition ⟨2021, 3, 1⟩ ⟨2022, 3, 1⟩ false false).allowed .amended2026 .services
-- Art. 28(4)(b) and Regulation 1182/71: an original contract of 29 February 2024; five years end
-- on 28 February 2029.
#guard withinYears ⟨2024, 2, 29⟩ ⟨2029, 2, 28⟩ 5
#guard !withinYears ⟨2024, 2, 29⟩ ⟨2029, 3, 1⟩ 5

-- Art. 29(2): an eight-year framework agreement is too long today, fine after 2026/2383.
#guard !frameworkTermOk .consolidated 8 false
#guard frameworkTermOk .amended2026 8 false
-- Art. 29(4): only two qualified operators: a two-operator framework is lawful.
#guard multiFrameworkOk 2 false
#guard !multiFrameworkOk 2 true

/-! ## 5. Time limits (Art. 33) -/

/-- Illustrative public holidays (Art. 2 of Regulation 1182/71). -/
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2026, 12, 26⟩, ⟨2027, 1, 1⟩]

-- Art. 33(2): restricted procedure, notice sent Tuesday 1 December 2026: 37 days for requests,
-- earliest deadline Thursday 7 January 2027.
#guard minDays .consolidated .restricted .requests {} == some 37
#guard TimeLimits.earliestDeadlineDate hol ⟨2026, 12, 1⟩ 37 == ⟨2027, 1, 7⟩
#guard compliant hol .consolidated .restricted .requests {} ⟨2026, 12, 1⟩ ⟨2027, 1, 7⟩
#guard !compliant hol .consolidated .restricted .requests {} ⟨2026, 12, 1⟩ ⟨2027, 1, 6⟩
-- Art. 33(4): electronic notices, 30 days.
#guard minDays .consolidated .restricted .requests { electronicNotice := true } == some 30
-- Art. 33(2), (3), (5): tenders 40 days, 35 with electronic access, 22 after a PIN.
#guard minDays .consolidated .restricted .tenders {} == some 40
#guard minDays .consolidated .restricted .tenders { electronicAccess := true } == some 35
#guard minDays .consolidated .restricted .tenders { pin := true, electronicAccess := true } == some 22
-- Art. 33(7): urgency, requests 10 days with electronic notice, tenders 10 days.
#guard minDays .consolidated .negotiatedWithNotice .requests { urgency := true, electronicNotice := true } == some 10
#guard minDays .consolidated .restricted .tenders { urgency := true } == some 10
-- Art. 33(7) does not cover the competitive dialogue.
#guard minDays .consolidated .competitiveDialogue .requests { urgency := true } == some 37
-- No minimum for tenders in the negotiated procedure.
#guard minDays .consolidated .negotiatedWithNotice .tenders {} == none
-- Directive 2026/2383: open procedure 35 days, 30 with electronic access, 10 in urgency.
#guard minDays .amended2026 .openProcedure .tenders {} == some 35
#guard minDays .amended2026 .openProcedure .tenders { electronicAccess := true } == some 30
#guard minDays .amended2026 .openProcedure .tenders { urgency := true, electronicNotice := true } == some 10

-- Art. 33(3): PIN of 1 June 2026, notice of 1 September 2026: valid.
#guard pinValid ⟨2026, 6, 1⟩ ⟨2026, 9, 1⟩
-- Sent only 12 days before the notice: invalid; sent 13 months before: invalid.
#guard !pinValid ⟨2026, 8, 20⟩ ⟨2026, 9, 1⟩
#guard !pinValid ⟨2025, 8, 1⟩ ⟨2026, 9, 1⟩

/-! ## 6. Subcontracting (Arts. 21, 50 to 54) -/

/-- Art. 21(4): the ministry requires 10 % to 30 % to be subcontracted. -/
def range1030 : SubcontractingRange := ⟨1000, 3000⟩
#guard range1030.valid
-- A range up to 35 % is not allowed.
#guard !(SubcontractingRange.valid ⟨1000, 3500⟩)
-- A tenderer offering 25 % or 40 % fulfils it; 5 % does not.
#guard range1030.fulfils 2500
#guard range1030.fulfils 4000
#guard !range1030.fulfils 500
-- Art. 21(5): rejection of a subcontractor on a new criterion is unlawful.
#guard !rejectionLawful false true
-- Art. 50(2): a subsidiary of the prime is not a third party.
#guard !isThirdParty false (dominantInfluencePresumed true false false)

-- Art. 52(1): the ministry imposed Title III (Art. 21(4)); a private prime awards a
-- EUR 600 000 subcontract for electronics: notice.
#guard subcontractRegime .consolidated false true true false .supplies 600000 == .noticeRequired
-- Art. 21(1), 50(1): without Title III imposed, the prime chooses freely.
#guard subcontractRegime .consolidated false false true false .supplies 600000 == .freeChoice
-- Art. 52(7): after 2026/2383 the same subcontract is below EUR 2 000 000.
#guard subcontractRegime .amended2026 false true true false .supplies 600000 == .treatyPrinciples
-- Art. 52(4): conditions of Art. 28 met.
#guard subcontractRegime .consolidated false true true true .supplies 600000 == .noNoticeArt28
-- Art. 50(2): a subcontract to the prime's subsidiary.
#guard subcontractRegime .consolidated false true false false .supplies 600000 == .notThirdParty
-- Art. 54: a State-owned arsenal as prime applies Titles I and II.
#guard subcontractRegime .consolidated true false true false .supplies 600000 == .mainContractRules
-- Art. 53: the prime proves no bidder met the criteria.
#guard mayDeclineToSubcontract true true

/-! ## 7. Security of information and supply (Arts. 22 and 23) -/

/-- Arts. 22 and 23: a classified secure radio contract with the usual clauses. -/
def radioClauses : SecurityClauses :=
  { classified := true, infoMeasuresSpecified := true,
    infoParticulars := [.confidentialityCommitment, .flowDownCommitment],
    supplyRequirements := true, supplyRequirementsSpecified := true,
    supplyParticulars := [.crisisCapacity, .productionMeans] }
#guard radioClauses.art22Ok
#guard radioClauses.art23Ok
-- Art. 22: classified information without specified measures.
#guard !({ radioClauses with infoMeasuresSpecified := false } : SecurityClauses).art22Ok
-- Art. 23 last paragraph: requiring a Member State's export licence commitment.
#guard !({ radioClauses with requiresLicensingCommitment := true } : SecurityClauses).art23Ok

/-! ## 8. Exclusion of candidates (Art. 39) and abnormally low tenders (Art. 49) -/

-- Art. 39(1)(b): final conviction for corruption, known to the ministry.
#guard exclusionOutcome { ground := .corruption, established := true } == .mustExclude
-- With a national derogation for overriding requirements in the general interest.
#guard exclusionOutcome { ground := .corruption, established := true, generalInterestDerogation := true } == .noObligation
-- Art. 39(2)(e): unreliable on the basis of protected intelligence sources: may exclude.
#guard exclusionOutcome { ground := .securityRisk, established := true } == .mayExclude
#guard Ground.securityRisk.evidence == .noSpecificRule
#guard Ground.taxes.evidence == .certificate
#guard Ground.professionalOffence.evidence == .judicialRecord

-- Art. 49, C-669/20: a single tender suspected of being abnormally low must be verified.
#guard mustVerifyAbnormallyLow true 1 false
-- Art. 49(3): State aid proved lawful: no rejection on that ground.
#guard !mayRejectAbnormallyLow true true true true
#guard mayRejectAbnormallyLow true true true false

/-! ## 9. Standstill (Arts. 57 and 58) -/

/-- A Member State counting under Regulation 1182/71 with the 15-day rule for other means. -/
def ms : Remedies.Transposition := { holidays := hol }

/-- Award decision of Monday 7 December 2026 by e-mail. -/
def emailDec7 : Remedies.Communication := { sent := ⟨2026, 12, 7⟩, received := ⟨2026, 12, 7⟩, means := .electronic }

/-- An open competition award (a contract notice was required). -/
def openAward : AwardFacts := {}

-- Art. 57(2): the period runs from 8 December; signature on 18 December, not on 17 December.
#guard !mayConclude .consolidated ms openAward emailDec7 ⟨2026, 12, 17⟩
#guard mayConclude .consolidated ms openAward emailDec7 ⟨2026, 12, 18⟩
-- Art. 58(b): sole tenderer, no concerned candidates: no standstill.
#guard mayConclude .consolidated ms { soleTenderer := true } emailDec7 ⟨2026, 12, 8⟩
-- Art. 58(a): negotiated procedure without notice under Art. 28.
#guard mayConclude .consolidated ms { noticeRequired := false } emailDec7 ⟨2026, 12, 8⟩
-- Art. 58(c) as amended: call-off under a dynamic purchasing system.
#guard !mayConclude .consolidated ms { dpsCallOff := true } emailDec7 ⟨2026, 12, 8⟩
#guard mayConclude .amended2026 ms { dpsCallOff := true } emailDec7 ⟨2026, 12, 8⟩

end EuLaw.Procurement.DefenceProcurement.Tests
