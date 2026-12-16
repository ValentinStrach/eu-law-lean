import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Consumer.Dir2019_771

/-!
# Directive (EU) 2024/2853 on liability for defective products

ELI: <http://data.europa.eu/eli/dir/2024/2853/oj>. Text used: the consolidated version
02024L2853-20241118 retrieved from CELLAR, which already incorporates the corrigendum published in
OJ L of 7 May 2026 (marked C1, correcting Art. 2(1)). CELLAR records no amending act. The
Directive repeals Council Directive 85/374/EEC with effect from 9 December 2026 (Art. 21). The
consolidated text carries no recitals, so no reading below relies on a recital. No judgment of the
Court of Justice is linked to the Directive on CELLAR and none is cited; judgments on Directive
85/374/EEC are not treated as applying this Directive.

Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 1: liability for damage suffered by natural persons.
* Art. 2(1), as corrected: the Directive applies to products placed on the market or put into
  service after 8 December 2026, that is from 9 December 2026. Art. 21: Directive 85/374/EEC is
  repealed with effect from 9 December 2026 but continues to apply to products placed on the
  market or put into service before that date. The two rules meet without gap or overlap.
* Art. 2(2): free and open-source software developed or supplied outside the course of a
  commercial activity is excluded. Art. 2(3): damage from nuclear accidents covered by
  international conventions is excluded. Art. 2(4)(b): contractual and other non-contractual
  rights are not affected (here: the legal guarantee of Directive 2019/771).
* Art. 3: full harmonisation; national divergence only where the Directive provides for it
  (Arts. 8(5), 13(2), 16(2), 18).
* Art. 4(1) to (4): a product is any movable, including electricity, digital manufacturing files,
  raw materials and software; a related service is a component, not a product.
* Art. 5: the injured natural person, successors, subrogated persons and representatives.
* Art. 6(1): death and personal injury, including medically recognised damage to psychological
  health; property, except the defective product itself, a product damaged by a defective
  component integrated within the manufacturer's control, and property used exclusively for
  professional purposes; destruction or corruption of data not used for professional purposes.
  Art. 6(2): all material losses, non-material losses as far as national law compensates them.
  The Directive has no lower threshold and no ceiling for any type of damage.
* Art. 7: defectiveness (safety a person is entitled to expect or that Union or national law
  requires), the nine listed circumstances, the relevant moment (Art. 7(2)(e)) and Art. 7(3)
  (a better product is not by itself a defect).
* Art. 8: the manufacturer, the component manufacturer, the substantial modifier (Art. 8(2)); for
  a manufacturer established outside the Union the importer and the authorised representative,
  and the fulfilment service provider only where there is neither; the distributor (Art. 8(3)) and
  the online platform (Art. 8(4)) only where no Union operator can be identified and they fail to
  identify one, or their own supplier, within one month of the injured person's request.
* Art. 9(1) to (3): disclosure ordered on a plausible claim, limited to what is necessary and
  proportionate.
* Art. 10: the claimant proves defect, damage and causation; presumptions of defectiveness
  (failure to disclose, non-compliance with mandatory safety requirements protecting against the
  risk of the damage, obvious malfunction), of causation (damage typically consistent with the
  defect), and the Art. 10(4) presumptions in cases of excessive difficulty; all are rebuttable
  (Art. 10(5)).
* Art. 11(1)(a) to (g): exemptions, including the development risk defence (e); Art. 11(2): the
  later-defect defence (c) is not available where the defect is due to a related service,
  software including updates, a lack of safety updates, or a substantial modification, within the
  manufacturer's control.
* Art. 12: joint and several liability; no recourse against a micro or small manufacturer of a
  software component that agreed a waiver.
* Art. 13: no reduction for the act of a third party; reduction possible for the injured person's
  fault. Art. 14: recourse between liable operators. Art. 15: no contractual or national
  limitation or exclusion.
* Art. 16: limitation period of three years from the day the injured person became aware, or
  should reasonably have become aware, of the damage, the defect and the identity of the liable
  operator; national suspension and interruption rules apply.
* Art. 17: expiry ten years after placing on the market or putting into service (or after making
  available again following a substantial modification), 25 years where latency of a personal
  injury prevented proceedings within ten years; proceedings started in time preserve the claim.
* Art. 18: existing development risk measures notified by 9 December 2026; new measures limited to
  product categories, justified and proportionate, held in abeyance for six months after
  notification unless the Commission gives its opinion earlier.
* Art. 20: evaluation by 9 December 2030 and every five years thereafter.
* Art. 22(1): transposition by 9 December 2026. Art. 23: entry into force on the twentieth day
  after publication (OJ L of 18 November 2024), i.e. 8 December 2024.

Not modelled: Art. 2(4)(a) and (c), Art. 4 definitions other than product, component, related
service and manufacturer's control, Art. 9(4) to (7) (trade secrets, presentation of evidence),
Art. 19 (publication of judgments) and Art. 24 (addressees). Directive 85/374/EEC itself is not
modelled; the model only says which regime applies.

## Assumptions

* Evaluative findings (safety expectations, plausibility, excessive difficulty, likelihood,
  typical consistency, probable later defect, state of knowledge, control) are Boolean inputs.
* The regime is fixed by the date on which the product was first placed on the market or, if it
  never was, put into service. Whether a substantial modification after 8 December 2026 brings an
  earlier product under this Directive is not settled by Art. 2(1); the model uses the original
  date and leaves that question open.
* Periods in months and years end on the same calendar date (the last day of the month where that
  date does not exist), the end day included, as in Art. 3(2)(c) of Regulation 1182/71; the
  limitation period runs from the latest of the three awareness dates; national suspension or
  interruption is entered as a number of extra days.
* Data "used for professional purposes" (Art. 6(1)(c)) excludes data used partly for professional
  purposes, whereas property is excluded only if used exclusively for professional purposes
  (Art. 6(1)(b)(iii)): the wording differs and the model follows it.
* The later-defect defence (Art. 11(1)(c)) and Art. 11(2) are modelled for every operator; the
  defences of Art. 11(1)(a) are open to manufacturers (including component manufacturers and
  substantial modifiers, who are manufacturers under Art. 8(2)) and importers; (b) only to
  distributors.
* Art. 8(1)(c) is triggered by one flag for the manufacturer of the product or of the component
  being established outside the Union.
* Art. 13(2): the reduction for the injured person's fault is a share in basis points fixed by the
  court under national law; amounts are in cents.
-/

namespace EuLaw.Consumer.ProductLiability

open EuLaw.Time

/-! ## Dates and the choice of regime (Arts. 2(1), 18(1), 20, 21, 22 and 23) -/

/-- Art. 23: publication in the Official Journal, OJ L, 2024/2853, 18 November 2024. -/
def published : Date := ⟨2024, 11, 18⟩

/-- Art. 23: entry into force, the twentieth day following publication. -/
def entryIntoForce : Date := ⟨2024, 12, 8⟩

/-- Art. 23: the date follows from the reusable twentieth-day rule. -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce published none = entryIntoForce := by
  decide

/-- Art. 2(1), as corrected: the Directive applies to products placed on the market or put into
    service after this day. -/
def lastDayBefore : Date := ⟨2026, 12, 8⟩

/-- Art. 21: repeal of Directive 85/374/EEC with effect from this day; the old Directive still
    governs products placed on the market or put into service before it. Also the first day
    covered by Art. 2(1). -/
def repealDate : Date := ⟨2026, 12, 9⟩

/-- Art. 22(1): transposition deadline. -/
def transpositionDeadline : Date := ⟨2026, 12, 9⟩

/-- Art. 18(1): deadline to notify existing measures derogating from the development risk
    defence. -/
def devRiskNotificationDeadline : Date := ⟨2026, 12, 9⟩

/-- Art. 20: due date of the `k`-th evaluation report (0 for the first, by 9 December 2030, then
    every five years). -/
def evaluationDue (k : Nat) : Date := ⟨2030 + 5 * k, 12, 9⟩

/-- Arts. 2(1) and 21: the liability regime governing a product. -/
inductive Regime where
  /-- Directive 85/374/EEC, still applicable to older products (Art. 21). -/
  | dir85_374
  /-- Directive (EU) 2024/2853. -/
  | dir2024_2853
  deriving Repr, DecidableEq

/-- Art. 2(1): products placed on the market or put into service after 8 December 2026. -/
def newDirectiveApplies (placedOn : Date) : Bool := decide (lastDayBefore < placedOn)

/-- Art. 21: Directive 85/374/EEC continues to apply to products placed on the market or put into
    service before 9 December 2026. -/
def oldDirectiveApplies (placedOn : Date) : Bool := decide (placedOn < repealDate)

/-- Arts. 2(1) and 21: the regime for a product, by the date on which it was placed on the market
    or put into service. -/
def regime (placedOn : Date) : Regime :=
  if newDirectiveApplies placedOn then .dir2024_2853 else .dir85_374

/-- Helper for Arts. 2(1) and 21: 9 December 2026 is the day after 8 December 2026. -/
theorem repealDate_succ : lastDayBefore.toDays + 1 = repealDate.toDays := by decide

/-- Arts. 2(1) and 21: exactly one of the two Directives applies to every product: the corrected
    Art. 2(1) and Art. 21 leave neither gap nor overlap. -/
theorem exactly_one (d : Date) : newDirectiveApplies d = !oldDirectiveApplies d := by
  have hs := repealDate_succ
  unfold newDirectiveApplies oldDirectiveApplies
  by_cases h : lastDayBefore < d
  · have h1 : lastDayBefore.toDays < d.toDays := h
    have h2 : ¬ d < repealDate := by
      intro h3
      have h4 : d.toDays < repealDate.toDays := h3
      omega
    simp [h, h2]
  · have h1 : ¬ lastDayBefore.toDays < d.toDays := h
    have h2 : d < repealDate := by
      show d.toDays < repealDate.toDays
      omega
    simp [h, h2]

/-- Arts. 2(1) and 21: the new Directive governs a product if and only if it was placed on the
    market or put into service on or after 9 December 2026. -/
theorem regime_new_iff (d : Date) : regime d = .dir2024_2853 ↔ repealDate ≤ d := by
  have hs := repealDate_succ
  unfold regime newDirectiveApplies
  by_cases h : lastDayBefore < d
  · have h1 : lastDayBefore.toDays < d.toDays := h
    have h2 : repealDate ≤ d := by
      show repealDate.toDays ≤ d.toDays
      omega
    simp [h, h2]
  · have h1 : ¬ lastDayBefore.toDays < d.toDays := h
    have h2 : ¬ repealDate ≤ d := by
      intro h3
      have h4 : repealDate.toDays ≤ d.toDays := h3
      omega
    simp [h, h2]

/-- Arts. 2(1) and 21: the regime switches on 9 December 2026. -/
theorem regime_switch :
    regime ⟨2026, 12, 8⟩ = .dir85_374 ∧ regime ⟨2026, 12, 9⟩ = .dir2024_2853 := by
  decide

/-- Arts. 2(1) and 21: once the new Directive applies, it applies to every later product. -/
theorem regime_mono {a b : Date} (hab : a ≤ b) (ha : regime a = .dir2024_2853) :
    regime b = .dir2024_2853 := by
  rw [regime_new_iff] at ha ⊢
  have h1 : repealDate.toDays ≤ a.toDays := ha
  have h2 : a.toDays ≤ b.toDays := hab
  show repealDate.toDays ≤ b.toDays
  omega

/-- Arts. 21 and 22(1): repeal, application and transposition fall on the same day. -/
theorem dates_aligned :
    repealDate = transpositionDeadline ∧ repealDate = devRiskNotificationDeadline := by
  decide

/-- Art. 20: evaluations are five years apart and the first is due on 9 December 2030. -/
theorem evaluation_every_five_years (k : Nat) :
    (evaluationDue (k + 1)).year = (evaluationDue k).year + 5 ∧
      evaluationDue 0 = ⟨2030, 12, 9⟩ := by
  refine ⟨?_, rfl⟩
  simp only [evaluationDue]
  omega

/-! ## Scope and products (Arts. 1, 2 and 4) -/

/-- Art. 4(1) to (4): kinds of item for the definition of product. -/
inductive ItemKind where
  /-- A tangible movable, even if integrated into another movable or an immovable. -/
  | movable
  /-- Electricity. -/
  | electricity
  /-- A digital manufacturing file (Art. 4(2)). -/
  | digitalManufacturingFile
  /-- A raw material. -/
  | rawMaterial
  /-- Software. -/
  | software
  /-- A related service (Art. 4(3)): a component, not a product. -/
  | relatedService
  /-- An immovable. -/
  | immovable
  /-- Any other service. -/
  | otherService
  deriving Repr, DecidableEq

/-- Art. 4(1): what counts as a product. -/
def ItemKind.isProduct : ItemKind → Bool
  | .movable | .electricity | .digitalManufacturingFile | .rawMaterial | .software => true
  | .relatedService | .immovable | .otherService => false

/-- Art. 4(4): a component is any item, tangible or intangible, raw material or related service,
    integrated into or inter-connected with a product. -/
def ItemKind.isComponent (k : ItemKind) (integrated : Bool) : Bool :=
  integrated && (k.isProduct || k == .relatedService)

/-- Arts. 1, 2 and 4(1): the facts deciding whether the Directive applies to a claim. -/
structure ScopeFacts where
  /-- The item that caused the damage. -/
  kind : ItemKind
  /-- Date on which it was placed on the market or, if never placed, put into service. -/
  placedOn : Date
  /-- Art. 2(2): free and open-source software. -/
  freeOpenSource : Bool := false
  /-- Art. 2(2): developed or supplied in the course of a commercial activity. -/
  commercialActivity : Bool := true
  /-- Art. 2(3): damage from a nuclear accident covered by an international convention ratified
      by Member States. -/
  nuclearConvention : Bool := false
  deriving Repr

/-- Art. 2(2): free and open-source software outside a commercial activity is excluded. -/
def ScopeFacts.fossExcluded (f : ScopeFacts) : Bool :=
  f.kind == .software && f.freeOpenSource && !f.commercialActivity

/-- Arts. 2 and 4(1): the Directive applies to the claim. -/
def ScopeFacts.inScope (f : ScopeFacts) : Bool :=
  f.kind.isProduct && newDirectiveApplies f.placedOn && !f.fossExcluded && !f.nuclearConvention

/-- Art. 4(1): software is a product. -/
theorem software_is_product : ItemKind.software.isProduct = true := rfl

/-- Art. 2(2): free and open-source software supplied outside a commercial activity is out of
    scope. -/
theorem foss_noncommercial_out (f : ScopeFacts) (hk : f.kind = .software)
    (hf : f.freeOpenSource = true) (hc : f.commercialActivity = false) : f.inScope = false := by
  simp [ScopeFacts.inScope, ScopeFacts.fossExcluded, hk, hf, hc]

/-- Art. 2(2): free and open-source software supplied in a commercial activity stays in scope. -/
theorem foss_commercial_in (f : ScopeFacts) (hk : f.kind = .software)
    (hc : f.commercialActivity = true) (hd : newDirectiveApplies f.placedOn = true)
    (hn : f.nuclearConvention = false) : f.inScope = true := by
  simp [ScopeFacts.inScope, ScopeFacts.fossExcluded, hk, hc, hd, hn, ItemKind.isProduct]

/-- Arts. 2(1) and 21: a product placed on the market before 9 December 2026 is never in scope. -/
theorem old_product_out (f : ScopeFacts) (h : f.placedOn < repealDate) : f.inScope = false := by
  have hs := repealDate_succ
  have h1 : f.placedOn.toDays < repealDate.toDays := h
  have h2 : ¬ lastDayBefore < f.placedOn := by
    intro h3
    have h4 : lastDayBefore.toDays < f.placedOn.toDays := h3
    omega
  simp [ScopeFacts.inScope, newDirectiveApplies, h2]

/-! ## Claimants (Arts. 1 and 5) -/

/-- Art. 5: who brings the claim. -/
inductive Claimant where
  /-- Art. 5(1): the injured natural person. -/
  | injuredPerson
  /-- Art. 5(2)(a): a successor to the injured person's right. -/
  | successor
  /-- Art. 5(2)(a): a person subrogated to the right, such as an insurer. -/
  | subrogated
  /-- Art. 5(2)(b): a person acting on behalf of injured persons under Union or national law. -/
  | representative
  /-- A legal person claiming for its own damage: outside Arts. 1 and 5(1). -/
  | legalPersonOwnDamage
  deriving Repr, DecidableEq

/-- Arts. 1 and 5: the claimant may claim compensation under the Directive. -/
def Claimant.mayClaim : Claimant → Bool
  | .legalPersonOwnDamage => false
  | _ => true

/-! ## Damage and compensation (Arts. 6, 13 and 15) -/

/-- Art. 6(1)(b): facts on damaged property. -/
structure PropertyFacts where
  /-- Art. 6(1)(b)(i): the damaged property is the defective product itself. -/
  defectiveProductItself : Bool := false
  /-- Art. 6(1)(b)(ii): a product damaged by a defective component integrated into it by its
      manufacturer or within that manufacturer's control. -/
  damagedByOwnComponent : Bool := false
  /-- Art. 6(1)(b)(iii): property used exclusively for professional purposes. -/
  exclusivelyProfessional : Bool := false
  deriving Repr, DecidableEq

/-- Art. 6(1): types of damage. -/
inductive Damage where
  /-- Art. 6(1)(a): death. -/
  | death
  /-- Art. 6(1)(a): personal injury. -/
  | personalInjury
  /-- Art. 6(1)(a): damage to psychological health, compensable only if medically recognised. -/
  | psychological (medicallyRecognised : Bool)
  /-- Art. 6(1)(b): damage to or destruction of property. -/
  | property (p : PropertyFacts)
  /-- Art. 6(1)(c): destruction or corruption of data. -/
  | data (usedForProfessionalPurposes : Bool)
  /-- Pure economic loss not resulting from any of the above: not covered by Art. 6(1). -/
  | pureEconomicLoss
  deriving Repr, DecidableEq

/-- Art. 6(1): the type of damage is compensable under the Directive. -/
def Damage.compensable : Damage → Bool
  | .death | .personalInjury => true
  | .psychological m => m
  | .property p => !p.defectiveProductItself && !p.damagedByOwnComponent &&
      !p.exclusivelyProfessional
  | .data prof => !prof
  | .pureEconomicLoss => false

/-- Art. 6(1)(b)(iii): property used for mixed private and professional purposes is covered. -/
theorem mixed_use_property_covered :
    (Damage.property { exclusivelyProfessional := false }).compensable = true := rfl

/-- Art. 6(1)(c): data used for professional purposes are not covered (counterpart of
    `mixed_use_property_covered`: the data exclusion is not limited to exclusive use). -/
theorem professional_data_not_covered : (Damage.data true).compensable = false := rfl

/-- Art. 6(1)(b)(i): the defective product itself is never compensated under the Directive. -/
theorem product_itself_excluded (p : PropertyFacts) (h : p.defectiveProductItself = true) :
    (Damage.property p).compensable = false := by
  simp [Damage.compensable, h]

/-- Art. 6: one head of damage with its losses in cents. -/
structure Head where
  /-- The type of damage. -/
  damage : Damage
  /-- Art. 6(2): material losses resulting from the damage, in cents. -/
  material : Nat
  /-- Art. 6(2): non-material losses, in cents. -/
  nonMaterial : Nat := 0
  deriving Repr

/-- Art. 6(2): compensation for one head: all material losses, and non-material losses where
    national law compensates them; no lower threshold and no ceiling. -/
def Head.award (nonMaterialUnderNationalLaw : Bool) (h : Head) : Nat :=
  if h.damage.compensable then
    h.material + (if nonMaterialUnderNationalLaw then h.nonMaterial else 0)
  else 0

/-- Art. 6(2): total compensation for several heads. -/
def totalAward (nm : Bool) : List Head → Nat
  | [] => 0
  | h :: t => h.award nm + totalAward nm t

/-- Art. 6(2): every material loss of a compensable head is covered in full, whatever its amount:
    there is no lower threshold and no ceiling. -/
theorem all_material_losses (nm : Bool) (h : Head) (hc : h.damage.compensable = true) :
    h.material ≤ h.award nm := by
  simp only [Head.award, hc, ↓reduceIte]
  omega

/-- Art. 6(2): without non-material losses the award equals the material loss exactly. -/
theorem award_exact (h : Head) (hc : h.damage.compensable = true) :
    h.award false = h.material := by
  simp [Head.award, hc]

/-- Art. 6(2): a further head of damage never lowers the total. -/
theorem totalAward_mono (nm : Bool) (h : Head) (hs : List Head) :
    totalAward nm hs ≤ totalAward nm (h :: hs) := by
  simp only [totalAward]
  omega

/-- Art. 13: the injured person's share of fault and any contribution by a third party. -/
structure Fault where
  /-- Art. 13(1): a third party contributed to the damage. -/
  thirdPartyContributed : Bool := false
  /-- Art. 13(2): reduction for the fault of the injured person (or of a person for whom the
      injured person is responsible), in basis points, fixed under national law. -/
  injuredFaultBp : Nat := 0
  deriving Repr

/-- Arts. 13 and 15: the award after reduction; third-party contribution and contractual clauses
    limiting liability have no effect. -/
def finalAward (amount : Nat) (f : Fault) (_contractualCap : Option Nat) : Nat :=
  amount - amount * min f.injuredFaultBp 10000 / 10000

/-- Art. 13: the reduced award never exceeds the full amount. -/
theorem finalAward_le (amount : Nat) (f : Fault) (c : Option Nat) :
    finalAward amount f c ≤ amount := by
  unfold finalAward
  omega

/-- Art. 13(1): the act of a third party does not reduce liability. -/
theorem third_party_no_reduction (amount : Nat) (f : Fault) (c : Option Nat) (b : Bool) :
    finalAward amount { f with thirdPartyContributed := b } c = finalAward amount f c := rfl

/-- Art. 13(1): without fault of the injured person the full amount is due. -/
theorem no_fault_full (amount : Nat) (f : Fault) (c : Option Nat) (h : f.injuredFaultBp = 0) :
    finalAward amount f c = amount := by
  simp [finalAward, h]

/-- Art. 15: a contractual clause limiting or excluding liability is without effect. -/
theorem contractual_cap_ineffective (amount : Nat) (f : Fault) (c : Option Nat) :
    finalAward amount f c = finalAward amount f none := rfl

/-! ## Defectiveness (Art. 7) -/

/-- Art. 7(2): the circumstances taken into account. -/
inductive Circumstance where
  /-- Art. 7(2)(a): presentation and characteristics. -/
  | presentation
  /-- Art. 7(2)(b): reasonably foreseeable use. -/
  | foreseeableUse
  /-- Art. 7(2)(c): ability to continue to learn or acquire new features. -/
  | continuedLearning
  /-- Art. 7(2)(d): foreseeable effect of other products used together. -/
  | otherProducts
  /-- Art. 7(2)(e): moment of placing on the market or of leaving the manufacturer's control. -/
  | moment
  /-- Art. 7(2)(f): product safety requirements, including cybersecurity. -/
  | safetyRequirements
  /-- Art. 7(2)(g): recalls and other interventions. -/
  | recall
  /-- Art. 7(2)(h): specific needs of the intended group of users. -/
  | userNeeds
  /-- Art. 7(2)(i): failure of a product whose purpose is to prevent damage. -/
  | preventivePurpose
  deriving Repr, DecidableEq

/-- Art. 7(2): the list of circumstances, points (a) to (i); it is not exhaustive. -/
def circumstances : List Circumstance :=
  [.presentation, .foreseeableUse, .continuedLearning, .otherProducts, .moment,
   .safetyRequirements, .recall, .userNeeds, .preventivePurpose]

/-- Art. 7(2): every listed circumstance is in the list, which has nine points. -/
theorem circumstances_complete (c : Circumstance) :
    c ∈ circumstances ∧ circumstances.length = 9 := by
  cases c <;> decide

/-- Art. 7: findings on defectiveness. -/
structure DefectFacts where
  /-- Art. 7(1): the product does not provide the safety a person is entitled to expect. -/
  belowExpectedSafety : Bool := false
  /-- Art. 7(1): it does not provide the safety required under Union or national law. -/
  belowRequiredSafety : Bool := false
  /-- Art. 7(3): a better product, update or upgrade has been placed on the market. -/
  betterProductAvailable : Bool := false
  deriving Repr

/-- Art. 7(1): the product is defective. -/
def DefectFacts.defective (f : DefectFacts) : Bool :=
  f.belowExpectedSafety || f.belowRequiredSafety

/-- Art. 7(3): a better product does not by itself make a product defective. -/
theorem better_product_irrelevant (f : DefectFacts) (b : Bool) :
    ({ f with betterProductAvailable := b }).defective = f.defective := rfl

/-- Art. 7(2)(e): the relevant moment is the placing on the market or putting into service or,
    where the manufacturer retains control, the moment the product left that control. -/
def assessmentMoment (placedOn : Date) (leftControlOn : Option Date) : Date :=
  leftControlOn.getD placedOn

/-! ## Disclosure and burden of proof (Arts. 9 and 10) -/

/-- Art. 9(1) and (3): a request for disclosure against the defendant. -/
structure Disclosure where
  /-- Art. 9(1): the claimant requested disclosure. -/
  requested : Bool := false
  /-- Art. 9(1): the claimant presented facts and evidence supporting plausibility. -/
  plausible : Bool := false
  /-- Art. 9(3): the evidence sought is necessary and proportionate. -/
  proportionate : Bool := true
  /-- The defendant disclosed the evidence ordered. -/
  disclosed : Bool := false
  deriving Repr

/-- Art. 9(1) and (3): the court orders disclosure. -/
def Disclosure.ordered (d : Disclosure) : Bool := d.requested && d.plausible && d.proportionate

/-- Art. 10(2)(a): the defendant failed to disclose evidence pursuant to Art. 9(1). -/
def Disclosure.failed (d : Disclosure) : Bool := d.ordered && !d.disclosed

/-- Art. 10: the facts on proof of defect, damage and causation. -/
structure ProofFacts where
  /-- Art. 10(1): the claimant proved the damage. -/
  damageProven : Bool := false
  /-- Art. 10(1): the claimant proved the defectiveness. -/
  defectProven : Bool := false
  /-- Art. 10(1): the claimant proved the causal link. -/
  causationProven : Bool := false
  /-- Art. 10(2)(a) with Art. 9(1). -/
  disclosure : Disclosure := {}
  /-- Art. 10(2)(b): non-compliance with mandatory product safety requirements intended to
      protect against the risk of the damage suffered. -/
  nonCompliantMandatory : Bool := false
  /-- Art. 10(2)(c): damage caused by an obvious malfunction during reasonably foreseeable use
      or under ordinary circumstances. -/
  obviousMalfunction : Bool := false
  /-- Art. 10(3): the damage is of a kind typically consistent with the defect. -/
  typicallyConsistent : Bool := false
  /-- Art. 10(4)(a): excessive difficulty in proving the defect. -/
  excessiveDifficultyDefect : Bool := false
  /-- Art. 10(4)(b): the claimant showed the defect is likely. -/
  defectLikely : Bool := false
  /-- Art. 10(4)(a): excessive difficulty in proving causation. -/
  excessiveDifficultyCausation : Bool := false
  /-- Art. 10(4)(b): the claimant showed the causal link is likely. -/
  causationLikely : Bool := false
  /-- Art. 10(5): the defendant rebutted the presumption of defectiveness. -/
  defectRebutted : Bool := false
  /-- Art. 10(5): the defendant rebutted the presumption of causation. -/
  causationRebutted : Bool := false
  deriving Repr

/-- Art. 10(2) and (4): defectiveness is presumed. -/
def ProofFacts.defectPresumed (f : ProofFacts) : Bool :=
  f.disclosure.failed || f.nonCompliantMandatory || f.obviousMalfunction ||
    (f.excessiveDifficultyDefect && f.defectLikely)

/-- Arts. 10(1), (2), (4) and (5): defectiveness is established by proof or by an unrebutted
    presumption. -/
def ProofFacts.defectEstablished (f : ProofFacts) : Bool :=
  f.defectProven || (f.defectPresumed && !f.defectRebutted)

/-- Art. 10(3) and (4): causation is presumed. -/
def ProofFacts.causationPresumed (f : ProofFacts) : Bool :=
  (f.defectEstablished && f.typicallyConsistent) ||
    (f.excessiveDifficultyCausation && f.causationLikely)

/-- Arts. 10(1), (3), (4) and (5): causation is established. -/
def ProofFacts.causationEstablished (f : ProofFacts) : Bool :=
  f.causationProven || (f.causationPresumed && !f.causationRebutted)

/-- Art. 10: the claimant has made out the claim (damage, defect, causal link). -/
def ProofFacts.claimMadeOut (f : ProofFacts) : Bool :=
  f.damageProven && f.defectEstablished && f.causationEstablished

/-- Art. 10(2)(a): failure to disclose ordered evidence makes the defect presumed. -/
theorem nondisclosure_presumes (f : ProofFacts) (h : f.disclosure.failed = true)
    (hr : f.defectRebutted = false) : f.defectEstablished = true := by
  simp [ProofFacts.defectEstablished, ProofFacts.defectPresumed, h, hr]

/-- Art. 10(2)(c): an obvious malfunction makes the defect presumed. -/
theorem malfunction_presumes (f : ProofFacts) (h : f.obviousMalfunction = true)
    (hr : f.defectRebutted = false) : f.defectEstablished = true := by
  simp [ProofFacts.defectEstablished, ProofFacts.defectPresumed, h, hr]

/-- Art. 10(2)(b): non-compliance with mandatory safety requirements makes the defect presumed. -/
theorem noncompliance_presumes (f : ProofFacts) (h : f.nonCompliantMandatory = true)
    (hr : f.defectRebutted = false) : f.defectEstablished = true := by
  simp [ProofFacts.defectEstablished, ProofFacts.defectPresumed, h, hr]

/-- Art. 10(5): a rebutted presumption, without proof, leaves the defect unestablished. -/
theorem rebuttal_defeats (f : ProofFacts) (hp : f.defectProven = false)
    (hr : f.defectRebutted = true) : f.defectEstablished = false := by
  simp [ProofFacts.defectEstablished, hp, hr]

/-- Art. 10(1): without proof and without any presumption, the claim fails on defectiveness. -/
theorem burden_on_claimant (f : ProofFacts) (hp : f.defectProven = false)
    (hn : f.defectPresumed = false) : f.claimMadeOut = false := by
  simp [ProofFacts.claimMadeOut, ProofFacts.defectEstablished, hp, hn]

/-- Art. 10(3): an established defect and damage typically consistent with it give causation,
    unless rebutted. -/
theorem typical_damage_causation (f : ProofFacts) (hd : f.defectEstablished = true)
    (ht : f.typicallyConsistent = true) (hr : f.causationRebutted = false) :
    f.causationEstablished = true := by
  simp [ProofFacts.causationEstablished, ProofFacts.causationPresumed, hd, ht, hr]

/-- Art. 10(2)(a) and Art. 9(1): no presumption arises from non-disclosure without a plausible
    claim. -/
theorem no_presumption_without_plausibility (d : Disclosure) (h : d.plausible = false) :
    d.failed = false := by
  simp [Disclosure.failed, Disclosure.ordered, h]

/-! ## Liable economic operators (Arts. 8, 12 and 14) -/

/-- Arts. 4 and 8: roles in the supply chain. -/
inductive Role where
  /-- Art. 8(1)(a): manufacturer of the defective product. -/
  | manufacturer
  /-- Art. 8(1)(b): manufacturer of a defective component. -/
  | componentManufacturer
  /-- Art. 8(2): person substantially modifying the product outside the manufacturer's control. -/
  | modifier
  /-- Art. 8(1)(c)(i): importer. -/
  | importer
  /-- Art. 8(1)(c)(ii): authorised representative. -/
  | authorisedRepresentative
  /-- Art. 8(1)(c)(iii): fulfilment service provider. -/
  | fulfilmentServiceProvider
  /-- Art. 8(3): distributor. -/
  | distributor
  /-- Art. 8(4): provider of an online platform. -/
  | onlinePlatform
  deriving Repr, DecidableEq

/-- Art. 8: all roles. -/
def roles : List Role :=
  [.manufacturer, .componentManufacturer, .modifier, .importer, .authorisedRepresentative,
   .fulfilmentServiceProvider, .distributor, .onlinePlatform]

/-- Art. 8(3)(a) and (b): a request by the injured person to identify a Union operator or the
    supplier, and the answer. -/
structure Request where
  /-- Day of receipt of the request. -/
  receivedOn : Date
  /-- Day on which a Union operator or the supplier was identified, if ever. -/
  identifiedOn : Option Date := none
  deriving Repr

/-- Art. 8(3)(b): the addressee identified an operator within one month of receiving the
    request. -/
def Request.identifiedInTime (r : Request) : Bool :=
  match r.identifiedOn with
  | some d => decide (d ≤ r.receivedOn.addMonths 1)
  | none => false

/-- Art. 8(3)(b): on `asOf`, the month has run out without identification. -/
def Request.failed (r : Request) (asOf : Date) : Bool :=
  decide (r.receivedOn.addMonths 1 < asOf) && !r.identifiedInTime

/-- Art. 8: facts on the supply chain. -/
structure Chain where
  /-- Art. 8(1)(b): a defective component integrated within the manufacturer's control caused
      the defect. -/
  defectiveComponent : Bool := false
  /-- Art. 8(2): substantial modification outside the manufacturer's control, followed by making
      available or putting into service. -/
  substantialModification : Bool := false
  /-- Art. 8(1)(c): the manufacturer of the product or component is established outside the
      Union. -/
  manufacturerOutsideUnion : Bool := false
  /-- Art. 8(1)(c)(i): there is an importer. -/
  importer : Bool := false
  /-- Art. 8(1)(c)(ii): there is an authorised representative. -/
  authorisedRepresentative : Bool := false
  /-- Art. 8(1)(c)(iii): there is a fulfilment service provider. -/
  fulfilmentServiceProvider : Bool := false
  /-- Art. 8(3): an operator of Art. 8(1) established in the Union can be identified. -/
  unionOperatorIdentified : Bool := true
  /-- Art. 8(3): the injured person's request to the distributor. -/
  distributorRequest : Option Request := none
  /-- Art. 8(4): the platform allows consumers to conclude distance contracts with traders and
      is not an economic operator. -/
  platformInScope : Bool := false
  /-- Art. 8(4): the conditions of Art. 6(3) of Regulation (EU) 2022/2065 are fulfilled. -/
  platformDsaCondition : Bool := false
  /-- Art. 8(4): the injured person's request to the platform. -/
  platformRequest : Option Request := none
  deriving Repr

/-- Art. 8(3): the fallback liability of a distributor (or, by Art. 8(4), a platform) to which a
    request was addressed. -/
def fallback (c : Chain) (r : Option Request) (asOf : Date) : Bool :=
  !c.unionOperatorIdentified &&
    match r with
    | some q => q.failed asOf
    | none => false

/-- Art. 8: the role is liable for damage caused by the defective product, as assessed on
    `asOf`. -/
def liable (c : Chain) (asOf : Date) : Role → Bool
  | .manufacturer => true
  | .componentManufacturer => c.defectiveComponent
  | .modifier => c.substantialModification
  | .importer => c.manufacturerOutsideUnion && c.importer
  | .authorisedRepresentative => c.manufacturerOutsideUnion && c.authorisedRepresentative
  | .fulfilmentServiceProvider =>
      c.manufacturerOutsideUnion && !c.importer && !c.authorisedRepresentative &&
        c.fulfilmentServiceProvider
  | .distributor => fallback c c.distributorRequest asOf
  | .onlinePlatform =>
      c.platformInScope && c.platformDsaCondition && fallback c c.platformRequest asOf

/-- Art. 12(1): the liable operators, held jointly and severally liable. -/
def liableRoles (c : Chain) (asOf : Date) : List Role := roles.filter (liable c asOf)

/-- Art. 12(1): joint and several liability arises where two or more operators are liable. -/
def jointAndSeveral (c : Chain) (asOf : Date) : Bool := 2 ≤ (liableRoles c asOf).length

/-- Art. 8(1)(a): the manufacturer is always liable. -/
theorem manufacturer_liable (c : Chain) (asOf : Date) : liable c asOf .manufacturer = true := rfl

/-- Art. 8(1): someone is always liable, so the injured person always has a defendant. -/
theorem liableRoles_nonempty (c : Chain) (asOf : Date) : Role.manufacturer ∈ liableRoles c asOf := by
  simp [liableRoles, roles, liable]

/-- Art. 8(1)(c)(iii): the fulfilment service provider is liable only where there is neither an
    importer nor an authorised representative. -/
theorem fulfilment_subsidiary (c : Chain) (asOf : Date)
    (h : liable c asOf .fulfilmentServiceProvider = true) :
    c.importer = false ∧ c.authorisedRepresentative = false := by
  simp only [liable, Bool.and_eq_true, Bool.not_eq_true'] at h
  exact ⟨h.1.1.2, h.1.2⟩

/-- Art. 8(1)(c): an importer is not liable under point (c) for a Union manufacturer. -/
theorem union_manufacturer_no_importer (c : Chain) (asOf : Date)
    (h : c.manufacturerOutsideUnion = false) : liable c asOf .importer = false := by
  simp [liable, h]

/-- Art. 8(3): a distributor is not liable where a Union operator can be identified. -/
theorem distributor_not_liable_if_identified (c : Chain) (asOf : Date)
    (h : c.unionOperatorIdentified = true) : liable c asOf .distributor = false := by
  simp [liable, fallback, h]

/-- Art. 8(3)(b): a distributor that identifies an operator within one month is not liable. -/
theorem distributor_answer_in_time (c : Chain) (asOf : Date) (q : Request)
    (hq : c.distributorRequest = some q) (h : q.identifiedInTime = true) :
    liable c asOf .distributor = false := by
  simp [liable, fallback, hq, Request.failed, h]

/-- Art. 8(3)(b): before the month has run out, the distributor is not yet liable. -/
theorem distributor_not_before_month (c : Chain) (asOf : Date) (q : Request)
    (hq : c.distributorRequest = some q) (h : asOf ≤ q.receivedOn.addMonths 1) :
    liable c asOf .distributor = false := by
  have h1 : ¬ q.receivedOn.addMonths 1 < asOf := by
    intro h2
    have a : (q.receivedOn.addMonths 1).toDays < asOf.toDays := h2
    have b : asOf.toDays ≤ (q.receivedOn.addMonths 1).toDays := h
    omega
  simp [liable, fallback, hq, Request.failed, h1]

/-- Art. 8(3): without a request, the distributor is not liable. -/
theorem distributor_needs_request (c : Chain) (asOf : Date) (h : c.distributorRequest = none) :
    liable c asOf .distributor = false := by
  simp [liable, fallback, h]

/-- Art. 8(4): a platform outside Art. 8(4) is never liable under the Directive. -/
theorem platform_needs_dsa_condition (c : Chain) (asOf : Date)
    (h : c.platformDsaCondition = false) : liable c asOf .onlinePlatform = false := by
  simp [liable, h]

/-- Art. 12(2): facts on recourse against the manufacturer of a defective software component. -/
structure SoftwareRecourse where
  /-- Art. 12(2)(a): micro or small enterprise when the component was placed on the market,
      assessed with partner and linked enterprises (Recommendation 2003/361/EC). -/
  microOrSmall : Bool
  /-- Art. 12(2)(b): the integrating manufacturer contractually waived recourse. -/
  waiverAgreed : Bool
  deriving Repr

/-- Arts. 12(2) and 14: the integrating manufacturer keeps a right of recourse against the
    software component manufacturer. -/
def SoftwareRecourse.recourse (r : SoftwareRecourse) : Bool := !(r.microOrSmall && r.waiverAgreed)

/-- Art. 12(2): a waiver agreed with a larger enterprise does not remove recourse. -/
theorem waiver_needs_small (r : SoftwareRecourse) (h : r.microOrSmall = false) :
    r.recourse = true := by
  simp [SoftwareRecourse.recourse, h]

/-- Art. 14: an operator that has compensated the injured person may pursue the others liable. -/
def mayPursue (c : Chain) (asOf : Date) (payer other : Role) : Bool :=
  payer != other && liable c asOf payer && liable c asOf other

/-! ## Exemptions (Arts. 11 and 18) -/

/-- Art. 11(2): the cause of the defect. -/
inductive DefectCause where
  /-- Art. 11(2)(a): a related service. -/
  | relatedService
  /-- Art. 11(2)(b): software, including updates or upgrades. -/
  | software
  /-- Art. 11(2)(c): lack of updates or upgrades necessary to maintain safety. -/
  | missingSafetyUpdate
  /-- Art. 11(2)(d): a substantial modification. -/
  | substantialModification
  /-- Any other cause. -/
  | other
  deriving Repr, DecidableEq

/-- Art. 11(2)(a) to (d): causes that block the later-defect defence when within the
    manufacturer's control. -/
def DefectCause.blocksLaterDefect : DefectCause → Bool
  | .other => false
  | _ => true

/-- Art. 11: facts proved by the operator. -/
structure ExemptionFacts where
  /-- The operator's role. -/
  role : Role
  /-- Art. 11(1)(a): it did not place the product on the market or put it into service. -/
  notPlaced : Bool := false
  /-- Art. 11(1)(b): it did not make the product available on the market. -/
  notMadeAvailable : Bool := false
  /-- Art. 11(1)(c): the defect probably did not exist at the relevant time or came later. -/
  defectLater : Bool := false
  /-- Art. 11(1)(d): the defect is due to compliance with legal requirements. -/
  legalCompliance : Bool := false
  /-- Art. 11(1)(e): the state of scientific and technical knowledge did not allow discovery. -/
  developmentRisk : Bool := false
  /-- Art. 11(1)(f): the defect is attributable to the design of the product or to the
      instructions of its manufacturer. -/
  componentDesign : Bool := false
  /-- Art. 11(1)(g): the defect relates to a part not affected by the modification. -/
  unaffectedPart : Bool := false
  /-- Art. 11(2): the cause of the defect. -/
  cause : DefectCause := .other
  /-- Art. 11(2): the cause is within the manufacturer's control (Art. 4(5)). -/
  withinControl : Bool := false
  deriving Repr

/-- Art. 11(1)(a): the role is a manufacturer (Arts. 4(10) and 8(2)) or an importer. -/
def Role.manufacturerOrImporter : Role → Bool
  | .manufacturer | .componentManufacturer | .modifier | .importer => true
  | _ => false

/-- Art. 11(1)(c) and (2): the later-defect defence is available. -/
def ExemptionFacts.laterDefectDefence (f : ExemptionFacts) : Bool :=
  f.defectLater && !(f.cause.blocksLaterDefect && f.withinControl)

/-- Arts. 11 and 18: the operator is exempt; `devRiskDerogation` is a national measure under
    Art. 18 covering the product. -/
def ExemptionFacts.exempt (f : ExemptionFacts) (devRiskDerogation : Bool) : Bool :=
  (f.role.manufacturerOrImporter && f.notPlaced) ||
  (f.role == .distributor && f.notMadeAvailable) ||
  f.laterDefectDefence ||
  f.legalCompliance ||
  (f.developmentRisk && !devRiskDerogation) ||
  (f.role == .componentManufacturer && f.componentDesign) ||
  (f.role == .modifier && f.unaffectedPart)

/-- Art. 11(2)(b): software within the manufacturer's control defeats the later-defect defence. -/
theorem software_no_later_defence (f : ExemptionFacts) (hc : f.cause = .software)
    (hw : f.withinControl = true) : f.laterDefectDefence = false := by
  simp [ExemptionFacts.laterDefectDefence, hc, hw, DefectCause.blocksLaterDefect]

/-- Art. 11(2)(c): a missing safety update within control defeats the later-defect defence. -/
theorem missing_update_no_later_defence (f : ExemptionFacts) (hc : f.cause = .missingSafetyUpdate)
    (hw : f.withinControl = true) : f.laterDefectDefence = false := by
  simp [ExemptionFacts.laterDefectDefence, hc, hw, DefectCause.blocksLaterDefect]

/-- Art. 11(1)(c): outside the manufacturer's control, the later-defect defence stays open. -/
theorem later_defence_outside_control (f : ExemptionFacts) (hd : f.defectLater = true)
    (hw : f.withinControl = false) : f.exempt false = true := by
  simp [ExemptionFacts.exempt, ExemptionFacts.laterDefectDefence, hd, hw]

/-- Art. 11(1)(e): the development risk defence exempts where no Art. 18 measure applies. -/
theorem development_risk_exempts (f : ExemptionFacts) (h : f.developmentRisk = true) :
    f.exempt false = true := by
  simp [ExemptionFacts.exempt, h]

/-- Art. 18: a national derogation removes the development risk defence and nothing else. -/
theorem derogation_removes_only_dev_risk (f : ExemptionFacts) (h : f.developmentRisk = false) :
    f.exempt true = f.exempt false := by
  simp [ExemptionFacts.exempt, h]

/-- Art. 11(1)(b): a distributor cannot rely on point (a). -/
theorem distributor_not_point_a (f : ExemptionFacts) (hr : f.role = .distributor)
    (h1 : f.notMadeAvailable = false) (h2 : f.defectLater = false)
    (h3 : f.legalCompliance = false) (h4 : f.developmentRisk = false) :
    f.exempt false = false := by
  simp [ExemptionFacts.exempt, ExemptionFacts.laterDefectDefence, hr, h1, h2, h3, h4,
    Role.manufacturerOrImporter]

/-- Art. 18(3): a new or amended national development risk measure is admissible. -/
def devRiskMeasureAdmissible (specificCategories justified proportionate : Bool) : Bool :=
  specificCategories && justified && proportionate

/-- Art. 18(5): end of the standstill for a measure notified on `notifiedOn`: six months, or the
    earlier Commission opinion. -/
def standstillEnd (notifiedOn : Date) (opinionOn : Option Date) : Date :=
  match opinionOn with
  | some o => if o ≤ notifiedOn.addMonths 6 then o else notifiedOn.addMonths 6
  | none => notifiedOn.addMonths 6

/-- Art. 18(5): the standstill never exceeds six months. -/
theorem standstillEnd_le (n : Date) (o : Option Date) : standstillEnd n o ≤ n.addMonths 6 := by
  unfold standstillEnd
  cases o with
  | none => exact Nat.le_refl _
  | some x =>
    show (if x ≤ n.addMonths 6 then x else n.addMonths 6) ≤ n.addMonths 6
    by_cases h : x ≤ n.addMonths 6
    · simp only [h, ↓reduceIte] <;> first | exact h | exact Nat.le_refl _
    · simp only [h, ↓reduceIte] <;> first | exact h | exact Nat.le_refl _

/-- Art. 3: national measures departing from the Directive. -/
inductive NationalMeasure where
  /-- A lower threshold for property damage. -/
  | threshold
  /-- A ceiling on total liability. -/
  | ceiling
  /-- A different limitation or expiry period. -/
  | otherPeriods
  /-- Art. 18: liability despite the development risk. -/
  | devRiskLiability
  /-- Art. 8(5): a national compensation scheme. -/
  | compensationScheme
  /-- Art. 13(2): reduction for the injured person's fault. -/
  | contributoryFault
  /-- Art. 16(2): suspension or interruption of the limitation period. -/
  | suspension
  deriving Repr, DecidableEq

/-- Art. 3: a national measure is allowed only where the Directive provides for it. -/
def NationalMeasure.allowed : NationalMeasure → Bool
  | .threshold | .ceiling | .otherPeriods => false
  | .devRiskLiability | .compensationScheme | .contributoryFault | .suspension => true

/-! ## Limitation and expiry (Arts. 16 and 17) -/

/-- Helper for Art. 16(1): the later of two dates. -/
def later (a b : Date) : Date := if a ≤ b then b else a

/-- Helper for Art. 16(1): the later date is not before the first. -/
theorem le_later_left (a b : Date) : a ≤ later a b := by
  unfold later
  by_cases h : a ≤ b
  · simp only [h, ↓reduceIte] <;> first | exact h | exact Nat.le_refl _
  · simp only [h, ↓reduceIte] <;> first | exact h | exact Nat.le_refl _

/-- Helper for Art. 16(1): the later date is not before the second. -/
theorem le_later_right (a b : Date) : b ≤ later a b := by
  unfold later
  by_cases h : a ≤ b
  · simp only [h, ↓reduceIte] <;> first | exact h | exact Nat.le_refl _
  · simp only [h, ↓reduceIte]
    have h1 : ¬ a.toDays ≤ b.toDays := h
    show b.toDays ≤ a.toDays
    omega

/-- Art. 16(1)(a) to (c): when the injured person became aware, or should reasonably have
    become aware, of each element. -/
structure Awareness where
  /-- Art. 16(1)(a): the damage. -/
  damage : Date
  /-- Art. 16(1)(b): the defectiveness. -/
  defect : Date
  /-- Art. 16(1)(c): the identity of the liable operator. -/
  identity : Date
  deriving Repr

/-- Art. 16(1): the limitation period starts once all three elements are known. -/
def Awareness.start (a : Awareness) : Date := later (later a.damage a.defect) a.identity

/-- Art. 16(1): last day of the three-year limitation period. -/
def limitationEnd (a : Awareness) : Date := a.start.addMonths 36

/-- Art. 17(1) and (2): facts for the expiry period. -/
structure ExpiryFacts where
  /-- Art. 17(1)(a): placing on the market or putting into service. -/
  placedOn : Date
  /-- Art. 17(1)(b): making available or putting into service after a substantial
      modification. -/
  modifiedOn : Option Date := none
  /-- Art. 17(2): latency of a personal injury prevented proceedings within ten years. -/
  latentPersonalInjury : Bool := false
  deriving Repr

/-- Art. 17(1)(a) and (b): the day from which expiry runs. -/
def ExpiryFacts.start (e : ExpiryFacts) : Date := e.modifiedOn.getD e.placedOn

/-- Art. 17(1) and (2): the expiry period in years. -/
def ExpiryFacts.years (e : ExpiryFacts) : Nat := if e.latentPersonalInjury then 25 else 10

/-- Art. 17: last day of the expiry period. -/
def ExpiryFacts.endDate (e : ExpiryFacts) : Date := e.start.addMonths (12 * e.years)

/-- Arts. 16 and 17: proceedings started on `filedOn` are in time; `suspendedDays` are the days
    added by national rules on suspension or interruption (Art. 16(2)), which do not affect the
    expiry period. -/
def timely (a : Awareness) (e : ExpiryFacts) (filedOn : Date) (suspendedDays : Nat := 0) :
    Bool :=
  decide (filedOn ≤ (limitationEnd a).addDays suspendedDays) && decide (filedOn ≤ e.endDate)

/-- Art. 17: the expiry period is at least ten and at most 25 years. -/
theorem years_bounds (e : ExpiryFacts) : 10 ≤ e.years ∧ e.years ≤ 25 := by
  unfold ExpiryFacts.years
  split <;> omega

/-- Art. 17(2): the 25-year period applies only to latent personal injury. -/
theorem years_25_iff (e : ExpiryFacts) : e.years = 25 ↔ e.latentPersonalInjury = true := by
  unfold ExpiryFacts.years
  cases e.latentPersonalInjury <;> simp

/-- Helper for Art. 17: `addMonths` is monotone in the number of months. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    d.addMonths n ≤ d.addMonths m := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  have l1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1)
  have l2 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  simp only [Date.addMonths, Date.key]
  have m1 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
    ((d.year * 12 + (d.month - 1) + n) % 12 + 1))
  have m2 : d.day = min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1)) ∨
      min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1)) =
      daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
      ((d.year * 12 + (d.month - 1) + m) % 12 + 1) := by omega
  rcases Nat.lt_or_ge n m with hlt | hge
  · omega
  · have : n = m := by omega
    subst this
    omega

/-- Art. 17: the expiry period ends at least ten years after its start. -/
theorem endDate_ge_ten (e : ExpiryFacts) (hv : e.start.Valid) :
    e.start.addMonths 120 ≤ e.endDate := by
  unfold ExpiryFacts.endDate
  apply addMonths_le_addMonths hv
  have := (years_bounds e).1
  omega

/-- Art. 17: the expiry period ends at most 25 years after its start. -/
theorem endDate_le_25 (e : ExpiryFacts) (hv : e.start.Valid) :
    e.endDate ≤ e.start.addMonths 300 := by
  unfold ExpiryFacts.endDate
  apply addMonths_le_addMonths hv
  have := (years_bounds e).2
  omega

/-- Art. 17(1): proceedings started within ten years never fall foul of the expiry period. -/
theorem within_ten_years_not_expired (a : Awareness) (e : ExpiryFacts) (hv : e.start.Valid)
    (filedOn : Date) (s : Nat) (h1 : filedOn ≤ e.start.addMonths 120)
    (h2 : filedOn ≤ (limitationEnd a).addDays s) : timely a e filedOn s = true := by
  have h3 := endDate_ge_ten e hv
  have h4 : filedOn ≤ e.endDate := by
    have x : filedOn.toDays ≤ (e.start.addMonths 120).toDays := h1
    have y : (e.start.addMonths 120).toDays ≤ e.endDate.toDays := h3
    show filedOn.toDays ≤ e.endDate.toDays
    omega
  simp [timely, h2, h4]

/-- Art. 17(2): proceedings started more than 25 years after the start are always too late,
    whatever the awareness dates and national suspension. -/
theorem after_25_years_barred (a : Awareness) (e : ExpiryFacts) (hv : e.start.Valid)
    (filedOn : Date) (s : Nat) (h : e.start.addMonths 300 < filedOn) :
    timely a e filedOn s = false := by
  have h3 := endDate_le_25 e hv
  have h4 : ¬ filedOn ≤ e.endDate := by
    intro h5
    have x : (e.start.addMonths 300).toDays < filedOn.toDays := h
    have y : e.endDate.toDays ≤ (e.start.addMonths 300).toDays := h3
    have z : filedOn.toDays ≤ e.endDate.toDays := h5
    omega
  simp [timely, h4]

/-- Art. 16(1): the limitation period never starts before the person knew of the damage. -/
theorem limitation_after_damage (a : Awareness) : a.damage ≤ a.start := by
  have h1 := le_later_left a.damage a.defect
  have h2 := le_later_left (later a.damage a.defect) a.identity
  have x : a.damage.toDays ≤ (later a.damage a.defect).toDays := h1
  have y : (later a.damage a.defect).toDays ≤ a.start.toDays := h2
  show a.damage.toDays ≤ a.start.toDays
  omega

/-- Art. 16(1)(c): the limitation period never starts before the liable operator is known. -/
theorem limitation_after_identity (a : Awareness) : a.identity ≤ a.start :=
  le_later_right _ _

/-- Art. 16(2): national suspension only lengthens the limitation period. -/
theorem suspension_helps (a : Awareness) (e : ExpiryFacts) (filedOn : Date) {s t : Nat}
    (hst : s ≤ t) (h : timely a e filedOn s = true) : timely a e filedOn t = true := by
  simp only [timely, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  have x : filedOn.toDays ≤ ((limitationEnd a).addDays s).toDays := h.1
  have y := Date.addDays_mono (limitationEnd a) hst
  have y' : ((limitationEnd a).addDays s).toDays ≤ ((limitationEnd a).addDays t).toDays := y
  show filedOn.toDays ≤ ((limitationEnd a).addDays t).toDays
  omega

/-- Art. 17(1)(b): a substantial modification restarts the expiry period. -/
theorem modification_restarts (e : ExpiryFacts) (m : Date) (h : e.modifiedOn = some m) :
    e.start = m := by
  simp [ExpiryFacts.start, h]

/-- Arts. 16 and 17: a claim brought within three years of awareness can still be extinguished
    by expiry (product placed on 15 January 2027, damage known on 1 June 2036, proceedings on
    1 March 2037). -/
theorem limitation_not_enough :
    decide ((⟨2037, 3, 1⟩ : Date) ≤
        limitationEnd ⟨⟨2036, 6, 1⟩, ⟨2036, 6, 1⟩, ⟨2036, 6, 1⟩⟩) = true ∧
      timely ⟨⟨2036, 6, 1⟩, ⟨2036, 6, 1⟩, ⟨2036, 6, 1⟩⟩ { placedOn := ⟨2027, 1, 15⟩ }
        ⟨2037, 3, 1⟩ = false := by
  decide

/-! ## Goods with digital elements (reuse of Directive 2019/771) -/

/-- Art. 4(1), (3) and (4): the digital elements of goods under Art. 2(5)(b) of Directive
    2019/771 are software or related services, hence components of the product. -/
def digitalComponent : Dir2019_771.DigitalElements → Bool
  | .none => false
  | _ => true

/-- Arts. 4(5)(b) and 11(2)(b) and (c): where the digital elements are supplied continuously by or
    for the manufacturer, a software defect or a missing safety update is within the
    manufacturer's control and the later-defect defence fails. -/
theorem continuous_supply_no_later_defence (months : Nat) (f : ExemptionFacts)
    (hc : f.cause = .software ∨ f.cause = .missingSafetyUpdate)
    (hw : f.withinControl = digitalComponent (.continuous months)) :
    f.laterDefectDefence = false := by
  have hw' : f.withinControl = true := by simpa [digitalComponent] using hw
  rcases hc with h | h
  · exact software_no_later_defence f h hw'
  · exact missing_update_no_later_defence f h hw'

/-- Art. 2(4)(b): the claims available to a consumer: product liability and the seller's legal
    guarantee for lack of conformity are cumulative. -/
inductive ClaimType where
  /-- This Directive, against the economic operators of Art. 8. -/
  | productLiability
  /-- Directive 2019/771, against the seller. -/
  | legalGuarantee
  deriving Repr, DecidableEq

/-- Art. 2(4)(b): the claims open to a consumer whose goods caused damage. -/
def availableClaims (productLiabilityMadeOut : Bool) (f : Dir2019_771.ConformityFacts) :
    List ClaimType :=
  (if productLiabilityMadeOut then [.productLiability] else []) ++
    (if f.conforms then [] else [.legalGuarantee])

/-- Art. 2(4)(b): product liability does not displace the legal guarantee. -/
theorem guarantee_unaffected (b : Bool) (f : Dir2019_771.ConformityFacts)
    (h : f.conforms = false) : ClaimType.legalGuarantee ∈ availableClaims b f := by
  cases b <;> simp [availableClaims, h]

/-! ## Wave completion: Arts. 1, 3, 4, 7, 9, 19 and 24 -/

/-- Art. 1: the twin objectives. -/
inductive Objective where
  | internalMarket | highProtection
  deriving DecidableEq, Repr

def objectives : List Objective := [.internalMarket, .highProtection]

/-- Art. 1: only natural persons are compensated under the Directive. -/
def compensatedPerson (naturalPerson : Bool) : Bool := naturalPerson

/-- Art. 3: maximum harmonisation, a diverging national rule (stricter or laxer) is allowed only
    where the Directive provides otherwise. -/
def art3NationalRuleAllowed (diverges providedForInDirective : Bool) : Bool :=
  !diverges || providedForInDirective

theorem stricter_rule_barred : art3NationalRuleAllowed true false = false := rfl

/-- Art. 4(5): manufacturer's control. -/
def manufacturersControl (performsOrAuthorisesIntegration performsOrAuthorisesModification
    canSupplyUpdates : Bool) : Bool :=
  performsOrAuthorisesIntegration || performsOrAuthorisesModification || canSupplyUpdates

/-- Art. 4(8)-(9): putting into service only counts where the product was not placed on the
    market before its first use. -/
def isPuttingIntoService (firstUseInUnion commercial previouslyPlaced : Bool) : Bool :=
  firstUseInUnion && commercial && !previouslyPlaced

/-- Art. 4(10): the three manufacturer limbs. -/
def isManufacturer (developsOrProduces hasDesignedOrBrands ownUse : Bool) : Bool :=
  developsOrProduces || hasDesignedOrBrands || ownUse

/-- Art. 4(13): fulfilment services. -/
inductive FulfilmentService where
  | warehousing | packaging | addressing | dispatching
  deriving DecidableEq, Repr

/-- Art. 4(13): at least two services, without ownership, and not a postal, parcel or freight
    service. -/
def isFulfilmentProvider (services : List FulfilmentService) (owner postalOrFreight : Bool) : Bool :=
  decide (2 ≤ services.eraseDups.length) && !owner && !postalOrFreight

theorem warehousing_alone_not_fsp : isFulfilmentProvider [.warehousing] false false = false := by decide

theorem fsp_two_services : isFulfilmentProvider [.warehousing, .dispatching] false false = true := by decide

/-- Art. 4(18)(b): absent a threshold in safety rules, a modification is substantial when it
    changes performance, purpose or type unforeseen in the initial risk assessment and changes or
    increases the hazard. -/
def substantialModification (safetyRuleThreshold : Option Bool)
    (unforeseenChange hazardChanged : Bool) : Bool :=
  match safetyRuleThreshold with
  | some verdict => verdict
  | none => unforeseenChange && hazardChanged

theorem foreseen_change_not_substantial : substantialModification none false true = false := rfl

/-- Art. 7(1): the expected safety, or the safety required by Union or national law. -/
def art7Defective (meetsExpectedSafety meetsLegalSafety : Bool) : Bool :=
  !meetsExpectedSafety || !meetsLegalSafety

/-- Art. 9(1)-(2): disclosure requests by claimant or defendant. -/
inductive DisclosureSide where
  | byClaimant | byDefendant
  deriving DecidableEq, Repr

/-- Art. 9(1)-(4): disclosure is ordered on a sufficient showing and is limited to what is
    necessary and proportionate, weighing all legitimate interests. -/
def art9DisclosureAllowed (sufficientShowing necessary proportionate : Bool) : Bool :=
  sufficientShowing && necessary && proportionate

/-- Art. 9(5): courts may protect trade secrets on request or of their own motion. -/
def tradeSecretMeasuresAvailable (reasonedRequest ownInitiative : Bool) : Bool :=
  reasonedRequest || ownInitiative

/-- Art. 9(6): accessible presentation may be required only if proportionate in cost and effort. -/
def accessiblePresentationOrdered (requestedOrAppropriate proportionate : Bool) : Bool :=
  requestedOrAppropriate && proportionate

/-- Art. 9(7): national pre-trial disclosure rules are unaffected. -/
def pretrialRulesUnaffected : Bool := true

/-- Art. 19(1): final judgments of appeal or highest courts are published electronically. -/
def art19MustPublish (finalJudgment appealOrHighest : Bool) : Bool := finalJudgment && appealOrHighest

theorem first_instance_not_required : art19MustPublish true false = false := rfl

/-- Art. 19(2): the Commission keeps a public database of those judgments. -/
def judgmentDatabaseKeeper : String := "Commission"

/-- Art. 24: addressees. -/
def directiveAddressees : String := "the Member States"

end EuLaw.Consumer.ProductLiability
