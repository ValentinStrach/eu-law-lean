import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Extraction solvents in foodstuffs: Directive 2009/32/EC

Source: Directive 2009/32/EC of the European Parliament and of the Council of 23 April 2009
on the approximation of the laws of the Member States on extraction solvents used in the
production of foodstuffs and food ingredients (recast), OJ L 141, 6.6.2009, p. 3, CELEX
32009L0032, ELI <https://eur-lex.europa.eu/eli/dir/2009/32/oj>, consolidated version
02009L0032-20230216 (amended by Commission Directives 2010/59/EU and (EU) 2022/2259 and
Commission Delegated Directive (EU) 2022/2390), retrieved from CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the Directive applies to extraction solvents used in the production of foodstuffs
  and food ingredients, not to those of additives, vitamins and other nutritional additives
  unless listed in Annex I, without prejudice to more specific rules; a solvent dissolves a
  foodstuff or a component, including a contaminant; an extraction solvent is used in
  extraction, is removed, and may leave an unintentional but technically unavoidable residue
  or derivative.
* Art. 2: the Member States authorise the Annex I substances under the conditions of use and
  maximum residue limits, and may not obstruct their marketing when they comply; no other
  substances and no extension beyond Annex I; water with acidity regulators and other food
  substances with solvent properties are authorised.
* Art. 3: the solvents contain no toxicologically dangerous amount of any substance, at most
  1 mg/kg of arsenic and 1 mg/kg of lead, and meet the specific purity criteria.
* Art. 4: the Commission amends Annex I, adopts the methods of analysis (b), the sampling and
  analysis methods (c) and, if necessary, the specific purity criteria, in particular for
  mercury and cadmium (d); (b) and (c) under the regulatory procedure with scrutiny of
  Art. 6(2), (a) and (d) under Art. 6(3), or the urgency procedure of Art. 6(4).
* Art. 5: a Member State may temporarily suspend or restrict the use on detailed grounds of
  danger to health, with reasons and information to the others and the Commission; the
  Commission examines and may adopt measures, and a Member State may keep its measures until
  the amendments enter into force in its territory.
* Art. 6: the Standing Committee on the Food Chain and Animal Health assists the Commission,
  with the periods of Article 5a of Decision 1999/468/EC set at two months, one month and two
  months.
* Art. 7: the six labelling particulars (a) to (f) must be visible, legible and indelible;
  (c), (d), (e) and (f) may appear on the trade documents instead; Member States may not
  require more; sale prohibited if the particulars are not in a language easily understood.
* Art. 8: the Directive also applies to imports, not to products intended for export outside
  the Union.
* Art. 9: Regulation 88/344/EEC is repealed, its references construed as references to this
  Directive.
* Art. 10: entry into force on the twentieth day following publication (OJ of 6 June 2009, so
  26 June 2009).
* Art. 11: addressed to the Member States.
* Annex I, Part I: seven extraction solvents usable in compliance with good manufacturing
  practice (propane, butane, ethyl acetate, ethanol, carbon dioxide, acetone, nitrous oxide).
* Annex I, Part II: maximum residue limits, e.g. hexane 1 mg/kg in the fat, oil or cocoa
  butter, 10 mg/kg in food containing defatted protein products and flours, 30 mg/kg in
  defatted soya products as sold to the final consumer, 5 mg/kg in defatted cereal germs;
  dichloromethane 2 mg/kg in roasted coffee and 5 mg/kg in tea; methanol and propan-2-ol
  10 mg/kg for all uses; dimethyl ether 0,009 mg/kg in defatted animal protein products and
  3 mg/kg in collagen; the combined use of hexane and ethylmethylketone is forbidden, and
  n-hexane in it is at most 50 mg/kg.

Assumptions:
* Residues are compared in mg/kg with the Annex limits as they are read in the table.
* Annex I is modelled only for the values cited above.
* The package/trade-document split of Art. 7 is modelled by item numbers.

Not modelled: the remaining Annex I rows, Annex II (repealed acts and transposition
time-limits) and Annex III (correlation table).
-/

namespace EuLaw.Food.ExtractionSolvents

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: definitions -/

/-- An extraction solvent (Art. 1(2)(b)). -/
structure ExtractionSolvent where
  usedInExtraction : Bool
  removed : Bool
  /-- An unintentional but technically unavoidable residue may remain. -/
  residueUnavoidable : Bool
  deriving Repr

/-- Art. 1(2)(b): an extraction solvent is used in extraction and removed; the possible
    unavoidable residue does not change this. -/
def isExtractionSolvent (e : ExtractionSolvent) : Bool :=
  e.usedInExtraction && e.removed

/-- Art. 1(2)(b): a residue may remain without changing the qualification. -/
theorem residue_does_not_exclude (r : Bool) :
    isExtractionSolvent { usedInExtraction := true, removed := true, residueUnavoidable := r } =
      true := rfl

/-- Art. 1(2)(b): a solvent not removed is not an extraction solvent. -/
theorem not_removed (r : Bool) :
    isExtractionSolvent { usedInExtraction := true, removed := false, residueUnavoidable := r } =
      false := rfl

/-! ## Art. 2: authorisation -/

/-- Art. 2(1): a substance is authorised when listed in Annex I and complying with its
    conditions. -/
def authorised (listedInAnnexI conditionsMet : Bool) : Bool := listedInAnnexI && conditionsMet

/-- Art. 2(2): an unlisted substance is not authorised. -/
theorem unlisted_not_authorised : authorised false true = false := rfl

/-- Art. 2(1): a residue within the maximum is allowed. -/
def withinMRL (residue mrl : Nat) : Bool := decide (residue ≤ mrl)

/-- Art. 2(1): the hexane limit of 1 mg/kg is met at 1. -/
theorem mrl_at_limit : withinMRL 1 1 = true := rfl

/-- Art. 2(1): and exceeded at 2. -/
theorem mrl_exceeded : withinMRL 2 1 = false := rfl

/-- Art. 2(1): a compliant product may not be obstructed. -/
def mayObstruct (compliant : Bool) : Bool := !compliant

/-- Art. 2(1): a compliant product is not obstructed. -/
theorem no_obstruction_when_compliant : mayObstruct true = false := rfl

/-- Art. 2(3): water, with or without acidity regulators, is authorised. -/
def waterAuthorised : Bool := true

/-- Art. 2(3): water is authorised. -/
theorem water_is_authorised : waterAuthorised = true := rfl

/-! ## Art. 3: purity criteria -/

/-- Art. 3(b): the arsenic limit, in mg/kg. -/
def arsenicLimit : Nat := 1

/-- Art. 3(b): the lead limit, in mg/kg. -/
def leadLimit : Nat := 1

/-- Art. 3(b): purity requires both limits to be met. -/
def withinPurity (arsenic lead : Nat) : Bool :=
  decide (arsenic ≤ arsenicLimit) && decide (lead ≤ leadLimit)

/-- Art. 3(b): at both limits, pure. -/
theorem purity_at_limits : withinPurity 1 1 = true := rfl

/-- Art. 3(b): arsenic above the limit fails. -/
theorem arsenic_above : withinPurity 2 0 = false := rfl

/-- Art. 3(b): lead above the limit fails. -/
theorem lead_above : withinPurity 0 2 = false := rfl

/-! ## Art. 4: powers of the Commission -/

/-- Art. 4: the four Commission measures. -/
def commissionMeasures : List String :=
  ["amend Annex I", "methods of analysis", "sampling and analysis of solvents",
    "specific purity criteria"]

/-- Art. 4: four measures. -/
theorem measure_count : commissionMeasures.length = 4 := rfl

/-- Art. 4(d): mercury and cadmium limits are possible. -/
def heavyMetalCriteriaPossible : Bool := true

/-- Art. 4(d): they are possible. -/
theorem possible_heavy_metal_criteria : heavyMetalCriteriaPossible = true := rfl

/-! ## Art. 5: safeguard clause -/

/-- Art. 5(1): a Member State may suspend or restrict on detailed grounds of danger to
    health. -/
def maySuspend (detailedGrounds : Bool) : Bool := detailedGrounds

/-- Art. 5(1): without detailed grounds, no suspension. -/
theorem no_suspension_without_grounds : maySuspend false = false := rfl

/-- Art. 5(3): the Member State may keep its measures until the amendments enter into force
    in its territory. -/
def mayRetain (amendmentsInForce : Bool) : Bool := !amendmentsInForce

/-- Art. 5(3): before the amendments in force, the measures may be kept. -/
theorem measures_kept_before_amendment : mayRetain false = true := rfl

/-! ## Art. 6: committee -/

/-- Art. 6(3): the scrutiny periods in months (Article 5a(3)(c), (4)(b) and (4)(e) of
    Decision 1999/468/EC). -/
def scrutinyPeriods : List Nat := [2, 1, 2]

/-- Art. 6(3): three periods. -/
theorem scrutiny_period_count : scrutinyPeriods.length = 3 := rfl

/-- Art. 6(3): the first and third periods are two months, the middle one month. -/
theorem scrutiny_periods_values : scrutinyPeriods[0]? = some 2 ∧ scrutinyPeriods[1]? = some 1 ∧
    scrutinyPeriods[2]? = some 2 := by decide

/-! ## Art. 7: labelling -/

/-- Art. 7(1): the six particulars, numbered (a) to (f). -/
def labelItems : List Nat := [1, 2, 3, 4, 5, 6]

/-- Art. 7(1): six particulars. -/
theorem label_item_count : labelItems.length = 6 := rfl

/-- Art. 7(1): the particulars that must be on the packaging itself, (a) and (b). -/
def packageItems : List Nat := [1, 2]

/-- Art. 7(2): the particulars that may be on the trade documents, (c) to (f). -/
def tradeDocumentItems : List Nat := [3, 4, 5, 6]

/-- Art. 7(1) and (2): the package and trade-document items together are the six
    particulars. -/
theorem items_partition : packageItems ++ tradeDocumentItems = labelItems := rfl

/-- Art. 7(2): the two sets are disjoint. -/
theorem items_disjoint : packageItems.all (fun i => !tradeDocumentItems.contains i) = true := by
  decide

/-- Art. 7(4): the particulars must be in a language easily understood, or the sale is
    prohibited. -/
def saleAllowed (languageUnderstood alternativeInformation : Bool) : Bool :=
  languageUnderstood || alternativeInformation

/-- Art. 7(4): without an understood language and without other measures, no sale. -/
theorem no_sale_without_language : saleAllowed false false = false := rfl

/-! ## Art. 8: imports and exports -/

/-- Art. 8: the Directive applies to imports and not to exports. -/
def appliesToProduct (forExport : Bool) : Bool := !forExport

/-- Art. 8(1): an imported product is covered. -/
theorem imports_covered : appliesToProduct false = true := rfl

/-- Art. 8(2): an exported product is not. -/
theorem exports_not_covered : appliesToProduct true = false := rfl

/-! ## Arts. 9 to 11: repeal, entry into force, addressees -/

/-- Art. 9: the repealed Directive. -/
def inForceAfterRepeal (oldDirective : Bool) : Bool := !oldDirective

/-- Art. 9: the old Directive is no longer in force. -/
theorem old_directive_repealed : inForceAfterRepeal true = false := rfl

/-- Art. 9: this Directive is. -/
theorem this_directive_in_force : inForceAfterRepeal false = true := rfl

/-- Publication in the Official Journal (OJ L 141, 6.6.2009, p. 3). -/
def published : Date := ⟨2009, 6, 6⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 10: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 10: entry into force on 26 June 2009. -/
theorem inForce_day : inForce.toDays = (⟨2009, 6, 26⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 11: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 11: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-- Art. 11: any other subject is not. -/
theorem not_addressed_other : addressed false = false := rfl

/-! ## Annex I: extraction solvents and maximum residue limits -/

/-- Annex I, Part I: the solvents usable under good manufacturing practice. -/
def gmpSolvents : List String :=
  ["propane", "butane", "ethyl acetate", "ethanol", "carbon dioxide", "acetone",
    "nitrous oxide"]

/-- Annex I, Part I: seven solvents. -/
theorem gmp_solvent_count : gmpSolvents.length = 7 := rfl

/-- A maximum residue limit of Annex I, Part II. -/
structure MRL where
  application : String
  limitMgPerKg : Nat
  deriving Repr

/-- Annex I, Part II: the hexane maximum residue limits. -/
def hexaneMRLs : List MRL :=
  [⟨"fats and oils, cocoa butter", 1⟩, ⟨"food with defatted protein products and flours", 10⟩,
    ⟨"defatted soya products as sold", 30⟩, ⟨"defatted cereal germs", 5⟩]

/-- Annex I, Part II: four hexane limits. -/
theorem hexane_mrl_count : hexaneMRLs.length = 4 := rfl

/-- Annex I, Part II: the highest hexane limit is the soya one, 30 mg/kg. -/
theorem hexane_max_limit : (hexaneMRLs.map (·.limitMgPerKg)).foldl max 0 = 30 := rfl

/-- Annex I, Part II: the combined use of hexane and ethylmethylketone is forbidden. -/
def combinedUseAllowed (hexane ethylmethylketone : Bool) : Bool :=
  !(hexane && ethylmethylketone)

/-- Annex I, Part II: both together are forbidden. -/
theorem combined_use_forbidden : combinedUseAllowed true true = false := rfl

/-- Annex I, Part II: either alone is allowed. -/
theorem single_use_allowed : combinedUseAllowed true false = true := rfl

/-- Annex I, Part II: the n-hexane limit in ethylmethylketone, in mg/kg. -/
def nHexaneLimit : Nat := 50

/-- Annex I, Part II: 50 mg/kg is at the limit. -/
theorem n_hexane_at_limit : withinMRL 50 nHexaneLimit = true := rfl

/-- Annex I, Part II: 51 mg/kg is above it. -/
theorem n_hexane_above : withinMRL 51 nHexaneLimit = false := rfl

end EuLaw.Food.ExtractionSolvents
