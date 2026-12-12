import EuLawLean.Competition.MergerThresholds
import EuLawLean.IP.PlantVariety

/-!
# Agricultural de minimis aid under Commission Regulation (EU) No 1408/2013

Original ELI: <https://eur-lex.europa.eu/eli/reg/2013/1408/oj>.
Consolidated text checked against CELLAR on 12 December 2026:
<https://eur-lex.europa.eu/eli/reg/2013/1408/2024-12-16/eng> (02013R1408-20241216).
Regulation 2024/3118 replaced the ceilings, rolling period and Annex. The consolidation
incorporates Regulation 2025/1989, applicable from 16 December 2024, including the corrected
EUR 65.37 million Northern Ireland amount: <https://eur-lex.europa.eu/eli/reg/2025/1989/oj>.

The unit is one euro cent. The proposed award and each historical award have a legally
established gross grant equivalent, discounted to the grant date for instalments (Art. 3(6)-(7)).
Dates are valid civil dates. The aid ledger contains all distinct agricultural de minimis awards
by the authorities concerned, including awards under earlier versions. A reorganisation requires
the caller to attribute each grant under Art. 3(9)-(10), retaining predecessor awards after a
merger and allocating a split award only once across successors. Identifiers and control links
refer to the enterprises relevant in the granting jurisdiction at assessment.

The decision checks the agricultural sector, current dates and both ceilings. It does not
certify an exemption: the valuation and transparency of non-cash instruments (Art. 4),
cumulation with other aid (Art. 5), verification, declarations and reporting (Arts. 6 and 7)
require separate checks. In particular a farm's non-agricultural activities are not automatically
eligible for aid under another regulation. Earlier individual awards are protected under the
rules applicable when granted (Art. 7(3a)); this model does not assess them retrospectively.
-/

namespace EuLaw.Competition.AgriculturalDeMinimis

open EuLaw.Time

/-- Art. 3(3) and Annex. The UK entry is only for aid within the Northern Ireland arrangements.
Whether these arrangements apply to the measure is a territorial input. -/
inductive GrantingJurisdiction where
  | memberState (state : MemberState)
  | ukInRespectOfNorthernIreland
  deriving DecidableEq, Repr

/-- Art. 3(3), Annex. The published figures are hundredths of a million euros:
one table unit equals EUR 10,000, or 1,000,000 cents. -/
def nationalCapCents (jurisdiction : GrantingJurisdiction) : Nat :=
  let hundredthsOfMillion := match jurisdiction with
    | .memberState .BE => 22_623
    | .memberState .BG => 11_384
    | .memberState .CZ => 14_128
    | .memberState .DK => 26_065
    | .memberState .DE => 141_542
    | .memberState .EE => 2_697
    | .memberState .IE => 22_786
    | .memberState .EL => 26_488
    | .memberState .ES => 122_006
    | .memberState .FR => 182_007
    | .memberState .HR => 5_925
    | .memberState .IT => 137_567
    | .memberState .CY => 1_645
    | .memberState .LV => 3_845
    | .memberState .LT => 8_170
    | .memberState .LU => 1_128
    | .memberState .HU => 19_962
    | .memberState .MT => 270
    | .memberState .NL => 68_095
    | .memberState .AT => 19_556
    | .memberState .PL => 68_285
    | .memberState .PT => 21_427
    | .memberState .RO => 44_718
    | .memberState .SI => 3_011
    | .memberState .SK => 5_689
    | .memberState .FI => 9_945
    | .memberState .SE => 14_840
    | .ukInRespectOfNorthernIreland => 6_537
  hundredthsOfMillion * 1_000_000

/-- Art. 1(1)-(3) and Art. 2(1). The classification concerns the activity being aided.
Agricultural primary production is of Annex I TFEU products excluding fishery and aquaculture
products covered by Regulation 1379/2013. -/
inductive Activity where
  | primaryAgriculture | activityUnderGeneralRegulation | primaryFisheryOrAquaculture | other
  deriving DecidableEq, Repr

/-- Art. 1(2)-(3). For an undertaking active in agriculture, a reference to another regulation
is conditional on ensuring that its agricultural primary production does not benefit from aid
under that regulation. The authority may use a separation of activities or a distinction of costs.
These referrals do not test the other regulation's conditions. -/
inductive SectorRoute where
  | agricultural | referToGeneral | referToFisheries | outsideModelledRoutes
  deriving DecidableEq, Repr

/-- Art. 1(1)-(3). Only the agricultural route enters the agricultural ceiling decision. -/
def sectorRoute (activity : Activity) (agricultureExcludedFromOtherAid : Bool) : SectorRoute :=
  match activity with
  | .primaryAgriculture => .agricultural
  | .activityUnderGeneralRegulation =>
    if agricultureExcludedFromOtherAid then .referToGeneral else .outsideModelledRoutes
  | .primaryFisheryOrAquaculture =>
    if agricultureExcludedFromOtherAid then .referToFisheries else .outsideModelledRoutes
  | .other => .outsideModelledRoutes

/-- Art. 1(1)(a)-(c). The price/quantity test concerns products put on the market. Export aid
is aid directly linked to quantities exported, a distribution network, or other current export
expenditure, including exports to another Member State. Merely exporting is not such a link. -/
structure Measure where
  activity : Activity
  fixedByMarketedPriceOrQuantity : Bool := false
  directlyExportLinked : Bool := false
  contingentOnDomesticOverImportedGoods : Bool := false
  agricultureExcludedFromOtherAid : Bool := false
  deriving Repr

/-- Art. 1(1). Positive activity qualification and all three exclusions for the proposed aid. -/
def Measure.withinAgriculturalScope (m : Measure) : Bool :=
  sectorRoute m.activity m.agricultureExcludedFromOtherAid == .agricultural &&
  !m.fixedByMarketedPriceOrQuantity && !m.directlyExportLinked &&
  !m.contingentOnDomesticOverImportedGoods

/-- Art. 2(2)(a)-(d). The third criterion requires the right under a contract or constitutional
document; the fourth requires a shareholder/member with sole majority control by agreement.
Other ties include a minority shareholding alone or a shared public body alone (recital 4). -/
inductive Relationship where
  | majorityVotingRights | majorityBoardAppointmentOrRemoval | contractualOrStatutoryDominance
  | soleMajorityByShareholderAgreement | otherTie
  deriving DecidableEq, Repr

/-- Art. 2(2). An evidenced relationship between enterprise identifiers in this jurisdiction. -/
structure Link where
  controller : Nat
  controlled : Nat
  basis : Relationship
  deriving Repr

/-- Art. 2(2), final subparagraph. At each pass include qualifying neighbours of enterprises
already reached. A simple path uses at most the number of input links. Traversing in both
directions includes sister enterprises with a common controlling enterprise. -/
def singleUndertaking (links : List Link) (beneficiary : Nat) : List Nat :=
  let extend (reached : List Nat) := links.foldl (fun found link =>
    if link.basis == .otherTie then found
    else if reached.contains link.controller then found.insert link.controlled
    else if reached.contains link.controlled then found.insert link.controller
    else found) reached
  (List.range links.length).foldl (fun reached _ => extend reached) [beneficiary]

/-- Art. 3(2)-(7). Date is when the legal right is conferred, regardless of payment.
For Art. 7(5)'s variable-amount scheme notice, the fixed maximum substitutes for actual aid
only in the undertaking test. Enter its excess over the actual gross grant equivalent here.
Otherwise the excess is zero. -/
structure Award where
  jurisdiction : GrantingJurisdiction
  beneficiary : Nat
  grantDate : Date
  grossCents : Nat
  extraToNotifiedSchemeMaximumCents : Nat := 0
  deriving Repr

/-- Art. 3(2) and Art. 7(5). Usually the gross grant equivalent, or the higher notified
scheme maximum where the transitional fixed-sum option was exercised. -/
def Award.undertakingCents (a : Award) : Nat := a.grossCents + a.extraToNotifiedSchemeMaximumCents

/-- Art. 3(2)-(3). Distinct totals in cents for one undertaking and for all undertakings
in the granting jurisdiction. -/
structure Totals where
  undertaking : Nat := 0
  national : Nat := 0
  deriving DecidableEq, Repr

/-- Art. 3(2)-(4) and Regulation 2024/3118, recital 4. Count back from the new grant.
At civil-day precision the previous three calendar years exclude their lower endpoint and
include earlier awards on the grant day. A 29 February assessment clamps the lower endpoint
to the last day of the earlier February. Looking back also retains a 29 February 2024 award
on 28 February 2027, when the lower endpoint is 28 February 2024. -/
def inRollingPeriod (earlier assessment : Date) : Bool :=
  decide (EuLaw.IP.PlantVariety.yearsBefore assessment 3 < earlier) && decide (earlier ≤ assessment)

/-- Art. 3(2)-(4). The proposed award is absent from the input ledger and added once here.
Both totals use the same rolling period and granting jurisdiction. -/
def totalsWithProposed (prior : List Award) (links : List Link) (proposed : Award) : Totals :=
  let group := singleUndertaking links proposed.beneficiary
  prior.foldl (fun totals award =>
    if award.jurisdiction == proposed.jurisdiction &&
        inRollingPeriod award.grantDate proposed.grantDate then
      { undertaking := totals.undertaking +
          (if group.contains award.beneficiary then award.undertakingCents else 0)
        national := totals.national + award.grossCents }
    else totals)
    { undertaking := proposed.undertakingCents, national := proposed.grossCents }

/-- Art. 3(2)-(3),(8). Both ceilings are inclusive. Failure excludes the entire proposed award
from this Regulation. An application amended before grant would be a different input. -/
def withinBothCeilings (jurisdiction : GrantingJurisdiction) (totals : Totals) : Bool :=
  decide (totals.undertaking ≤ 5_000_000) && decide (totals.national ≤ nationalCapCents jurisdiction)

/-- Art. 8. Dates of entry into force of the original act and expiry as amended. -/
def entryIntoForce : Date := ⟨2014, 1, 1⟩

/-- Art. 8, second paragraph, as amended by Regulation 2024/3118. -/
def expiry : Date := ⟨2032, 12, 31⟩

/-- Art. 7(4), Art. 8 and Regulation 2024/3118 Art. 2. Current ceiling rules operate from
16 December 2024. The extra six months apply only to an existing qualifying de minimis scheme. -/
def currentCeilingsApply (date : Date) (underContinuingQualifyingScheme : Bool) : Bool :=
  decide ((⟨2024, 12, 16⟩ : Date) ≤ date) &&
    (decide (date ≤ expiry) ||
      (underContinuingQualifyingScheme && decide (date ≤ (⟨2033, 6, 30⟩ : Date))))

/-- Arts. 1 to 3, Art. 7(4)-(5) and Art. 8. Scope, date and agricultural ceiling checks
for a proposed quantified award. Other conditions for an exemption are documented above. -/
def passesAgriculturalCeilingCheck (measure : Measure) (prior : List Award) (links : List Link)
    (proposed : Award) (underContinuingQualifyingScheme : Bool := false) : Bool :=
  measure.withinAgriculturalScope && currentCeilingsApply proposed.grantDate underContinuingQualifyingScheme &&
  withinBothCeilings proposed.jurisdiction (totalsWithProposed prior links proposed)

/-- Art. 3(2)-(4). An award from another jurisdiction, or outside this rolling window,
changes neither the national nor the individual total. -/
theorem irrelevant_award_omitted (prior : List Award) (links : List Link) (proposed earlier : Award)
    (h : earlier.jurisdiction ≠ proposed.jurisdiction ∨
      inRollingPeriod earlier.grantDate proposed.grantDate = false) :
    totalsWithProposed (earlier :: prior) links proposed = totalsWithProposed prior links proposed := by
  rcases h with jurisdiction | window <;>
    simp_all [totalsWithProposed, List.foldl_cons]

/-- Art. 3(8). Exceeding either ceiling excludes the whole award, whichever of the other
criteria the undertaking meets. -/
theorem excess_fails (measure : Measure) (prior : List Award) (links : List Link) (proposed : Award)
    (scheme : Bool) (h : let totals := totalsWithProposed prior links proposed
      5_000_000 < totals.undertaking ∨ nationalCapCents proposed.jurisdiction < totals.national) :
    passesAgriculturalCeilingCheck measure prior links proposed scheme = false := by
  dsimp only at h
  rcases h with over | over <;>
    simp [passesAgriculturalCeilingCheck, withinBothCeilings, Nat.not_le.mpr over]

/-- Art. 3(2)-(3). A successful check implies both bounds on the totals, including the
newly proposed amount. -/
theorem passing_respects_both (measure : Measure) (prior : List Award) (links : List Link)
    (proposed : Award) (scheme : Bool)
    (h : passesAgriculturalCeilingCheck measure prior links proposed scheme = true) :
    let totals := totalsWithProposed prior links proposed
    totals.undertaking ≤ 5_000_000 ∧ totals.national ≤ nationalCapCents proposed.jurisdiction := by
  simp only [passesAgriculturalCeilingCheck, Bool.and_eq_true, withinBothCeilings,
    decide_eq_true_eq] at h
  exact h.2

end EuLaw.Competition.AgriculturalDeMinimis
