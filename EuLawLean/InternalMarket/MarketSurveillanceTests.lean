import EuLawLean.InternalMarket.MarketSurveillance

/-!
# Regulation (EU) 2019/1020 (market surveillance): tests

Realistic cases run through `EuLaw.InternalMarket.MarketSurveillance`: the dated Annex I and
Annex II, the economic operator in the Union for goods sold online from third countries,
fulfilment service providers, online interface measures, market surveillance measures and the
right to be heard, mutual assistance, and customs suspension, release and refusal.
-/

namespace EuLaw.InternalMarket.MarketSurveillanceTests

open EuLaw.Time EuLaw.InternalMarket.MarketSurveillance

-- Fixtures: today, and national holidays around Christmas 2026.
def today : Date := ⟨2026, 12, 11⟩
def hol : List Date := [⟨2026, 12, 25⟩, ⟨2027, 1, 1⟩]

/-! ## Dates (Art. 44) -/

-- Art. 44: entry into force 15 July 2019, application 16 July 2021, the Network from 2021.
#guard inForce == ⟨2019, 7, 15⟩
#guard appliesFrom 4 == ⟨2021, 7, 16⟩
#guard appliesFrom 36 == ⟨2021, 1, 1⟩
#guard articleApplies 26 ⟨2021, 7, 16⟩
#guard !articleApplies 26 ⟨2021, 7, 15⟩
-- Art. 13(1): a strategy adopted on 16 July 2022 must be renewed by 16 July 2026.
#guard nextStrategyDue firstStrategyDeadline == ⟨2026, 7, 16⟩
-- Art. 42(1): first evaluation by 31 December 2026.
#guard evaluationDue 0 == ⟨2026, 12, 31⟩
-- Art. 25(6): 2026 statistics by 31 March 2027, Commission report by 30 June 2027.
#guard statisticsDeadline 2026 == ⟨2027, 3, 31⟩
#guard commissionReportDeadline 2026 == ⟨2027, 6, 30⟩

/-! ## Scope and Annex I (Art. 2) -/

-- Annex I: toys, radio equipment, medical devices and tobacco products are covered.
#guard (scope today { acts := [.dir 2009 48] }).general
#guard (scope today { acts := [.dir 2014 53] }).general
#guard (scope today { acts := [.reg 2017 745] }).general
#guard (scope today { acts := [.dir 2014 40] }).general
-- Art. 2(1): a product under the general product safety Regulation only is outside the
-- general rules, but within the import controls of Arts. 25 to 28 (Art. 2(2)).
#guard scope today { acts := [.reg 2023 988] } == ⟨false, true⟩
-- Art. 2(2): specific Union rules on import controls displace Arts. 25 to 28.
#guard !(scope today { acts := [.dir 2009 48], specificEntryControls := true }).entryControls
-- Annex I point 75: packaging (Regulation 2025/40) only from 12 August 2026.
#guard !(annexIActs ⟨2026, 8, 11⟩).contains (.reg 2025 40)
#guard (annexIActs ⟨2026, 8, 12⟩).contains (.reg 2025 40)
-- Annex I point 72: the Cyber Resilience Act only from 11 December 2027.
#guard !(annexIActs today).contains (.reg 2024 2847)
#guard (annexIActs ⟨2027, 12, 11⟩).contains (.reg 2024 2847)
-- Annex I point 72 (Regulation 2025/14): non-road mobile machinery from 29 January 2028.
#guard !(annexIActs ⟨2028, 1, 28⟩).contains (.reg 2025 14)
#guard (annexIActs ⟨2028, 1, 29⟩).contains (.reg 2025 14)
-- Annex I has 73 entries today and 75 from 29 January 2028.
#guard (annexI today).length == 73
#guard (annexI ⟨2028, 1, 29⟩).length == 75

/-! ## Making available (Arts. 3, 6) -/

-- Art. 6: a webshop in Shenzhen shipping to France and advertising in French targets the
-- Union; a shop that does not direct its activities to any Member State does not.
#guard isMakingAvailable { distanceSale := true, directedAtMemberState := true }
#guard !isMakingAvailable { distanceSale := true, directedAtMemberState := false }
-- Art. 3(1): free samples in the course of business are still made available.
#guard isMakingAvailable { freeOfCharge := true }
-- Art. 3(1): a private sale is not.
#guard !isMakingAvailable { commercial := false }

/-! ## Fulfilment service providers (Art. 3(11)) -/

-- A warehouse that stores, packs and ships for marketplace sellers.
#guard isFulfilmentServiceProvider { services := [.warehousing, .packaging, .dispatching] }
-- Warehousing only is not enough.
#guard !isFulfilmentServiceProvider { services := [.warehousing] }
-- The same service listed twice still counts once.
#guard !isFulfilmentServiceProvider { services := [.warehousing, .warehousing] }
-- A parcel delivery company is excluded.
#guard !isFulfilmentServiceProvider
  { services := [.addressing, .dispatching], postalParcelOrFreight := true }

/-! ## The economic operator in the Union (Art. 4) -/

-- Fixtures: supply chains for a toy made in China.
def directSale : SupplyChain := {}
def withImporter : SupplyChain := { importer := true }
def withFulfilment : SupplyChain := { fulfilmentInUnion := true }
def withRepresentative : SupplyChain :=
  { arMandate := some [.verifyDocumentation, .provideInformation, .informOfRisk, .cooperate] }
def euMaker : SupplyChain := { manufacturerInUnion := true, fulfilmentInUnion := true }

-- Art. 4(1): direct sale by post without anyone in the Union: the toy may not be placed.
#guard !mayBePlaced today [.dir 2009 48] directSale
-- Art. 4(2)(b), (c), (d): an importer, a representative or a fulfilment centre suffices.
#guard mayBePlaced today [.dir 2009 48] withImporter
#guard mayBePlaced today [.dir 2009 48] withRepresentative
#guard mayBePlaced today [.dir 2009 48] withFulfilment
-- Art. 4(2)(d): the fulfilment centre is not the operator when the maker is in the Union.
#guard !eligible euMaker .fulfilmentServiceProvider
#guard eligible withFulfilment .fulfilmentServiceProvider
-- Art. 4(2)(c), 5(1): a representative mandated only for documentation does not qualify.
#guard !arQualifies { arMandate := some [.verifyDocumentation] }
-- Art. 4(3)(a): without a declaration of conformity, the documentation task drops out.
#guard (tasks false).length == 3
-- Art. 4(5): batteries are covered from 18 February 2024, not before.
#guard !mayBePlaced ⟨2024, 2, 18⟩ [.reg 2023 1542] directSale
#guard mayBePlaced ⟨2024, 2, 17⟩ [.reg 2023 1542] directSale
-- Art. 4(5): lifts (Directive 2014/33/EU) are in Annex I but not in Art. 4(5).
#guard mayBePlaced today [.dir 2014 33] directSale
-- Art. 44: Art. 4 did not apply before 16 July 2021.
#guard mayBePlaced ⟨2021, 7, 15⟩ [.dir 2009 48] directSale

/-! ## Online interfaces (Arts. 7(2), 14(4)(k)) -/

-- Art. 7(2): a marketplace must cooperate on a specific request about a listed product.
#guard isspMustCooperate true true true
-- Art. 14(4)(k)(i): a serious risk with no other means: removal or warning first.
#guard onlineMeasure ⟨true, false, false, false⟩ == .removeContentOrWarn
-- Art. 14(4)(k)(ii): the seller ignored the request: access is restricted.
#guard onlineMeasure ⟨true, false, true, false⟩ == .restrictAccess
-- Not for a mere risk, nor where other effective means exist.
#guard onlineMeasure ⟨false, false, true, false⟩ == .none
#guard onlineMeasure ⟨true, true, true, false⟩ == .none
-- Art. 14(4): a national law without the cover identity purchase power falls short.
#guard !powersSufficient (minimumPowers.filter (· != .coverIdentitySamples))
#guard powersSufficient minimumPowers

/-! ## Risk and measures (Arts. 16, 19, 20) -/

-- Fixtures: a choking hazard needing rapid intervention, and a labelling defect.
def chokingHazard : RiskAssessment :=
  { beyondAcceptable := true, requiresRapidIntervention := true, higherSafetyFeasible := true }
def minorRisk : RiskAssessment := { beyondAcceptable := true }

#guard classify chokingHazard == .serious
#guard classify minorRisk == .risk
#guard classify {} == .noRisk
-- Art. 19(2): "a safer design exists" alone does not create a serious risk.
#guard classify { higherSafetyFeasible := true, lessRiskyAlternatives := true } == .noRisk
-- Art. 19(1): with no other effective means, withdrawal or recall.
#guard (seriousRiskMeasures false).contains .withdrawOrRecall
#guard !(seriousRiskMeasures true).contains .withdrawOrRecall
-- Art. 20: cross-border measures notified; the system is Safety Gate after 13 December 2024.
#guard mustNotifyMeasure true true
#guard !mustNotifyMeasure true false
#guard alertSystem ⟨2024, 12, 12⟩ == .rapex
#guard alertSystem today == .safetyGate
-- Art. 16(4): a warning label can be required for a risk to children only.
#guard mayRequire true .warnings
#guard !mayRequire false .alertEndUsers
-- Art. 16(5): the operator ignored the request: the authority acts itself.
#guard authorityMustAct { nonConformity := true } true false
#guard !authorityMustAct { nonConformity := true } false false
-- Art. 11(9): presumption of non-compliance unless the other authority found otherwise.
#guard presumedNonCompliant true false
#guard !presumedNonCompliant true true

/-! ## Right to be heard (Art. 18) -/

-- Invitation on Tuesday 1 December 2026: ten working days end on Tuesday 15 December.
#guard hearingPeriodEnd [] ⟨2026, 12, 1⟩ == (⟨2026, 12, 15⟩ : Date).toDays
#guard procedureLawful [] { invited := some ⟨2026, 12, 1⟩, takenOn := (⟨2026, 12, 16⟩ : Date).toDays }
#guard !procedureLawful [] { invited := some ⟨2026, 12, 1⟩, takenOn := (⟨2026, 12, 15⟩ : Date).toDays }
-- Art. 18(3): urgent recall without prior hearing, reviewed afterwards.
#guard procedureLawful [] { takenOn := today.toDays, urgent := true }
#guard reviewAfterwards { takenOn := today.toDays, urgent := true }
-- Art. 18(1): grounds must be stated.
#guard !procedureLawful [] { takenOn := today.toDays, urgent := true, groundsStated := false }

/-! ## Mutual assistance (Arts. 22 to 24) -/

-- Art. 22(2): a request received on Friday 4 December 2026 is due by Monday 4 January 2027
-- (30 days end on Sunday 3 January).
#guard infoDeadline hol ⟨2026, 12, 4⟩ == (⟨2027, 1, 4⟩ : Date).toDays
#guard mayRefuseInformation true false
#guard !mayRefuseEnforcement false false false
-- Art. 24(6): no agreement on languages: the request goes in German, the reply in Italian.
#guard requestLanguage none "de" == "de"
#guard replyLanguage none "it" == "it"
#guard requestLanguage (some "en") "de" == "en"

/-! ## Products entering the Union market (Arts. 26 to 28) -/

-- Fixtures: a CE marking affixed by a distributor, and a parcel with no EU operator details.
def ceByDistributor : Accreditation.CEAffixing := { affixedBy := .distributor }
def noLabel : OperatorLabel := { carrier := none }

-- Art. 26(1)(c): a CE marking affixed by a distributor is false; a regular one is not.
#guard mustSuspend today [.dir 2009 48] { ceMarking := some ceByDistributor }
#guard !mustSuspend today [.dir 2009 48] { ceMarking := some {} }
-- Art. 26(1)(c): CE marking on a product whose legislation does not provide for it.
#guard mustSuspend today [.reg 2009 1223] { ceMarking := some { legislationProvidesCE := false } }
-- Art. 26(1)(d): a toy parcel without the EU operator's details is suspended; a cosmetic
-- product (outside Art. 4(5)) is not, on that ground.
#guard suspensionGrounds today [.dir 2009 48] { operatorLabel := noLabel } == [.noOperatorDetails]
#guard !mustSuspend today [.reg 2009 1223] { operatorLabel := noLabel }
-- Art. 26(1)(a), (e): several grounds at once.
#guard (suspensionGrounds today [.dir 2009 48] { documentationProblem := true, otherCause := true }).length == 2

-- Art. 27: suspension on Thursday 10 December 2026: the four working days end on Wednesday
-- 16 December.
def susp : Suspension := { suspendedOn := ⟨2026, 12, 10⟩ }
#guard maintainDeadline [] susp == (⟨2026, 12, 16⟩ : Date).toDays
#guard !mustRelease [] susp (⟨2026, 12, 16⟩ : Date).toDays
#guard mustRelease [] susp (⟨2026, 12, 17⟩ : Date).toDays
-- Art. 27(a): a request to maintain on 16 December keeps the goods at the border.
#guard !mustRelease [] { susp with maintainRequest := some (⟨2026, 12, 16⟩ : Date).toDays } (⟨2026, 12, 20⟩ : Date).toDays
-- Art. 27(b): approval on 14 December releases at once.
#guard mustRelease [] { susp with approval := some (⟨2026, 12, 14⟩ : Date).toDays } (⟨2026, 12, 14⟩ : Date).toDays
-- Art. 27: unpaid duties (other formalities) block release.
#guard !mustRelease [] { susp with formalitiesFulfilled := false } (⟨2026, 12, 20⟩ : Date).toDays
-- Art. 27(a) over Christmas: suspension on Wednesday 23 December 2026; with 25 December and
-- 1 January as holidays, the fourth working day is Wednesday 30 December.
def xmas : Suspension := { suspendedOn := ⟨2026, 12, 23⟩ }
#guard maintainDeadline hol xmas == (⟨2026, 12, 30⟩ : Date).toDays
#guard maintainDeadline [] xmas == (⟨2026, 12, 29⟩ : Date).toDays

-- Art. 28: serious risk: dangerous product notice; non-compliance only: not in conformity.
#guard refusalNotice (classify chokingHazard) true == some .dangerousProduct
#guard refusalNotice (classify minorRisk) true == some .notInConformity
#guard refusalNotice .noRisk false == none
#guard !mustRelease [] { susp with refused := true } (⟨2026, 12, 20⟩ : Date).toDays
-- Art. 28(3): the goods are declared for export instead: notice carried over.
#guard noticeOnOtherProcedure (some .dangerousProduct) false
-- Art. 28(4): destruction at the declarant's cost.
#guard destructionAllowed true true
#guard destructionCostBearer == .declarant

/-! ## Penalties (Art. 41, Annex II) -/

-- Annex II: crystal glass relies on Art. 41; packaging Directive 94/62/EC no longer from
-- 12 August 2026; toys (with their own penalties) never.
#guard penaltiesUnderThisRegulation today (.dir 1969 493)
#guard penaltiesUnderThisRegulation ⟨2026, 8, 11⟩ (.dir 1994 62)
#guard !penaltiesUnderThisRegulation ⟨2026, 8, 12⟩ (.dir 1994 62)
#guard !penaltiesUnderThisRegulation today (.dir 2009 48)
#guard (annexII today).length == 18
#guard (annexII ⟨2028, 9, 1⟩).length == 16

end EuLaw.InternalMarket.MarketSurveillanceTests
