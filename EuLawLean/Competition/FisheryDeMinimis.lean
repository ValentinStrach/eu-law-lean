import EuLawLean.Competition.MergerThresholds
import EuLawLean.Agriculture.POSEI

/-!
# Fisheries de minimis aid under Commission Regulation (EU) No 717/2014

Original ELI: <https://eur-lex.europa.eu/eli/reg/2014/717/oj>. Consolidated version checked on
CELLAR on 12 December 2026: <https://eur-lex.europa.eu/eli/reg/2014/717/2023-10-25/eng>,
02014R0717-20231025, including Regulations 2020/2008, 2022/2514 and 2023/2391. The original
act's corrigendum 32014R0717R(01) concerns the Maltese language version.
The individual ceiling, national caps and primary-production scope below use the version
applicable from 25 October 2023: <https://eur-lex.europa.eu/eli/reg/2023/2391/oj>.

The assessment concerns new aid for the primary production of fishery and aquaculture products.
Amounts are euro cents. Each award is a distinct grant, attributed to the single undertaking
under Art. 2(2), including indirect control and the merger/split rules of Art. 3(8)-(9).
These attribution findings, the classification of the product under Regulation 1379/2013,
and gross grant equivalents discounted to the grant date for instalments (Art. 3(6)) are inputs.
An earlier lawful award can count even when granted before the current rules.

A positive result establishes the modelled scope, dates and two ceilings. It leaves out
transparency of individual instruments (Art. 4), cross-regime and same-cost cumulation
(Art. 5), notification/declaration content and other monitoring obligations (Art. 6).
The general de minimis route for the non-fishery activities of mixed undertakings in Art. 1(2)
and assessments under earlier rules (Art. 7(1)-(3)) are outside this model.
-/

namespace EuLaw.Competition.FisheryDeMinimis

open EuLaw.Time
open EuLaw.Agriculture.POSEI (Region)

/-- Art. 3(3) and Annex. The UK entry applies only to measures within the Northern Ireland
arrangements. Their application to the measure is an input. -/
inductive Jurisdiction where
  | memberState (state : MemberState)
  | ukAsRegardsNorthernIreland
  deriving DecidableEq, Repr

/-- Art. 3(3), Annex. The table gives whole euros, including the zero entry for Luxembourg.
Convert once to cents for comparison with the unrounded grant ledger. -/
def nationalCapCents (jurisdiction : Jurisdiction) : Nat :=
  let euros := match jurisdiction with
    | .memberState .BE => 4_496_000
    | .memberState .BG => 760_118
    | .memberState .CZ => 1_208_000
    | .memberState .DK => 20_688_000
    | .memberState .DE => 22_208_000
    | .memberState .EE => 1_572_000
    | .memberState .IE => 11_969_529
    | .memberState .EL => 25_343_906
    | .memberState .ES => 66_336_000
    | .memberState .FR => 56_551_178
    | .memberState .HR => 6_372_370
    | .memberState .IT => 38_524_000
    | .memberState .CY => 1_324_372
    | .memberState .LV => 1_780_000
    | .memberState .LT => 3_328_000
    | .memberState .LU => 0
    | .memberState .HU => 846_353
    | .memberState .MT => 4_234_963
    | .memberState .NL => 13_633_923
    | .memberState .AT => 613_703
    | .memberState .PL => 16_532_000
    | .memberState .PT => 11_786_313
    | .memberState .RO => 1_443_731
    | .memberState .SI => 396_000
    | .memberState .SK => 344_000
    | .memberState .FI => 3_149_148
    | .memberState .SE => 7_544_000
    | .ukAsRegardsNorthernIreland => 1_206_336
  euros * 100

/-- Art. 3(2a) and Art. 6(2). A qualifying register contains complete information on all
de minimis aid granted by any authority in the jurisdiction. Coverage for three fiscal years
ends the separate Art. 6(1) procedure. -/
inductive Register where
  | absentOrIncomplete | completeUnderThreeFiscalYears | completeThreeFiscalYearsOrMore
  deriving DecidableEq, Repr

/-- Art. 3(2)-(2a). A Member State must opt into the EUR 40,000 ceiling and have a
qualifying national central register. A complete register alone leaves the EUR 30,000 default. -/
def individualCapCents (optedForHigherCeiling : Bool) (register : Register) : Nat :=
  if optedForHigherCeiling && register != .absentOrIncomplete then 4_000_000 else 3_000_000

/-- Art. 6(1)-(2). Written or electronic notice and a declaration still apply until a
complete central register covers three fiscal years, including in an opting-in Member State. -/
def noticeAndDeclarationRequired (register : Register) : Bool :=
  register != .completeThreeFiscalYearsOrMore

/-- Art. 2(1)(a)-(c). The product must be a fishery or aquaculture product within
Regulation 1379/2013. Preparation on farm or on board must be necessary for first sale. -/
inductive Operation where
  | fishingRearingOrCultivation | onFarmOrBoardPreparationForFirstSale | firstSaleToResellerOrProcessor
  | subsequentProcessingOrMarketing | other
  deriving DecidableEq, Repr

/-- Art. 2(1)(b)-(c). Later processing and marketing fall outside this primary-production route. -/
def Operation.isPrimary : Operation → Bool
  | .fishingRearingOrCultivation | .onFarmOrBoardPreparationForFirstSale
  | .firstSaleToResellerOrProcessor => true
  | .subsequentProcessingOrMarketing | .other => false

/-- Art. 1(1)(a)-(k). A measure may satisfy several descriptions. For cessation the cross-act
finding applies Art. 20 or Art. 21 of Regulation 2021/1139 as appropriate. For restocking,
the Union conservation measure must explicitly provide for it. -/
inductive Restriction where
  | priceOrQuantityPurchasedOrMarketed | directlyExportLinked | domesticOverImportedGoods
  | vesselPurchase | mainOrAncillaryEngineModernisationOrReplacement | increasedCapacityOrFishFinding
  | vesselConstructionOrImport
  | cessation (meetsApplicableEMFAFConditions : Bool)
  | exploratoryFishing | businessOwnershipTransfer
  | directRestocking (explicitUnionConservationMeasure experimental : Bool)
  deriving DecidableEq, Repr

/-- Art. 1(1)(a)-(k), (4). The short-vessel exception disapplies only points (d) through (g).
Export-linked aid concerns quantities exported, a distribution network, or current export
expenditure, including exports to another Member State. -/
def Restriction.bars (shortVesselInOutermostRegion : Bool) : Restriction → Bool
  | .vesselPurchase | .mainOrAncillaryEngineModernisationOrReplacement
  | .increasedCapacityOrFishFinding | .vesselConstructionOrImport => !shortVesselInOutermostRegion
  | .cessation meetsConditions => !meetsConditions
  | .directRestocking conservation experimental => !(conservation || experimental)
  | .priceOrQuantityPurchasedOrMarketed | .directlyExportLinked | .domesticOverImportedGoods
  | .exploratoryFishing | .businessOwnershipTransfer => true

/-- Art. 1(1),(3)-(4) and Art. 2(1)(d). An agricultural primary producer receiving fisheries aid
must keep the aid from benefiting agricultural primary production by appropriate means. -/
structure Measure where
  operation : Operation
  coveredFisheryProduct : Bool
  restrictions : List Restriction := []
  alsoPrimaryAgriculture : Bool := false
  agricultureExcludedFromAid : Bool := false
  mainRegistrationIn : Option Region := none
  activeIn : List Region := []
  overallVesselLengthCm : Option Nat := none
  deriving Repr

/-- Art. 1(4), Art. 2(1)(d). Main registration and activity must be in the same Art. 349
outermost region. The vessel must measure strictly less than 12 m overall. -/
def Measure.shortVesselException (m : Measure) : Bool :=
  match m.mainRegistrationIn, m.overallVesselLengthCm with
  | some region, some length => m.activeIn.contains region && decide (0 < length ∧ length < 1200)
  | _, _ => false

/-- Art. 1(1),(3)-(4) and Art. 2(1). Agricultural separation is necessary for mixed
fishery/agricultural producers even when the aid concerns a qualifying short vessel. -/
def Measure.withinFisheryScope (m : Measure) : Bool :=
  m.coveredFisheryProduct && m.operation.isPrimary &&
  (!m.alsoPrimaryAgriculture || m.agricultureExcludedFromAid) &&
  !m.restrictions.any (Restriction.bars m.shortVesselException)

/-- Art. 3(2)-(5). Four successive fiscal year starts of the undertaking assessed in the
granting jurisdiction. Actual accounting periods are supplied, allowing a non-January start or
a short accounting year. The oldest start is inclusive; awards after the grant are excluded. -/
structure FiscalYears where
  twoYearsAgo : Date
  previous : Date
  current : Date
  next : Date
  deriving Repr

/-- Art. 3(5). Reject unordered boundaries or a proposed grant outside the current fiscal year.
Inputs are valid civil dates delimiting successive accounting periods. -/
def FiscalYears.applies (y : FiscalYears) (grantDate : Date) : Bool :=
  decide (y.twoYearsAgo < y.previous ∧ y.previous < y.current ∧
    y.current ≤ grantDate ∧ grantDate < y.next)

/-- Art. 3(2)-(5) and Art. 6(1). An award granted during the current or two prior fiscal years.
The same period, established for the undertaking being assessed, is used for both caps. -/
def FiscalYears.counts (y : FiscalYears) (assessment earlier : Date) : Bool :=
  decide (y.twoYearsAgo ≤ earlier ∧ earlier ≤ assessment)

/-- Art. 3(4),(6). The date is when the legal right is conferred, irrespective of payment.
For past entries, chargeable cents are the amount previously counted under Art. 6(1)-(2). -/
structure Award where
  jurisdiction : Jurisdiction
  singleUndertaking : Nat
  grantDate : Date
  cents : Nat
  deriving Repr

/-- Art. 6(1)-(2). A varying-amount scheme may notify its fixed maximum in place of
the actual grant. Where this option applies, add the difference between the maximum and the
actual gross grant equivalent. The same fixed sum counts against both ceilings. The option
in paragraph 1 ceases to apply when the complete register covers three fiscal years. -/
def chargeableAward (proposed : Award) (register : Register) (extraToNotifiedMaximumCents : Nat) :
    Award :=
  { proposed with cents := proposed.cents +
      (if noticeAndDeclarationRequired register then extraToNotifiedMaximumCents else 0) }

/-- Art. 3(2)-(3). Amounts in cents for the single undertaking and all undertakings
in the granting jurisdiction, respectively. -/
structure Totals where
  undertaking : Nat
  national : Nat
  deriving DecidableEq, Repr

/-- Art. 3(2)-(3). Add the new chargeable award exactly once. Historical entries in the
same jurisdiction and window count nationally, including awards to unrelated undertakings. -/
def totalsWithProposed (prior : List Award) (years : FiscalYears) (proposed : Award) : Totals :=
  prior.foldl (fun totals a =>
    if a.jurisdiction == proposed.jurisdiction && years.counts proposed.grantDate a.grantDate then
      { undertaking := totals.undertaking +
          (if a.singleUndertaking == proposed.singleUndertaking then a.cents else 0)
        national := totals.national + a.cents }
    else totals) ⟨proposed.cents, proposed.cents⟩

/-- Art. 8. The original Regulation entered into force on 1 July 2014. -/
def entryIntoForce : Date := ⟨2014, 7, 1⟩

/-- Art. 8 as amended by Regulation 2023/2391, and Art. 7(4). The current rules operate from
25 October 2023 until 31 December 2029, with six further months for qualifying existing schemes. -/
def currentRulesApply (date : Date) (underContinuingQualifyingScheme : Bool) : Bool :=
  decide ((⟨2023, 10, 25⟩ : Date) ≤ date) &&
    (decide (date ≤ (⟨2029, 12, 31⟩ : Date)) ||
     (underContinuingQualifyingScheme && decide (date ≤ (⟨2030, 6, 30⟩ : Date))))

/-- Arts. 1 to 3, Art. 6(1)-(3), Art. 7(4) and Art. 8. Check the entire proposed gross
grant against both ceilings. Pass zero for the notified top-up unless the Art. 6(1) option
was exercised. Historical ledger entries carry the basis applicable when each was granted. -/
def passesFisheryCeilingCheck (measure : Measure) (years : FiscalYears) (prior : List Award)
    (proposed : Award) (optedForHigherCeiling : Bool) (register : Register)
    (extraToNotifiedMaximumCents : Nat := 0) (underContinuingQualifyingScheme : Bool := false) : Bool :=
  let totals := totalsWithProposed prior years
    (chargeableAward proposed register extraToNotifiedMaximumCents)
  measure.withinFisheryScope && currentRulesApply proposed.grantDate underContinuingQualifyingScheme &&
  years.applies proposed.grantDate &&
  decide (totals.undertaking ≤ individualCapCents optedForHigherCeiling register ∧
    totals.national ≤ nationalCapCents proposed.jurisdiction)

/-- Art. 3(2a), Art. 6(2). The higher ceiling requires both a State decision and
a complete national central register. -/
theorem higher_ceiling_iff (opted : Bool) (register : Register) :
    individualCapCents opted register = 4_000_000 ↔
      opted = true ∧ register ≠ .absentOrIncomplete := by
  cases opted <;> cases register <;> decide

/-- Art. 3(2)-(5). A grant from a different jurisdiction or outside the assessed fiscal
period contributes nothing to either total, even if the enterprise identifiers match. -/
theorem unrelated_period_or_state (prior : List Award) (years : FiscalYears) (p a : Award)
    (h : a.jurisdiction ≠ p.jurisdiction ∨ years.counts p.grantDate a.grantDate = false) :
    totalsWithProposed (a :: prior) years p = totalsWithProposed prior years p := by
  rcases h with state | period <;> simp_all [totalsWithProposed, List.foldl_cons]

/-- Art. 3(7). If either ceiling is exceeded, no part of the new award passes this check. -/
theorem excess_fails (m : Measure) (years : FiscalYears) (prior : List Award) (p : Award)
    (opted : Bool) (r : Register) (extra : Nat) (scheme : Bool)
    (h : let t := totalsWithProposed prior years (chargeableAward p r extra)
      individualCapCents opted r < t.undertaking ∨ nationalCapCents p.jurisdiction < t.national) :
    passesFisheryCeilingCheck m years prior p opted r extra scheme = false := by
  dsimp only at h
  rcases h with over | over <;> simp [passesFisheryCeilingCheck, Nat.not_le.mpr over]

end EuLaw.Competition.FisheryDeMinimis
