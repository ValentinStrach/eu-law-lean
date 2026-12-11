import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Regional.CanaryIslands

/-!
# Agriculture in the outermost regions (POSEI), Regulation (EU) No 228/2013

Regulation (EU) No 228/2013 of the European Parliament and of the Council of 13 March 2013 laying
down specific measures for agriculture in the outermost regions of the Union and repealing Council
Regulation (EC) No 247/2006 (OJ L 78, 20.3.2013, p. 23), ELI
<http://data.europa.eu/eli/reg/2013/228/oj>, consolidated version 02013R0228-20250627,
<https://eur-lex.europa.eu/legal-content/EN/TXT/?uri=CELEX:02013R0228-20250627>, retrieved from
CELLAR in December 2026. Amendments checked: M1 Regulation (EU) 2016/2031 (third subparagraph of
Art. 24(2), financing of pest control programmes under Regulation 652/2014), M2 Regulation (EU)
2021/2117 (Art. 22a, interbranch agreements in Réunion), M3 Regulation (EU) 2025/1276 (OJ L,
27.6.2025; Art. 6(5) and Art. 19(5), support during a restoration period, and Art. 22(3) and (4),
Mayotte). CELLAR records no amending act after the consolidated version.
Pending proposals were not checked against their text; none is modelled.
No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

Amounts are in euro cents; `meur n` is `n` hundredths of a million euro (EUR 278,41 million is
`meur 27841`). Quantities are in tonnes unless the name says kilograms. Shares in basis points.

## Checked figures and rules
* Art. 1: the outermost regions are the regions referred to in Art. 349 TFEU (Guadeloupe, French
  Guiana, Martinique, Mayotte, Réunion, Saint-Martin, the Azores, Madeira, the Canary Islands).
* Art. 2 and Art. 3(1): a POSEI programme comprises specific supply arrangements (Chapter III)
  and measures to assist local agricultural production (Chapter IV); Art. 3(3): a single
  programme may be submitted for each Member State.
* Art. 4(2), second subparagraph: no financing as (a) additional support for a CMO premium or aid
  scheme save in exceptional cases justified by objective criteria, (b) research or veterinary
  measures under Decision 2009/470/EC, (c) measures in the scope of Regulation 1698/2005.
* Art. 6(5) and Art. 19(5) (M3): after an exceptional natural disaster or severe meteorological
  event, an amended programme lets affected beneficiaries keep support throughout the restoration
  period, irrespective of their level of activity, if they formally commit to restore capacity.
* Art. 7: draft amendments for the 2013 banana allocation by 22 April 2013, applicable one month
  after submission absent objection; payment not later than 30 June 2013.
* Art. 9(1): supply arrangements cover Annex I TFEU products essential for human consumption,
  manufacture or agricultural inputs; Art. 9(2): forecast supply balance.
* Art. 10(1): within the balance, no duties on direct imports from third countries; inward
  processing and customs warehousing count as direct imports. Art. 10(2): aid for Union products
  (public intervention storage or Union market). Art. 10(3): no aid for products that already
  benefited in another outermost region. Art. 10(4): sound, fair and marketable quality;
  equivalent veterinary and plant health guarantees for third-country products.
* Art. 12(1): certificate needed; only registered operators; not transferable. Art. 12(2): no
  security, unless necessary, then equal to the advantage of Art. 13.
* Art. 13(1): the advantage (duty exempted or aid) is passed on to the end user: consumer, end
  processor or packager, or farmer.
* Art. 14(1): re-export and dispatch require payment of the duty or reimbursement of the aid; not
  for trade flows between French overseas departments; no certificate for exports to third
  countries. Art. 14(2): processed products are exempt when (a) within traditional exports or
  dispatches, (b) exported as regional trade, (c) dispatched between the Azores, Madeira and the
  Canary Islands, (d) dispatched between French overseas departments. Art. 14(4): supplies to
  ships and aircraft count as local consumption. Art. 14(5): Azores sugar to the rest of the
  Union 3 000, 2 500, 2 000, 1 500 and 1 000 tonnes in 2011 to 2015.
* Art. 15(2): sugar refined in the Azores at most 10 000 tonnes a year.
* Art. 16: skimmed milk powder (CN 1901 90 99) for the Canary Islands, 800 tonnes a year, aid at
  most EUR 210 per tonne, within the Art. 30 limit, local consumption only.
* Art. 17: no customs duties in Réunion on rice of CN 1006 10, 1006 20 and 1006 40 00.
* Art. 18(2): failure to honour commitments: recovery of the advantage and suspension or
  revocation of registration, save force majeure or exceptional climatic conditions. Art. 18(3):
  planned import not carried out: suspension for 60 days following expiry of the certificate,
  then a security equal to the advantage.
* Art. 19(2) and (4): programme and action elements (beneficiaries, eligibility, unit amount).
  Art. 20(2): wrongful payments are reimbursed.
* Art. 21(2): logo conditions proposed by trade organisations; use monitored by a public
  authority or approved body.
* Art. 22(1): Regulation 1698/2005 maximum amounts may be at most doubled for the Azores lakes
  measure and the landscape and stone walls measure. Art. 22(3) (M3): Mayotte may approve
  applications after 30 June 2025; Art. 22(4): its Art. 6a support capped at the total EAFRD
  contribution to its programme for 2021 and 2022.
* Art. 22a (M2): extension of interbranch rules in Réunion: organisation recognised under
  Art. 157 of Regulation 1308/2013, operating exclusively in Réunion, one specified product, at
  least 70 % of volume, request of the organisation, rules for local production and food
  security, operators solely in Réunion for the local market; Art. 22a(2): contributions of
  non-members up to members' contributions covering directly incurred costs, after consultation;
  Art. 22a(3): France informs the Commission.
* Art. 23(3): French sugar sector aid up to EUR 90 million per marketing year; information within
  30 days of the end of the marketing year. Art. 23(4): Arts. 107 to 109 TFEU do not apply to
  payments under Chapter IV, Art. 23(3), Art. 24 and Art. 28.
* Art. 24(2): Union contribution to plant health programmes up to 75 % of eligible expenditure.
* Art. 26(4): UHT milk reconstituted from Union milk powder in Madeira and Réunion; extension to
  Martinique, Guadeloupe and French Guiana by delegated act.
* Art. 27(1) and (2): duty-free young male bovines for fattening in the French overseas
  departments and Madeira; priority to producers with at least 50 % animals of local origin.
* Art. 28: Canary Islands tobacco aid at most EUR 2 980,62 per tonne, for up to 10 tonnes a year.
* Art. 29(1): duty-free tobacco into the Canary Islands, with certificate, for processing into
  products ready for smoking, up to 20 000 tonnes of raw stripped tobacco equivalent a year.
* Art. 30(2): annual Union financing for Chapters III and IV: French overseas departments
  EUR 278,41 million, Azores and Madeira EUR 106,21 million, Canary Islands EUR 268,42 million.
  Art. 30(3): Chapter III at most EUR 26,9, 21,2 and 72,7 million. Art. 30(5): 2013 bananas
  EUR 18,52, 1,24 and 20,24 million.
* Art. 32: appropriations communicated by 15 February for the following year; implementation
  report by 30 September for the previous year; Commission report by 30 June 2015 and every five
  years.
* Art. 33: delegation for five years from 21 March 2013, tacitly extended; report nine months and
  opposition three months before the end; objection period two months, extensible by two.
* Art. 37: entry into force on the day following publication (20 March 2013), so 21 March 2013.

## Assumptions
* Art. 30(2) names the "French overseas departments"; Saint-Martin, an Art. 349 TFEU region that
  is not a department, is assigned to the French allocation because Art. 3(3) provides a single
  programme per Member State. For Art. 14(1) and (2)(d), which name the departments, Saint-Martin
  is not a French overseas department. Mayotte is an outermost region since 1 January 2014.
* Art. 14: a dispatch between two outermost regions is a dispatch "to the rest of the Union"
  for the purposes of Art. 14(1) unless an exception applies; this is the reading that gives
  Art. 14(1), third subparagraph, and Art. 14(2)(c) and (d) a purpose.
* Art. 14(2)(a) traditional quantities, set by implementing acts, are a Boolean input.
* Art. 10(3) is read as concerning the aid only: a direct import from a third country cannot
  have benefited in another outermost region.
* Art. 18(3) and Art. 23(3) periods are computed with Regulation 1182/71, including the
  extension to the next working day (Art. 3(4)).
* Art. 22(3): the general cut-off date of 30 June 2025 is read from the wording of Art. 22(3);
  Art. 6a(5) of Regulation 2020/2220 was not read in this run.
* Art. 28: the aid is computed per kilogram (EUR 2 980,62 per tonne, rounded down to the cent).
* Fixed calendar dates in Art. 32 are applied as written, without Art. 3(4) of Regulation 1182/71.

Not modelled: Art. 5 and Art. 8 (content and monitoring of programmes), Art. 11 (implementation
criteria), Art. 15(1) (sugar during the quota period of Regulation 1234/2007), Art. 25 (wine),
Art. 26(1) to (3) (milk quotas, expired), Art. 31, Art. 34 to 36 and the correlation table.
-/

namespace EuLaw.Agriculture.POSEI

open EuLaw.Time

/-- Amounts: `meur n` is `n` hundredths of a million euro, in cents (Art. 30). -/
def meur (n : Nat) : Nat := n * 1000000

/-- Amounts: `eur n` is `n` euro, in cents (Arts. 16 and 28). -/
def eur (n : Nat) : Nat := n * 100

/-! ## Regions and Member States (Art. 1, Art. 349 TFEU) -/

/-- Art. 1: the outermost regions referred to in Art. 349 TFEU. -/
inductive Region where
  | guadeloupe | frenchGuiana | martinique | mayotte | reunion | saintMartin
  | azores | madeira | canaryIslands
  deriving DecidableEq, Repr

/-- Art. 1: the list of outermost regions. -/
def Region.all : List Region :=
  [.guadeloupe, .frenchGuiana, .martinique, .mayotte, .reunion, .saintMartin,
   .azores, .madeira, .canaryIslands]

/-- Member States with outermost regions (Art. 3(3): one programme each). -/
inductive MemberState where
  | france | portugal | spain
  deriving DecidableEq, Repr

/-- Art. 3(3): the Member State of each outermost region. -/
def Region.memberState : Region → MemberState
  | .azores | .madeira => .portugal
  | .canaryIslands => .spain
  | _ => .france

/-- Art. 14(1), third subparagraph, and Art. 14(2)(d): the French overseas departments
    (Saint-Martin is a collectivity, not a department; see the assumptions). -/
def Region.isFrenchOD : Region → Bool
  | .guadeloupe | .frenchGuiana | .martinique | .mayotte | .reunion => true
  | _ => false

/-- Art. 14(2)(c): the Azores, Madeira and the Canary Islands. -/
def Region.isAtlanticGroup : Region → Bool
  | .azores | .madeira | .canaryIslands => true
  | _ => false

/-- Art. 30(2) and (3): the three financial allocations. -/
inductive Envelope where
  | frenchOverseasDepartments | azoresMadeira | canaryIslands
  deriving DecidableEq, Repr

/-- Art. 30(2) with Art. 3(3): the allocation financing each region's programme. -/
def Region.envelope (r : Region) : Envelope :=
  match r.memberState with
  | .france => .frenchOverseasDepartments
  | .portugal => .azoresMadeira
  | .spain => .canaryIslands

/-- Helper for Art. 14: the French overseas departments and the Atlantic group are disjoint. -/
theorem frenchOD_not_atlantic (r : Region) : !(r.isFrenchOD && r.isAtlanticGroup) := by
  cases r <;> rfl

/-- Helper for Art. 1: nine outermost regions. -/
theorem region_count : Region.all.length = 9 := rfl

/-- Helper for Art. 1: every region is in the list. -/
theorem region_all_complete (r : Region) : r ∈ Region.all := by
  cases r <;> simp [Region.all]

/-! ## Programme content and financing limits (Arts. 3, 4) -/

/-- Art. 3(3): a single POSEI programme per Member State. -/
def singleProgramme (programmes : List MemberState) : Bool :=
  [MemberState.france, .portugal, .spain].all (fun m => (programmes.filter (· == m)).length ≤ 1)

/-- Art. 4(2), second subparagraph: the kinds of financing a measure could take. -/
structure FinancingKind where
  /-- (a) additional support for a CMO premium or aid scheme. -/
  cmoTopUp : Bool
  /-- (a) exceptional case justified by objective criteria. -/
  exceptionalJustified : Bool
  /-- (b) research, or measures eligible under Decision 2009/470/EC. -/
  researchOrVeterinary : Bool
  /-- (c) a measure within the scope of Regulation (EC) No 1698/2005. -/
  ruralDevelopmentScope : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2), second subparagraph: whether POSEI may finance the measure. -/
def financingPermitted (k : FinancingKind) : Bool :=
  (!k.cmoTopUp || k.exceptionalJustified) && !k.researchOrVeterinary && !k.ruralDevelopmentScope

/-! ## Specific supply arrangements (Arts. 9, 10, 12, 13) -/

/-- Art. 10(1) and (2): where the supplied product comes from. -/
inductive Origin where
  /-- Art. 10(1), first subparagraph: direct import from a third country. -/
  | thirdCountry
  /-- Art. 10(1), second subparagraph: entry under inward processing or customs warehousing. -/
  | inwardProcessingOrWarehousing
  /-- Art. 10(2): Union product on the Union market. -/
  | unionMarket
  /-- Art. 10(2): Union product in public intervention storage. -/
  | publicIntervention
  deriving DecidableEq, Repr

/-- Art. 10(1): origins treated as direct imports from third countries. -/
def Origin.isDirectImport : Origin → Bool
  | .thirdCountry | .inwardProcessingOrWarehousing => true
  | _ => false

/-- Arts. 9, 10 and 12: one supply operation under the specific supply arrangements. -/
structure SupplyOperation where
  /-- Art. 9(1): product listed in Annex I to the Treaty. -/
  annexIProduct : Bool
  /-- Art. 9(1): essential for consumption, manufacture or as agricultural input. -/
  essential : Bool
  /-- Art. 10(1) and (2): origin of the product. -/
  origin : Origin
  /-- Quantity supplied. -/
  quantity : Nat
  /-- Art. 9(2) and 10(1): quantity still available in the forecast supply balance. -/
  balanceRemaining : Nat
  /-- Art. 10(4): sound, fair and marketable quality. -/
  soundQuality : Bool
  /-- Art. 10(4): equivalent veterinary and plant health guarantees (third-country products). -/
  equivalentGuarantees : Bool
  /-- Art. 12(1): a certificate is presented. -/
  certificate : Bool
  /-- Art. 12(1): the operator is in the register. -/
  registeredOperator : Bool
  /-- Art. 10(3): the product already benefited from the arrangements in another region. -/
  benefitedElsewhere : Bool
  deriving DecidableEq, Repr

/-- Arts. 10 and 13(1): the advantage granted by the arrangements. -/
inductive Benefit where
  | none | dutyExemption | supplyAid
  deriving DecidableEq, Repr

/-- Arts. 9, 10(1), 10(4) and 12(1): conditions common to exemption and aid. -/
def SupplyOperation.eligible (op : SupplyOperation) : Bool :=
  op.annexIProduct && op.essential && decide (op.quantity ≤ op.balanceRemaining) &&
    op.soundQuality && (!op.origin.isDirectImport || op.equivalentGuarantees) &&
    op.certificate && op.registeredOperator

/-- Art. 10(1) to (3): exemption from duties for direct imports, aid for Union products, never
    both, and no aid for products that already benefited in another outermost region. -/
def SupplyOperation.benefit (op : SupplyOperation) : Benefit :=
  if !op.eligible then .none
  else if op.origin.isDirectImport then .dutyExemption
  else if op.benefitedElsewhere then .none
  else .supplyAid

/-- Art. 10(1): any benefit stays within the forecast supply balance. -/
theorem benefit_within_balance (op : SupplyOperation) (h : op.benefit ≠ .none) :
    op.quantity ≤ op.balanceRemaining := by
  unfold SupplyOperation.benefit SupplyOperation.eligible at h
  by_cases hq : op.quantity ≤ op.balanceRemaining
  · exact hq
  · simp [hq] at h

/-- Art. 12(1): no certificate, no benefit. -/
theorem no_certificate_no_benefit (op : SupplyOperation) (h : op.certificate = false) :
    op.benefit = .none := by
  simp [SupplyOperation.benefit, SupplyOperation.eligible, h]

/-- Art. 10(3): no aid for products that already benefited in another outermost region. -/
theorem no_double_aid (op : SupplyOperation) (h : op.benefitedElsewhere = true) :
    op.benefit ≠ .supplyAid := by
  unfold SupplyOperation.benefit
  by_cases he : op.eligible <;> by_cases hd : op.origin.isDirectImport <;> simp [he, hd, h]

/-- Art. 10(1) and (2): Union products never get the duty exemption. -/
theorem union_products_no_exemption (op : SupplyOperation)
    (h : op.origin = .unionMarket ∨ op.origin = .publicIntervention) :
    op.benefit ≠ .dutyExemption := by
  unfold SupplyOperation.benefit
  have hd : op.origin.isDirectImport = false := by
    rcases h with h | h <;> simp [h, Origin.isDirectImport]
  by_cases he : op.eligible <;> by_cases hb : op.benefitedElsewhere <;> simp [he, hd, hb]

/-- Art. 13(1), second subparagraph: the advantage is the duty exempted or the aid. -/
def advantage (b : Benefit) (dutyExempted aid : Nat) : Nat :=
  match b with
  | .none => 0
  | .dutyExemption => dutyExempted
  | .supplyAid => aid

/-- Art. 12(2): no security unless necessary; then equal to the advantage. -/
def security (necessary : Bool) (adv : Nat) : Nat := if necessary then adv else 0

/-- Art. 12(2): the security never exceeds the advantage. -/
theorem security_le_advantage (n : Bool) (adv : Nat) : security n adv ≤ adv := by
  cases n <;> simp [security]

/-- Art. 13(1): how the supplied product is used. -/
inductive Use where
  | directConsumption | processingOrPackaging | animalFeedOrInputs
  deriving DecidableEq, Repr

/-- Art. 13(1): the end users to whom the advantage is passed on. -/
inductive EndUser where
  | consumer | endProcessorOrPackager | farmer
  deriving DecidableEq, Repr

/-- Art. 13(1): the end user for each use. -/
def endUser : Use → EndUser
  | .directConsumption => .consumer
  | .processingOrPackaging => .endProcessorOrPackager
  | .animalFeedOrInputs => .farmer

/-- Art. 13(1): the benefit is conditional on the advantage being passed on in full. -/
def passOnSatisfied (adv passedOn : Nat) : Bool := decide (adv ≤ passedOn)

/-- Art. 10(1) and the Union Customs Code: the duty exemption for the Canary Islands concerns
    an import into the customs territory (reusing `EuLaw.Regional.CanaryIslands`), while
    dispatch from the islands to mainland Spain is not an import and is governed by Art. 14. -/
theorem canary_supply_is_customs_import :
    Regional.CanaryIslands.customsImport .thirdCountry .canaryIslands = true ∧
    Regional.CanaryIslands.customsImport .canaryIslands .mainlandSpain = false := by decide

/-! ## Export and dispatch (Art. 14) -/

/-- Art. 14: destination of a product that benefited from the arrangements. -/
inductive Destination where
  /-- Consumption in the region of supply. -/
  | localConsumption
  /-- Art. 14(4): supply of ships and aircraft. -/
  | shipsAndAircraft
  /-- Export to a third country; `regionalTrade` for Art. 14(2)(b) and 14(3). -/
  | thirdCountry (regionalTrade : Bool)
  /-- Dispatch to the Union outside the outermost regions. -/
  | restOfUnion
  /-- Dispatch to an outermost region. -/
  | otherRegion (r : Region)
  deriving DecidableEq, Repr

/-- Art. 14: a movement of a product covered by the arrangements. -/
structure Movement where
  /-- Region of supply. -/
  fromRegion : Region
  /-- Destination. -/
  dest : Destination
  /-- Art. 14(2): processed in the outermost region. -/
  processed : Bool
  /-- Art. 14(2)(a): within the traditional exports or dispatches set by implementing act. -/
  withinTraditional : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1) and (2): whether the duty must be paid or the aid reimbursed. -/
def repaymentRequired (m : Movement) : Bool :=
  match m.dest with
  | .localConsumption | .shipsAndAircraft => false
  | .thirdCountry regional => !(m.processed && (regional || m.withinTraditional))
  | .restOfUnion => !(m.processed && m.withinTraditional)
  | .otherRegion r =>
    if r = m.fromRegion then false
    else if m.fromRegion.isFrenchOD && r.isFrenchOD then false
    else !(m.processed && ((m.fromRegion.isAtlanticGroup && r.isAtlanticGroup) ||
      m.withinTraditional))

/-- Art. 14(1) and (2): the amount to be paid or reimbursed. -/
def repayment (m : Movement) (adv : Nat) : Nat := if repaymentRequired m then adv else 0

/-- Art. 14(1), second subparagraph, and 14(2), third subparagraph: exports to third countries
    need no certificate. -/
def certificateRequiredForExport (_m : Movement) : Bool := false

/-- Art. 14(1), third subparagraph, and 14(2)(d): flows between French overseas departments
    never require repayment, processed or not. -/
theorem frenchOD_flows_free (m : Movement) (r : Region) (h1 : m.fromRegion.isFrenchOD = true)
    (h2 : r.isFrenchOD = true) (hd : m.dest = .otherRegion r) : repaymentRequired m = false := by
  simp [repaymentRequired, hd, h1, h2]

/-- Art. 14(4): supplies to ships and aircraft are local consumption. -/
theorem ships_local (m : Movement) (hd : m.dest = .shipsAndAircraft) :
    repaymentRequired m = false := by
  simp [repaymentRequired, hd]

/-- Art. 14(2): processing never adds a repayment obligation. -/
theorem processing_never_hurts (m : Movement) (h : repaymentRequired m = false) :
    repaymentRequired { m with processed := true } = false := by
  revert h
  unfold repaymentRequired
  rcases m with ⟨f, d, p, w⟩
  cases d with
  | localConsumption => simp
  | shipsAndAircraft => simp
  | thirdCountry reg => cases p <;> cases reg <;> cases w <;> simp
  | restOfUnion => cases p <;> cases w <;> simp
  | otherRegion r =>
    by_cases h1 : r = f
    · simp [h1]
    · by_cases h2 : (f.isFrenchOD && r.isFrenchOD) = true
      · simp [h1, h2]
      · simp only [h1, h2, ite_false]
        cases p <;> simp

/-- Art. 14(5): annual maximum of sugar dispatched from the Azores to the rest of the Union. -/
def azoresSugarDispatchMax : Nat → Option Nat
  | 2011 => some 3000
  | 2012 => some 2500
  | 2013 => some 2000
  | 2014 => some 1500
  | 2015 => some 1000
  | _ => none

/-- Art. 14(5): the derogation decreases year by year and is spent after 2015. -/
theorem azoresSugar_spent (y : Nat) (h : 2015 < y) : azoresSugarDispatchMax y = none := by
  unfold azoresSugarDispatchMax
  split <;> first | rfl | omega

/-! ## Product-specific supply rules (Arts. 15 to 17) -/

/-- Art. 15(2): maximum sugar refined in the Azores each year, in tonnes. -/
def azoresRefiningMax : Nat := 10000

/-- Art. 15(2): the supply quantities keep total refining within the limit. -/
def azoresRefiningOk (totalRefined : Nat) : Bool := decide (totalRefined ≤ azoresRefiningMax)

/-- Art. 16: skimmed milk powder for the Canary Islands, tonnes per year. -/
def smpMaxTonnes : Nat := 800

/-- Art. 16: maximum aid per tonne of skimmed milk powder. -/
def smpMaxAidPerTonne : Nat := eur 210

/-- Art. 16: maximum aid payable for a year's supplies, at a given rate per tonne. -/
def smpAid (tonnes ratePerTonne : Nat) : Nat :=
  min tonnes smpMaxTonnes * min ratePerTonne smpMaxAidPerTonne

/-- Art. 16: the yearly aid never exceeds 800 tonnes at EUR 210, i.e. EUR 168 000. -/
theorem smpAid_le (t r : Nat) : smpAid t r ≤ eur 168000 := by
  unfold smpAid
  have h1 : min t smpMaxTonnes ≤ 800 := Nat.min_le_right _ _
  have h2 : min r smpMaxAidPerTonne ≤ 21000 := Nat.min_le_right _ _
  have := Nat.mul_le_mul h1 h2
  simp only [eur]
  omega

/-- Art. 17: rice exempt from customs duties when imported for consumption in Réunion
    (CN 1006 10, 1006 20, 1006 40 00, codes without spaces). -/
def riceDutyFree (r : Region) (cn : String) : Bool :=
  r == .reunion && (cn.startsWith "100610" || cn.startsWith "100620" || cn.startsWith "10064000")

/-! ## Controls and penalties (Art. 18) -/

/-- Art. 18(2)(b): what happens to the registration. -/
inductive Registration where
  | kept | suspended | revoked
  deriving DecidableEq, Repr

/-- Art. 18(2): consequences of failing to honour Art. 12 commitments. -/
structure Consequence where
  /-- Art. 18(2)(a): the advantage is recovered. -/
  recovered : Nat
  /-- Art. 18(2)(b): suspension or revocation depending on seriousness. -/
  registration : Registration
  deriving DecidableEq, Repr

/-- Art. 18(2): recovery and suspension or revocation, save force majeure or exceptional
    climatic conditions; `serious` selects revocation. -/
def nonCompliance (forceMajeure serious : Bool) (adv : Nat) : Consequence :=
  if forceMajeure then ⟨0, .kept⟩
  else ⟨adv, if serious then .revoked else .suspended⟩

/-- Art. 18(2): absent force majeure the whole advantage is recovered. -/
theorem nonCompliance_recovers (s : Bool) (adv : Nat) :
    (nonCompliance false s adv).recovered = adv := by
  simp [nonCompliance]

/-- Art. 18(3): the operator's entitlement is suspended for 60 days following expiry of the
    licence or certificate; the day returned is the last day of suspension (Regulation 1182/71). -/
def suspensionEnd (hol : List Date) (expiry : Date) : Date :=
  Reg1182_71.periodEndDate hol expiry (.days 60)

/-- Art. 18(3): the suspension lasts at least 60 days. -/
theorem suspension_at_least_60 (hol : List Date) (expiry : Date) :
    expiry.toDays + 60 ≤ Reg1182_71.periodEnd hol expiry (.days 60) :=
  Reg1182_71.lastDay_le_periodEnd hol expiry (.days 60)

/-! ## Local agricultural production (Arts. 6(5), 19, 20) -/

/-- Art. 19(4), second subparagraph: the minimum elements of an action. -/
structure Action where
  /-- (a) beneficiaries defined. -/
  beneficiaries : Bool
  /-- (b) eligibility conditions defined. -/
  eligibilityConditions : Bool
  /-- (c) unit amount of aid, if defined. -/
  unitAmount : Option Nat
  deriving DecidableEq, Repr

/-- Art. 19(4): an action is properly defined if it has all three elements. -/
def Action.wellDefined (a : Action) : Bool :=
  a.beneficiaries && a.eligibilityConditions && a.unitAmount.isSome

/-- Art. 6(5) and 19(5): a beneficiary of measures to assist local production. -/
structure Beneficiary where
  /-- Ordinary eligibility conditions, including the level of activity. -/
  meetsActivityConditions : Bool
  /-- Art. 6(5): the programme was amended after a disaster or severe meteorological event. -/
  programmeAmended : Bool
  /-- Art. 19(5): affected by that event. -/
  affected : Bool
  /-- Art. 6(5): within the restoration period. -/
  inRestorationPeriod : Bool
  /-- Art. 19(5): formal commitment to restore production capacity. -/
  restorationCommitment : Bool
  deriving DecidableEq, Repr

/-- Art. 19(4) and (5): eligibility for production, processing or sale support. -/
def Beneficiary.eligible (b : Beneficiary) : Bool :=
  b.meetsActivityConditions ||
    (b.programmeAmended && b.affected && b.inRestorationPeriod && b.restorationCommitment)

/-- Art. 19(5): during restoration, support continues irrespective of the level of activity. -/
theorem restoration_irrespective_of_activity (b : Beneficiary) (h1 : b.programmeAmended = true)
    (h2 : b.affected = true) (h3 : b.inRestorationPeriod = true)
    (h4 : b.restorationCommitment = true) :
    b.eligible = true := by
  simp [Beneficiary.eligible, h1, h2, h3, h4]

/-- Art. 19(5): without the formal commitment, the restoration route is closed. -/
theorem no_commitment_needs_activity (b : Beneficiary) (h : b.restorationCommitment = false) :
    b.eligible = b.meetsActivityConditions := by
  simp [Beneficiary.eligible, h]

/-- Art. 20(2): amount to reimburse after a wrongful payment. -/
def wrongfulReimbursement (paid due : Nat) : Nat := paid - due

/-! ## Logo (Art. 21) -/

/-- Art. 21: use of the logo for quality products of the outermost regions. -/
structure LogoUse where
  /-- Art. 21(1): quality agricultural product, processed or not. -/
  qualityProduct : Bool
  /-- Art. 21(1): specific to the outermost regions. -/
  specificToOR : Bool
  /-- Art. 21(2) and (3): the conditions of use (proposed by trade organisations) are met. -/
  conditionsMet : Bool
  /-- Art. 21(2): monitored by a public authority or an approved body. -/
  monitored : Bool
  deriving DecidableEq, Repr

/-- Art. 21: lawful use of the logo. -/
def LogoUse.lawful (u : LogoUse) : Bool :=
  u.qualityProduct && u.specificToOR && u.conditionsMet && u.monitored

/-! ## Rural development (Art. 22) -/

/-- Art. 22(1): measures whose maximum amounts may be increased. -/
inductive RDMeasure where
  | azoresLakes | landscapeStoneWalls | other
  deriving DecidableEq, Repr

/-- Art. 22(1): maximum annual amount, at most twice the Annex I amount of Regulation
    1698/2005 for the two measures named. -/
def rdMaxAmount (r : Region) (m : RDMeasure) (base : Nat) : Nat :=
  match m with
  | .azoresLakes => if r = .azores then 2 * base else base
  | .landscapeStoneWalls => 2 * base
  | .other => base

/-- Art. 22(1): the increase is at most twofold. -/
theorem rdMaxAmount_le (r : Region) (m : RDMeasure) (b : Nat) : rdMaxAmount r m b ≤ 2 * b := by
  cases m with
  | azoresLakes => simp only [rdMaxAmount]; split <;> omega
  | landscapeStoneWalls => simp only [rdMaxAmount]; omega
  | other => simp only [rdMaxAmount]; omega

/-- Art. 22(3): the cut-off date for approving applications, 30 June 2025. -/
def approvalCutoff : Date := ⟨2025, 6, 30⟩

/-- Art. 22(3): approval of applications for Art. 6a support of Regulation 2020/2220; only
    Mayotte may approve after the cut-off. -/
def approvalPermitted (r : Region) (d : Date) : Bool :=
  r == .mayotte || decide (d ≤ approvalCutoff)

/-- Art. 22(4): Mayotte's Art. 6a support may not exceed the EAFRD contribution to its programme
    for 2021 and 2022. -/
def mayotteSupportOk (support contribution2021_22 : Nat) : Bool :=
  decide (support ≤ contribution2021_22)

/-- Art. 22(3): after the cut-off only Mayotte can approve. -/
theorem late_approval_only_mayotte (r : Region) (d : Date) (hd : approvalCutoff < d)
    (h : approvalPermitted r d = true) : r = .mayotte := by
  unfold approvalPermitted at h
  have : ¬ d ≤ approvalCutoff := by
    intro h'
    have h1 : approvalCutoff.toDays < d.toDays := hd
    have h2 : d.toDays ≤ approvalCutoff.toDays := h'
    omega
  cases r <;> simp_all

/-! ## Interbranch agreements in Réunion (Art. 22a) -/

/-- Art. 22a(1): an interbranch organisation asking for the extension of its rules. -/
structure Interbranch where
  /-- Recognised under Art. 157 of Regulation (EU) No 1308/2013. -/
  recognised : Bool
  /-- Operates exclusively in Réunion. -/
  exclusivelyReunion : Bool
  /-- Represents the production, trade or processing of one specified product. -/
  oneProduct : Bool
  /-- Share of the volume of production, trade or processing, in basis points. -/
  shareBp : Nat
  /-- The organisation requested the extension. -/
  requested : Bool
  /-- The rules aim at maintaining and diversifying local production for food security. -/
  aimsLocalProduction : Bool
  deriving DecidableEq, Repr

/-- Art. 22a(1): representativeness threshold, 70 %. -/
def representativeBp : Nat := 7000

/-- Art. 22a(1): France may extend the rules. -/
def extensionAllowed (o : Interbranch) : Bool :=
  o.recognised && o.exclusivelyReunion && o.oneProduct && decide (representativeBp ≤ o.shareBp) &&
    o.requested && o.aimsLocalProduction

/-- Art. 22a(1): extended rules bind only operators acting solely in Réunion for the local
    market. -/
def operatorBound (solelyInReunion forLocalMarket : Bool) : Bool :=
  solelyInReunion && forLocalMarket

/-- Art. 22a(2): maximum contribution that a non-member may be required to pay: all or part of
    the members' contributions, to the extent they cover directly incurred costs. -/
def nonMemberContributionMax (extended generalInterest consulted : Bool)
    (membersContribution directCosts : Nat) : Nat :=
  if extended && generalInterest && consulted then min membersContribution directCosts else 0

/-- Art. 22a(2): no contribution without the extension of Art. 22a(1). -/
theorem no_contribution_without_extension (g c : Bool) (m d : Nat) :
    nonMemberContributionMax false g c m d = 0 := by
  simp [nonMemberContributionMax]

/-- Art. 22a(1): the threshold is monotone in the organisation's share. -/
theorem extension_mono_share (o : Interbranch) (s : Nat) (hs : o.shareBp ≤ s)
    (h : extensionAllowed o = true) : extensionAllowed { o with shareBp := s } = true := by
  cases o with
  | mk r e p sh q a =>
    simp only [extensionAllowed, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
    exact ⟨⟨⟨⟨⟨h.1.1.1.1.1, h.1.1.1.1.2⟩, h.1.1.1.2⟩, Nat.le_trans h.1.1.2 hs⟩, h.1.2⟩, h.2⟩

/-! ## State aid (Arts. 23, 28) -/

/-- Art. 23(3): maximum aid to the sugar sector in the French outermost regions per marketing
    year. -/
def frenchSugarAidMax : Nat := meur 9000

/-- Art. 23(3): the aid granted is within the limit. -/
def frenchSugarAidOk (amount : Nat) : Bool := decide (amount ≤ frenchSugarAidMax)

/-- Art. 23(3), second subparagraph: France informs the Commission within 30 days of the end of
    each marketing year (Regulation 1182/71). -/
def sugarAidReportDeadline (hol : List Date) (endOfMarketingYear : Date) : Date :=
  Reg1182_71.periodEndDate hol endOfMarketingYear (.days 30)

/-- Art. 23(3): the report is never due before 30 days after the end of the marketing year. -/
theorem sugarReport_after (hol : List Date) (e : Date) :
    e.toDays + 30 ≤ Reg1182_71.periodEnd hol e (.days 30) :=
  Reg1182_71.lastDay_le_periodEnd hol e (.days 30)

/-- Art. 23: the legal basis of a payment. -/
inductive PaymentBasis where
  /-- Chapter IV measures. -/
  | chapterIV
  /-- Art. 23(3) French sugar aid. -/
  | frenchSugar
  /-- Art. 24 plant health programmes. -/
  | plantHealth
  /-- Art. 28 Canary Islands tobacco aid. -/
  | canaryTobacco
  /-- Art. 23(1) operating aid authorised under Art. 108 TFEU. -/
  | operatingAid
  /-- Art. 23(2) additional national financing. -/
  | additionalNational
  deriving DecidableEq, Repr

/-- Art. 23(4): Arts. 107 to 109 TFEU do not apply to payments under Chapter IV, Art. 23(3),
    Art. 24 and Art. 28; Art. 23(1) and (2) aid stays subject to them (notification under
    Art. 108(3) TFEU). -/
def stateAidRulesApply : PaymentBasis → Bool
  | .chapterIV | .frenchSugar | .plantHealth | .canaryTobacco => false
  | .operatingAid | .additionalNational => true

/-- Art. 28: maximum tobacco aid per tonne in the Canary Islands. -/
def tobaccoAidPerTonneMax : Nat := 298062

/-- Art. 28: annual quantity eligible, in kilograms (10 tonnes). -/
def tobaccoAidKgMax : Nat := 10000

/-- Art. 28: maximum aid for `kg` kilograms at a rate per tonne (rounded down to the cent). -/
def tobaccoAid (kg ratePerTonne : Nat) : Nat :=
  min kg tobaccoAidKgMax * min ratePerTonne tobaccoAidPerTonneMax / 1000

/-- Art. 28: the yearly aid is at most EUR 29 806,20. -/
theorem tobaccoAid_le (kg r : Nat) : tobaccoAid kg r ≤ 2980620 := by
  unfold tobaccoAid
  have h1 : min kg tobaccoAidKgMax ≤ 10000 := Nat.min_le_right _ _
  have h2 : min r tobaccoAidPerTonneMax ≤ 298062 := Nat.min_le_right _ _
  have h3 := Nat.mul_le_mul h1 h2
  have h4 := Nat.div_le_div_right (c := 1000) h3
  exact Nat.le_trans h4 (by decide)

/-- Art. 28: the aid is monotone in the quantity. -/
theorem tobaccoAid_mono (r : Nat) {a b : Nat} (h : a ≤ b) : tobaccoAid a r ≤ tobaccoAid b r := by
  unfold tobaccoAid
  apply Nat.div_le_div_right
  apply Nat.mul_le_mul_right
  omega

/-! ## Tobacco, plant health, milk and cattle (Arts. 24, 26, 27, 29) -/

/-- Art. 29(1): tobacco products listed for the Canary Islands exemption. -/
inductive TobaccoProduct where
  /-- CN 2401 (including 2401 10, 2401 20, ex 2401 20 cigar wrappers, 2401 30). -/
  | rawTobacco2401
  /-- ex 2402 10: unfinished cigars without wrapping. -/
  | unfinishedCigars
  /-- ex 2403 10: cigarette rag. -/
  | cigaretteRag
  /-- ex 2403 91: homogenised or reconstituted tobacco. -/
  | homogenised
  /-- ex 2403 99: expanded tobacco. -/
  | expanded
  /-- Any other product. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 29(1): annual import limit, tonnes of raw stripped tobacco equivalent. -/
def tobaccoImportMax : Nat := 20000

/-- Art. 29(1): exemption for a direct import into the Canary Islands. -/
def tobaccoDutyFree (r : Region) (p : TobaccoProduct) (certificate forSmokingProducts : Bool)
    (yearTotalAfter : Nat) : Bool :=
  r == .canaryIslands && p != .other && certificate && forSmokingProducts &&
    decide (yearTotalAfter ≤ tobaccoImportMax)

/-- Art. 24(2): maximum Union contribution to a plant health programme (75 %). -/
def plantHealthContributionMax (eligibleExpenditure : Nat) : Nat := eligibleExpenditure * 75 / 100

/-- Art. 24(2): the contribution never exceeds the eligible expenditure. -/
theorem plantHealth_le (e : Nat) : plantHealthContributionMax e ≤ e := by
  unfold plantHealthContributionMax
  omega

/-- Art. 26(4): production of UHT milk reconstituted from Union milk powder; Madeira and Réunion
    directly, Martinique, Guadeloupe and French Guiana if a delegated act extends it; always
    within local consumption and without hindering local milk collection. -/
def uhtReconstitutedAllowed (r : Region) (delegatedExtension withinLocalNeeds noHindrance : Bool) :
    Bool :=
  withinLocalNeeds && noHindrance &&
    (match r with
     | .madeira | .reunion => true
     | .martinique | .guadeloupe | .frenchGuiana => delegatedExtension
     | _ => false)

/-- Art. 27(1): regions where young male bovines may be imported duty-free for fattening. -/
def bovineExemptionRegion (r : Region) : Bool := r.isFrenchOD || r == .madeira

/-- Art. 27(2): priority for producers with at least 50 % animals of local origin. -/
def bovinePriority (localShareBp : Nat) : Bool := decide (5000 ≤ localShareBp)

/-! ## Financing (Art. 30) -/

/-- Art. 30(2): annual Union financing for Chapters III and IV. -/
def annualCeiling : Envelope → Nat
  | .frenchOverseasDepartments => meur 27841
  | .azoresMadeira => meur 10621
  | .canaryIslands => meur 26842

/-- Art. 30(3): annual ceiling for Chapter III (specific supply arrangements). -/
def supplyCap : Envelope → Nat
  | .frenchOverseasDepartments => meur 2690
  | .azoresMadeira => meur 2120
  | .canaryIslands => meur 7270

/-- Art. 30(5): additional financing for bananas in financial year 2013. -/
def banana2013 : Envelope → Nat
  | .frenchOverseasDepartments => meur 1852
  | .azoresMadeira => meur 124
  | .canaryIslands => meur 2024

/-- Art. 30(2): total annual financing, EUR 653,04 million. -/
theorem annualCeiling_total :
    annualCeiling .frenchOverseasDepartments + annualCeiling .azoresMadeira +
      annualCeiling .canaryIslands = meur 65304 := by decide

/-- Art. 30(3): the Chapter III cap is within the annual ceiling. -/
theorem supplyCap_le_ceiling (e : Envelope) : supplyCap e ≤ annualCeiling e := by
  cases e <;> decide

/-- Art. 30(3): share of Chapter III in the annual ceiling, in basis points (rounded down). -/
def supplyShareBp (e : Envelope) : Nat := supplyCap e * 10000 / annualCeiling e

/-- Art. 30(3): shares of 9,66 %, 19,96 % and 27,08 %; all below 30 %. -/
theorem supplyShare_values :
    supplyShareBp .frenchOverseasDepartments = 966 ∧ supplyShareBp .azoresMadeira = 1996 ∧
      supplyShareBp .canaryIslands = 2708 := by decide

/-- Art. 30(2) and (3): Union financing in a financial year for claims under Chapter III
    (`supply`) and Chapter IV (`local`). The Art. 16 aid counts towards the limit. -/
def unionFinancing (e : Envelope) (supply localClaim : Nat) : Nat :=
  min (min supply (supplyCap e) + localClaim) (annualCeiling e)

/-- Art. 30(2): the financing never exceeds the annual ceiling. -/
theorem unionFinancing_le_ceiling (e : Envelope) (s l : Nat) :
    unionFinancing e s l ≤ annualCeiling e := Nat.min_le_right _ _

/-- Art. 30(2) and (3): more claims never mean less financing (supply side). -/
theorem unionFinancing_mono_supply (e : Envelope) (l : Nat) {s s' : Nat} (h : s ≤ s') :
    unionFinancing e s l ≤ unionFinancing e s' l := by
  unfold unionFinancing
  have : min s (supplyCap e) ≤ min s' (supplyCap e) := by omega
  omega

/-- Art. 30(2): more claims never mean less financing (local production side). -/
theorem unionFinancing_mono_local (e : Envelope) (s : Nat) {l l' : Nat} (h : l ≤ l') :
    unionFinancing e s l ≤ unionFinancing e s l' := by
  unfold unionFinancing
  omega

/-- Art. 30(3): supply claims above the cap add nothing. -/
theorem supply_above_cap (e : Envelope) (l s : Nat) (h : supplyCap e ≤ s) :
    unionFinancing e s l = unionFinancing e (supplyCap e) l := by
  unfold unionFinancing
  have h1 : min s (supplyCap e) = supplyCap e := Nat.min_eq_right h
  rw [h1, Nat.min_self]

/-- Art. 30(2) and (3): a programme's planned spending respects both limits. -/
def planWithinLimits (e : Envelope) (supply localClaim : Nat) : Bool :=
  decide (supply ≤ supplyCap e) && decide (supply + localClaim ≤ annualCeiling e)

/-- Art. 30(2) and (3): a plan within limits is financed in full. -/
theorem plan_fully_financed (e : Envelope) (s l : Nat) (h : planWithinLimits e s l = true) :
    unionFinancing e s l = s + l := by
  simp only [planWithinLimits, Bool.and_eq_true, decide_eq_true_eq] at h
  unfold unionFinancing
  rw [Nat.min_eq_left h.1, Nat.min_eq_left h.2]

/-! ## Dates (Arts. 7, 32, 33, 37) -/

/-- Art. 37 and the OJ reference: publication on 20 March 2013. -/
def published : Date := ⟨2013, 3, 20⟩

/-- Art. 37: entry into force on the day following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.entryIntoForce published (some .dayFollowing)

/-- Art. 37: the Regulation entered into force on 21 March 2013. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 3, 21⟩ := by decide

/-- Art. 7: deadline for draft amendments on the 2013 banana allocation. -/
def art7Deadline : Date := ⟨2013, 4, 22⟩

/-- Art. 7: payment of the Art. 30(5) aid, not later than 30 June 2013. -/
def bananaPaymentDeadline : Date := ⟨2013, 6, 30⟩

/-- Art. 7, second paragraph: amendments applicable one month after submission absent
    objection. -/
def art7Applicable (submission : Date) (objection : Bool) : Option Date :=
  if objection then none else some (submission.addMonths 1)

/-- Art. 32(1): appropriations for year `y + 1` are communicated by 15 February of year `y`. -/
def appropriationsDeadline (y : Nat) : Date := ⟨y, 2, 15⟩

/-- Art. 32(2): the report on year `y - 1` is due by 30 September of year `y`. -/
def implementationReportDeadline (y : Nat) : Date := ⟨y, 9, 30⟩

/-- Art. 32(3): the `k`-th general report of the Commission (k = 0 for 2015). -/
def generalReportDeadline (k : Nat) : Date := ⟨2015 + 5 * k, 6, 30⟩

/-- Art. 32(1) and (2): within a year, appropriations come before the implementation report. -/
theorem appropriations_before_report (y : Nat) (hy : 1 ≤ y) :
    appropriationsDeadline y < implementationReportDeadline y := by
  apply Date.toDays_lt_of_key_lt
  · have h2 : 28 ≤ daysInMonth y 2 := by
      unfold daysInMonth; by_cases hl : isLeapYear y <;> simp [hl]
    exact ⟨hy, show 1 ≤ 2 by omega, show 2 ≤ 12 by omega, show 1 ≤ 15 by omega, show 15 ≤ daysInMonth y 2 by omega⟩
  · simp [Date.Valid, implementationReportDeadline, daysInMonth] <;> omega
  · simp [Date.key, appropriationsDeadline, implementationReportDeadline]

/-- Art. 33(2): start of the delegation, 21 March 2013. -/
def delegationStart : Date := ⟨2013, 3, 21⟩

/-- Art. 33(2): the delegation starts on the day of entry into force. -/
theorem delegation_from_entryIntoForce : delegationStart = entryIntoForce := by decide

/-- Art. 33(2): end of the `k`-th five-year period of delegation (k = 0 ends in 2018). -/
def delegationPeriodEnd (k : Nat) : Date := ⟨2018 + 5 * k, 3, 21⟩

/-- Art. 33(2): the Commission's report, nine months before the end of the period. -/
def delegationReportDeadline (k : Nat) : Date := ⟨2017 + 5 * k, 6, 21⟩

/-- Art. 33(2): opposition to the tacit extension, three months before the end. -/
def oppositionDeadline (k : Nat) : Date := ⟨2017 + 5 * k, 12, 21⟩

/-- Art. 33(2): report, then opposition deadline, then end of the period, in every period. -/
theorem delegation_deadlines_ordered (k : Nat) :
    delegationReportDeadline k < oppositionDeadline k ∧
      oppositionDeadline k < delegationPeriodEnd k := by
  constructor
  · apply Date.toDays_lt_of_key_lt
    · simp [Date.Valid, delegationReportDeadline, daysInMonth] <;> omega
    · simp [Date.Valid, oppositionDeadline, daysInMonth] <;> omega
    · simp [Date.key, delegationReportDeadline, oppositionDeadline]
  · apply Date.toDays_lt_of_key_lt
    · simp [Date.Valid, oppositionDeadline, daysInMonth] <;> omega
    · simp [Date.Valid, delegationPeriodEnd, daysInMonth] <;> omega
    · simp [Date.key, oppositionDeadline, delegationPeriodEnd]; omega

/-- Art. 33(5): end of the objection period, two months after notification, four if extended. -/
def objectionPeriodEnd (notification : Date) (extended : Bool) : Date :=
  notification.addMonths (if extended then 4 else 2)

end EuLaw.Agriculture.POSEI
