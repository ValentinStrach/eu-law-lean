import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Health.Regime
import EuLawLean.Health.VeterinaryMedicines

/-!
# Residues of pharmacologically active substances, Regulation (EC) No 470/2009

Regulation (EC) No 470/2009 of the European Parliament and of the Council of 6 May 2009 laying
down Community procedures for the establishment of residue limits of pharmacologically active
substances in foodstuffs of animal origin, repealing Council Regulation (EEC) No 2377/90 and
amending Directive 2001/82/EC and Regulation (EC) No 726/2004 (OJ L 152, 16.6.2009, p. 11),
ELI <http://data.europa.eu/eli/reg/2009/470/oj>.

Version used: the original text 32009R0470, retrieved from CELLAR. CELLAR records no amending
act and a single consolidated version, 02009R0470-20090616 (the original text), so the 32
articles modelled here are the text in force. Read in this run besides the act:
* Regulation (EU) 2019/6 (veterinary medicinal products), text 32019R0006 on CELLAR. It does not
  amend Regulation 470/2009 but relies on it: its Art. 4, point (38), defines food-producing
  animals by reference to Art. 2(b) here, and its Art. 5(5), Art. 8(3), Art. 113(4) and
  Art. 114(6) require substances "allowed in accordance with Regulation (EC) No 470/2009"
  (`maFacts` below feeds the Art. 5(5) test of `Health.VeterinaryMedicines`). Its Art. 149 repeals
  Directive 2001/82/EC and construes references to it as references to Regulation 2019/6 under
  the correlation table of Annex IV, where Art. 11 of the Directive (the cascade) corresponds to
  Arts. 113, 114 and 115. So the references in Arts. 9(1)(b), 16(1) and 23 of this Regulation now
  point to Regulation 2019/6.
* Regulation (EU) 2026/2648 (OJ L, 2026/2648, 3.12.2026), Arts. 144(1)(b), 185 and 187. Its
  Art. 185(1) repeals Regulation (EC) No 726/2004 from 24 December 2028 (Art. 187) and does not
  list Regulation 470/2009; Art. 144(1)(b) keeps the Agency's tasks "set out in ... Regulation
  (EC) No 470/2009". CELLAR nevertheless links 2026/2648 to this act as "implicitly repeals";
  read as concerning only Art. 31 (which replaced Art. 57(1)(g) of Regulation 726/2004).
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules
* Art. 1(1): maximum residue limit (MRL) and reference point for action (RPA). Art. 1(2): not
  applicable to immunological active principles or to contaminants under Regulation 315/93.
  Art. 1(3): without prejudice to the hormone and beta-agonist bans of Directive 96/22/EC.
* Art. 2(a): residues expressed in mg/kg or µg/kg on a fresh weight basis; Art. 2(b):
  food-producing animals.
* Art. 3: an opinion of the Agency (formulated by the CVMP) is needed for every substance
  intended for veterinary medicinal products for food-producing animals, except under the Codex
  route of Art. 14(3); the application is made by an applicant for, intending applicant for or
  holder of a marketing authorisation.
* Art. 5: extrapolation to another foodstuff of the same species, or to other species.
* Art. 7(c), (d): MRL or provisional MRL; no MRL where the data do not allow a safe limit or no
  final conclusion on human health can be drawn.
* Art. 8(2): opinion within 210 days of receipt of a valid application, suspended while
  supplementary information is awaited. Art. 8(3): notice of re-examination within 15 days of
  receipt of the opinion, detailed grounds within 60 days of receipt of the opinion, final
  opinion within 60 days of receipt of the grounds. Art. 8(4): forwarded within 15 days of
  adoption.
* Art. 9(1): requests by the Commission or a Member State (substance authorised in a third
  country, or used under the cascade) where no Art. 3 application was made; for the cascade and
  minor species or uses, also by an interested party or organisation. Art. 9(2): 210 days with
  the same suspension; Art. 9(3): 15 days.
* Art. 10(1): biocidal products: Art. 9 route for the 10-year programme and for dossiers accepted
  before 6 July 2009, Art. 8 route otherwise.
* Art. 11: review requested by the Commission, the Art. 3 applicant or a Member State on new
  information.
* Art. 14(2): exactly one of MRL, provisional MRL, no MRL required, prohibition. Art. 14(3):
  MRL where necessary for human health, on an Agency opinion or a Codex decision without
  objection of the Union delegation (data made available beforehand). Art. 14(4): provisional
  MRL for incomplete data and no grounds of hazard, at most five years, extendable once by at
  most two years to complete studies in progress. Art. 14(5): no MRL where not necessary.
  Art. 14(6): prohibition where any presence may be a hazard or no final conclusion is possible.
* Art. 15(1), (3): accelerated procedure on request of the Commission, an Art. 3 applicant or a
  Member State for urgent authorisations; opinion within 120 days.
* Art. 16: only substances classified under Art. 14(2)(a), (b) or (c) may be administered to
  food-producing animals, in accordance with the veterinary medicines legislation; exception for
  accepted clinical trials whose foodstuffs carry no hazardous residues.
* Art. 17(1): draft regulation within 30 days of the opinion or of the Codex decision, with
  reasons for any divergence from the opinion; Art. 17(2): adoption within 30 days of the end
  of the committee procedure; Art. 17(3): 15 days in the accelerated procedure.
* Art. 18: RPAs only for substances not classified under Art. 14(2)(a), (b) or (c). Art. 19(1):
  detectable and confirmable by official laboratories with a validated method; account taken of
  the lowest quantifiable concentration. Art. 19(2): EFSA opinion within 210 days.
* Art. 22: no national ban on food compliant with the MRL and RPA rules.
* Art. 23: non-compliance: above the MRL for a substance classified under Art. 14(2)(a), (b) or
  (c); any residue of an unclassified (or prohibited) substance, unless an RPA is set and the
  level does not equal or exceed it.
* Art. 24(1): results below the RPA trigger the investigations into illegal administration.
  Art. 24(2): a recurrent pattern is recorded and reported to the Commission and the Member
  States.
* Art. 27(1): incorporation of Annexes I to IV of Regulation 2377/90 by 4 September 2009;
  Art. 27(2): extrapolation requests for substances with an MRL under Regulation 2377/90.
* Art. 28(1): Commission report by 6 July 2014. Art. 29: Annexes I to IV of Regulation 2377/90
  continue to apply until the Art. 27(1) regulation enters into force.
* Art. 32: in force on the 20th day following publication on 16 June 2009, i.e. 6 July 2009
  (the date also written in Art. 10(1)(a)(ii)).

## Assumptions
* Units: concentrations are natural numbers of nanograms per kg (1 µg/kg = 1 000 ng/kg), so that
  RPAs below 1 µg/kg can be written. Test values are illustrative, not taken from the
  classification or RPA regulations (not read in this run).
* Time limits are calendar days counted from the day after the triggering event
  (`Date.addDays`), without moving the end to a working day; the suspension of Art. 8(2) and
  Art. 9(2) is the number of days the clock is stopped. Art. 15(3) derogates only from the
  210-day figure, so the suspension rule is read as applying to the 120 days as well.
* Art. 7(d) is read as barring a definitive MRL; a provisional MRL under Art. 14(4) stays
  possible where data are incomplete and there are no grounds of hazard at the proposed level.
  Where a final conclusion on human health cannot be drawn, Art. 14(6)(b) prohibition prevails.
  Where none of the outcomes is open (data insufficient and grounds of hazard at the proposed
  level, but no Art. 14(6) ground) no classification is recommended (`none`).
* A classification is per substance and, where appropriate, per species and foodstuff
  (Art. 14(2)); a substance classified only for other species or foodstuffs is treated as "not
  classified" for the food sampled (Art. 23(b)). A prohibited substance (Art. 14(2)(d)) is "not
  classified in accordance with Article 14(2)(a), (b) or (c)" and falls under Art. 23(b).
* A provisional MRL no longer applies after its defined period (Art. 14(4)); the substance is
  then treated as unclassified for that food.
* Food "containing residues" means a measured level above zero; a substance with no MRL
  required (Art. 14(2)(c)) has no MRL that can be exceeded under Art. 23(a).
* Art. 19(1) "take into account the lowest residue concentration which can be quantified" is
  read as: the RPA is not set below that concentration.
* Not modelled: Arts. 4, 6, 12, 13, 20, 21, 25, 26 and 30, the conditions and restrictions of
  Art. 14(7), the costs of Art. 10(3), the detailed rules of Art. 23, second paragraph, and of
  Art. 24(3), (4).
-/

namespace EuLaw.Food.VetResidues

open EuLaw.Time

/-! ## Dates (Arts. 10, 27, 28, 32) -/

/-- Art. 32: publication in the Official Journal (OJ L 152, 16.6.2009). -/
def published : Date := ⟨2009, 6, 16⟩

/-- Art. 32: entry into force on the 20th day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 32: the Regulation entered into force on 6 July 2009. -/
theorem inForce_eq : inForce = ⟨2009, 7, 6⟩ := by decide

/-- Art. 10(1)(a)(ii): cut-off date for biocide dossiers accepted under Directive 98/8/EC. -/
def biocideDossierCutoff : Date := ⟨2009, 7, 6⟩

/-- Art. 10(1)(a)(ii) and Art. 32: the biocide cut-off is the date of entry into force. -/
theorem biocideCutoff_eq_inForce : biocideDossierCutoff = inForce := by decide

/-- Art. 27(1): deadline for the regulation incorporating Annexes I to IV of Regulation
    2377/90. -/
def incorporationDeadline : Date := ⟨2009, 9, 4⟩

/-- Art. 28(1): deadline of the Commission report. -/
def reportDue : Date := ⟨2014, 7, 6⟩

/-- Art. 28(1): the report was due five years after entry into force. -/
theorem reportDue_five_years : inForce.addMonths 60 = reportDue := by
  rw [inForce_eq]; rfl

/-- Art. 29, second paragraph: Annexes I to IV of Regulation 2377/90 apply on `d` only before
    the entry into force `art27Reg` of the regulation adopted under Art. 27(1). -/
def annexes2377Apply (d art27Reg : Date) : Bool := decide (d < art27Reg)

/-- Art. 31: legal basis of the Agency's advisory task on residue limits. -/
inductive AgencyTaskBasis where
  /-- Art. 57(1)(g) of Regulation 726/2004, as replaced by Art. 31. -/
  | reg726Art57
  /-- Art. 144(1)(b) of Regulation 2026/2648, once Regulation 726/2004 is repealed. -/
  | reg2648Art144
  deriving DecidableEq, Repr

/-- Art. 31, read with Arts. 144(1)(b), 185(1) and 187 of Regulation 2026/2648: the basis of the
    Agency's task on a given date. -/
def agencyTaskBasis (d : Date) : AgencyTaskBasis :=
  if d < EuLaw.Health.packageApplies then .reg726Art57 else .reg2648Art144

/-! ## Scope and definitions (Arts. 1 and 2) -/

/-- Art. 1(2): kinds of substance for the scope test. -/
inductive SubstanceKind where
  /-- Art. 1(1): a pharmacologically active substance. -/
  | pharmacologicallyActive
  /-- Art. 1(2)(a): an active principle of biological origin producing or diagnosing immunity,
      used in immunological veterinary medicinal products. -/
  | immunologicalPrinciple
  /-- Art. 1(2)(b): a substance within Regulation (EEC) No 315/93 (contaminants). -/
  | contaminant
  deriving DecidableEq, Repr

/-- Art. 1(2): the Regulation applies only to pharmacologically active substances outside the
    two exclusions. -/
def inScope : SubstanceKind → Bool
  | .pharmacologicallyActive => true
  | .immunologicalPrinciple => false
  | .contaminant => false

/-- Art. 2(a): concentrations, in nanograms per kg of fresh weight. Fields and theorems below
    write `Nat` for it, because `omega` does not unfold the abbreviation. -/
abbrev NgPerKg := Nat

/-- Art. 2(a): a concentration given in µg/kg. -/
def ugPerKg (x : Nat) : Nat := 1000 * x

/-- Art. 2(a): a concentration given in mg/kg. -/
def mgPerKg (x : Nat) : Nat := 1000000 * x

/-- Art. 2(a): 1 mg/kg is 1 000 µg/kg. -/
theorem mg_eq_ug (x : Nat) : mgPerKg x = ugPerKg (1000 * x) := by
  unfold mgPerKg ugPerKg; rw [← Nat.mul_assoc]

/-- Art. 2(b): what is done with an animal. -/
inductive AnimalActivity where
  /-- Art. 2(b): bred. -/
  | bred
  /-- Art. 2(b): raised. -/
  | raised
  /-- Art. 2(b): kept. -/
  | kept
  /-- Art. 2(b): slaughtered. -/
  | slaughtered
  /-- Art. 2(b): harvested. -/
  | harvested
  deriving DecidableEq, Repr

/-- Art. 2(b): an animal is food-producing if one of the activities is for the purpose of
    producing food (the activity itself does not matter). -/
def foodProducing (activities : List AnimalActivity) (forFood : Bool) : Bool :=
  forFood && !activities.isEmpty

/-! ## Classification (Art. 14) -/

/-- Art. 14(2): the four classification outcomes. -/
inductive Classification where
  /-- Art. 14(2)(a): a maximum residue limit. -/
  | mrl (limit : Nat)
  /-- Art. 14(2)(b): a provisional MRL applying until the end of its defined period. -/
  | provisional (limit : Nat) (expiry : Date)
  /-- Art. 14(2)(c): no MRL needs to be established. -/
  | noMrlRequired
  /-- Art. 14(2)(d): administration is prohibited. -/
  | prohibited
  deriving DecidableEq, Repr

/-- Art. 14(2)(a) to (c), Art. 16(1): the classification allows administration. -/
def Classification.allowed : Classification → Bool
  | .prohibited => false
  | _ => true

/-- Art. 16(1), Art. 18, Art. 23: a substance (possibly unclassified) is classified under
    Art. 14(2)(a), (b) or (c). -/
def isAllowed : Option Classification → Bool
  | some c => c.allowed
  | none => false

/-- Art. 14(2)(a), (b), Art. 23(a): the limit applying, if any. -/
def Classification.limit : Classification → Option Nat
  | .mrl l => some l
  | .provisional l _ => some l
  | _ => none

/-- Art. 14(4): a provisional MRL applies only during its defined period; afterwards the
    substance is treated as unclassified for that food (Assumptions). -/
def effectiveOn (c : Option Classification) (d : Date) : Option Classification :=
  match c with
  | some (.provisional l u) => if d ≤ u then some (.provisional l u) else none
  | other => other

/-- Art. 4, Arts. 6 and 7, Art. 14(3) to (6): the findings of the Agency's opinion. -/
structure OpinionFacts where
  /-- Art. 14(6)(a): any presence of the substance or its residues may be a hazard. -/
  anyPresenceHazard : Bool
  /-- Art. 7(d), Art. 14(6)(b): a final conclusion on the effect on human health is possible. -/
  finalConclusion : Bool
  /-- Art. 14(3), (5): an MRL is necessary for the protection of human health. -/
  mrlNecessary : Bool
  /-- Art. 7(d): the data allow a safe limit to be identified. -/
  safeLimitIdentifiable : Bool
  /-- Art. 14(4): grounds for supposing that residues at the proposed level are a hazard. -/
  hazardAtProposedLevel : Bool
  /-- Art. 7(c): the level recommended. -/
  proposedLimit : Nat
  deriving DecidableEq, Repr

/-- Art. 7(c), (d) and Art. 14(3) to (6): the classification recommended on an opinion, with
    `expiry` the end of the defined period of a provisional MRL (Assumptions for the order). -/
def recommend (o : OpinionFacts) (expiry : Date) : Option Classification :=
  if o.anyPresenceHazard || !o.finalConclusion then some .prohibited
  else if !o.mrlNecessary then some .noMrlRequired
  else if o.safeLimitIdentifiable then some (.mrl o.proposedLimit)
  else if !o.hazardAtProposedLevel then some (.provisional o.proposedLimit expiry)
  else none

/-- Art. 14(6)(b): no final conclusion means a prohibition. -/
theorem recommend_no_conclusion (o : OpinionFacts) (u : Date) (h : o.finalConclusion = false) :
    recommend o u = some .prohibited := by
  simp [recommend, h]

/-- Art. 14(6)(a): a hazard from any presence means a prohibition. -/
theorem recommend_hazard (o : OpinionFacts) (u : Date) (h : o.anyPresenceHazard = true) :
    recommend o u = some .prohibited := by
  simp [recommend, h]

/-- Art. 7(d), Art. 14(3)(a): a definitive MRL needs a final conclusion, a necessary MRL and a
    safe limit identified from the data. -/
theorem recommend_mrl (o : OpinionFacts) (u : Date) (l : Nat)
    (h : recommend o u = some (.mrl l)) :
    o.finalConclusion = true ∧ o.mrlNecessary = true ∧ o.safeLimitIdentifiable = true ∧
      l = o.proposedLimit := by
  unfold recommend at h
  by_cases h1 : (o.anyPresenceHazard || !o.finalConclusion) = true
  · simp [h1] at h
  · simp only [h1] at h
    by_cases h2 : o.mrlNecessary = true
    · by_cases h3 : o.safeLimitIdentifiable = true
      · simp [h2, h3] at h
        simp only [Bool.or_eq_true, Bool.not_eq_true', not_or] at h1
        exact ⟨by simpa using h1.2, h2, h3, h.symm⟩
      · by_cases h4 : o.hazardAtProposedLevel = true <;> simp [h2, h3, h4] at h
    · simp [h2] at h

/-- Art. 14(4): a provisional MRL is recommended only for incomplete data without grounds of
    hazard at the proposed level. -/
theorem recommend_provisional (o : OpinionFacts) (u v : Date) (l : Nat)
    (h : recommend o u = some (.provisional l v)) :
    o.safeLimitIdentifiable = false ∧ o.hazardAtProposedLevel = false := by
  unfold recommend at h
  by_cases h1 : (o.anyPresenceHazard || !o.finalConclusion) = true
  · simp [h1] at h
  · simp only [h1] at h
    by_cases h2 : o.mrlNecessary = true
    · by_cases h3 : o.safeLimitIdentifiable = true
      · simp [h2, h3] at h
      · by_cases h4 : o.hazardAtProposedLevel = true
        · simp [h2, h3, h4] at h
        · exact ⟨by simpa using h3, by simpa using h4⟩
    · simp [h2] at h

/-- Art. 14(6): whatever is recommended for a substance whose any presence is a hazard, it is
    not allowed. -/
theorem recommend_allowed_no_hazard (o : OpinionFacts) (u : Date)
    (h : isAllowed (recommend o u) = true) : o.anyPresenceHazard = false := by
  cases hc : o.anyPresenceHazard
  · rfl
  · rw [recommend_hazard o u hc] at h; exact absurd h (by decide)

/-- Art. 14(3)(b): an MRL without Agency assessment after a Codex Alimentarius decision. -/
def codexMrl (cacDecision noUnionObjection dataMadeAvailable : Bool) : Bool :=
  cacDecision && noUnionObjection && dataMadeAvailable

/-- Art. 14(4): the defined period of a provisional MRL and its single extension. -/
structure ProvisionalPeriod where
  /-- Art. 14(4): start of the provisional MRL. -/
  start : Date
  /-- Art. 14(4): end of the defined period. -/
  firstEnd : Date
  /-- Art. 14(4): end of the one extension, if any. -/
  extendedEnd : Option Date
  /-- Art. 14(4): the extension would allow completion of studies in progress. -/
  studiesInProgress : Bool
  deriving DecidableEq, Repr

/-- Art. 14(4): at most five years, extended once by at most two years for studies in
    progress. -/
def ProvisionalPeriod.valid (p : ProvisionalPeriod) : Bool :=
  decide (p.firstEnd ≤ p.start.addMonths 60) &&
    match p.extendedEnd with
    | none => true
    | some e => p.studiesInProgress && decide (p.firstEnd ≤ e) && decide (e ≤ p.firstEnd.addMonths 24)

/-- Art. 14(4): the last day of the provisional MRL. -/
def ProvisionalPeriod.ends (p : ProvisionalPeriod) : Date := p.extendedEnd.getD p.firstEnd

/-- Art. 14(4): a valid provisional MRL ends at the latest five plus two years after its start. -/
theorem provisional_le_seven_years (p : ProvisionalPeriod) (hs : p.start.Valid)
    (hf : p.firstEnd.Valid) (h : p.valid = true) :
    p.ends ≤ (p.start.addMonths 60).addMonths 24 := by
  have h60 := Date.addMonths_valid hs 60
  unfold ProvisionalPeriod.valid at h
  unfold ProvisionalPeriod.ends
  cases he : p.extendedEnd with
  | none =>
    simp only [he, Bool.and_true, decide_eq_true_eq] at h
    have h2 := Date.toDays_le_addMonths h60 24
    show p.firstEnd.toDays ≤ _
    exact Nat.le_trans h h2
  | some e =>
    simp only [he, Bool.and_eq_true, decide_eq_true_eq] at h
    have h3 := Date.addMonths_mono hf h60 h.1 24
    show e.toDays ≤ _
    exact Nat.le_trans h.2.2 h3

/-! ## Procedure (Arts. 3, 8, 9, 11, 15 and 17) -/

/-- Art. 3, second paragraph: who submits the application. -/
inductive Applicant where
  /-- Art. 3: an applicant for a marketing authorisation. -/
  | maApplicant
  /-- Art. 3: a person intending to apply for a marketing authorisation. -/
  | intendingApplicant
  /-- Art. 3: where appropriate, the holder of a marketing authorisation. -/
  | maHolder
  /-- Any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3, second paragraph: the applicant may apply to the Agency. -/
def Applicant.mayApply : Applicant → Bool
  | .other => false
  | _ => true

/-- Art. 3, first paragraph: an Agency opinion is needed for a substance intended for use in
    veterinary medicinal products for food-producing animals, unless the Codex route of
    Art. 14(3)(b) applies. -/
def opinionRequired (forFoodProducing codexRoute : Bool) : Bool := forFoodProducing && !codexRoute

/-- Art. 8(2), Art. 9(2), Art. 15(3): days for the Committee's opinion. -/
def opinionDays (accelerated : Bool) : Nat := if accelerated then 120 else 210

/-- Art. 8(2), Art. 9(2), Art. 15(3): last day for the opinion, counted from receipt of the valid
    application or request, plus the days of suspension. -/
def opinionDue (received : Date) (accelerated : Bool) (suspended : Nat) : Date :=
  received.addDays (opinionDays accelerated + suspended)

/-- Art. 15(3): the accelerated opinion is due 90 days earlier. -/
theorem accelerated_earlier (r : Date) (s : Nat) :
    (opinionDue r true s).toDays + 90 = (opinionDue r false s).toDays := by
  simp [opinionDue, opinionDays]; omega

/-- Art. 8(2): the suspension only postpones the deadline. -/
theorem opinionDue_mono (r : Date) (a : Bool) {s t : Nat} (h : s ≤ t) :
    opinionDue r a s ≤ opinionDue r a t :=
  Date.addDays_mono r (by omega)

/-- Art. 8(3): last day for the notice requesting re-examination. -/
def reexamNoticeDue (opinionReceived : Date) : Date := opinionReceived.addDays 15

/-- Art. 8(3): last day for the detailed grounds. -/
def groundsDue (opinionReceived : Date) : Date := opinionReceived.addDays 60

/-- Art. 8(3), second subparagraph: last day for the final opinion. -/
def finalOpinionDue (groundsReceived : Date) : Date := groundsReceived.addDays 60

/-- Art. 8(4), Art. 9(3): last day to forward the final opinion. -/
def forwardDue (finalAdopted : Date) : Date := finalAdopted.addDays 15

/-- Art. 8(3): a request for re-examination. -/
structure Reexamination where
  /-- Art. 8(3): receipt of the opinion by the applicant. -/
  opinionReceived : Date
  /-- Art. 8(3): written notice of the wish to request re-examination. -/
  notice : Date
  /-- Art. 8(3): submission of the detailed grounds. -/
  grounds : Date
  deriving DecidableEq, Repr

/-- Art. 8(3): notice within 15 days and grounds within 60 days of receipt of the opinion. -/
def Reexamination.admissible (r : Reexamination) : Bool :=
  decide (r.notice ≤ reexamNoticeDue r.opinionReceived) &&
    decide (r.grounds ≤ groundsDue r.opinionReceived)

/-- Art. 8(3), (4): with grounds filed on the last day, the final opinion reaches the Commission
    at the latest 135 days after receipt of the first opinion. -/
theorem reexam_chain (o : Date) :
    (forwardDue (finalOpinionDue (groundsDue o))).toDays = o.toDays + 135 := by
  simp [forwardDue, finalOpinionDue, groundsDue]

/-- Art. 8(3): the notice is due before the grounds. -/
theorem notice_before_grounds (o : Date) : reexamNoticeDue o < groundsDue o := by
  show (o.addDays 15).toDays < (o.addDays 60).toDays
  simp

/-- Art. 9(1): grounds on which the Commission or a Member State may request an opinion. -/
inductive Art9Ground where
  /-- Art. 9(1)(a): authorised in a veterinary medicinal product in a third country. -/
  | thirdCountry
  /-- Art. 9(1)(b): used under Art. 11 of Directive 2001/82/EC (now Arts. 113 to 115 of
      Regulation 2019/6). -/
  | cascade
  deriving DecidableEq, Repr

/-- Art. 9(1), Art. 11, Art. 15(1): who requests. -/
inductive Requester where
  /-- The Commission. -/
  | commission
  /-- A Member State. -/
  | memberState
  /-- Art. 9(1): an interested party or organisation. -/
  | interestedParty
  /-- Art. 11, Art. 15(1): the applicant under Art. 3. -/
  | art3Applicant
  deriving DecidableEq, Repr

/-- Art. 9(1): a request for an opinion is admissible. -/
def mayRequestArt9 (r : Requester) (g : Art9Ground) (minorSpeciesOrUse art3Applied : Bool) :
    Bool :=
  !art3Applied &&
    match r with
    | .commission | .memberState => true
    | .interestedParty => (match g with | .cascade => true | .thirdCountry => false) && minorSpeciesOrUse
    | .art3Applicant => false

/-- Art. 9(1): an existing Art. 3 application closes the Art. 9 route for everyone. -/
theorem art9_closed_by_art3 (r : Requester) (g : Art9Ground) (m : Bool) :
    mayRequestArt9 r g m true = false := by
  simp [mayRequestArt9]

/-- Art. 11: a review of an opinion may be requested on new information. -/
def mayRequestReview (r : Requester) (newInformation : Bool) : Bool :=
  newInformation && match r with
    | .commission | .memberState | .art3Applicant => true
    | .interestedParty => false

/-- Art. 15(1): an accelerated procedure may be asked for an urgent authorisation. -/
def mayAskAccelerated (r : Requester) (urgentForHealthOrWelfare : Bool) : Bool :=
  urgentForHealthOrWelfare && match r with
    | .commission | .memberState | .art3Applicant => true
    | .interestedParty => false

/-- Art. 10(1): status of a biocidal active substance/product type combination. -/
inductive BiocideCase where
  /-- Art. 10(1)(a)(i): included in the 10-year programme of work. -/
  | tenYearProgramme
  /-- Art. 10(1)(a)(ii), (b): a dossier accepted by the competent authority on the date given. -/
  | dossierAccepted (on : Date)
  /-- Art. 10(1)(b): any other combination for which an MRL is deemed necessary. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 10(1): the procedure followed. -/
inductive Route where
  /-- Art. 10(1)(a): the request procedure of Art. 9. -/
  | art9
  /-- Art. 10(1)(b): an application under Art. 3 and the procedure of Art. 8. -/
  | art8
  deriving DecidableEq, Repr

/-- Art. 10(1): the procedure for an MRL of a biocidal substance used in animal husbandry. -/
def biocideRoute : BiocideCase → Route
  | .tenYearProgramme => .art9
  | .dossierAccepted on => if on < biocideDossierCutoff then .art9 else .art8
  | .other => .art8

/-- Art. 17(1): last day for the Commission's draft regulation. -/
def draftDue (opinionReceived : Date) : Date := opinionReceived.addDays 30

/-- Art. 17(2), (3): last day for adoption after the end of the committee procedure. -/
def adoptionDue (procedureEnd : Date) (accelerated : Bool) : Date :=
  procedureEnd.addDays (if accelerated then 15 else 30)

/-- Art. 17(1), second subparagraph: a draft diverging from the opinion needs a detailed
    explanation. -/
def draftCompliant (divergesFromOpinion explained : Bool) : Bool := !divergesFromOpinion || explained

/-- Art. 15(3), Art. 17(3): the accelerated adoption deadline is never later. -/
theorem adoption_accelerated_le (e : Date) : adoptionDue e true ≤ adoptionDue e false :=
  Date.addDays_mono e (by decide)

/-! ## Extrapolation (Arts. 5 and 27(2)) -/

/-- Art. 5: the kind of extrapolation. -/
inductive ExtrapolationBasis where
  /-- Art. 5: from a foodstuff to another foodstuff of the same species. -/
  | sameSpeciesOtherFoodstuff
  /-- Art. 5: from one or more species to other species. -/
  | otherSpecies
  deriving DecidableEq, Repr

/-- Art. 5, Art. 14(2): foodstuffs for which an MRL is set (illustrative list). -/
inductive Foodstuff where
  /-- Muscle. -/
  | muscle
  /-- Fat (or skin and fat). -/
  | fat
  /-- Liver. -/
  | liver
  /-- Kidney. -/
  | kidney
  /-- Milk. -/
  | milk
  /-- Eggs. -/
  | eggs
  /-- Honey (recital 3). -/
  | honey
  deriving DecidableEq, Repr

/-- Art. 5, Art. 14(2): species, taken from the Regulation 2019/6 module. -/
abbrev Species := EuLaw.Health.VeterinaryMedicines.Species

/-- Art. 5: how an MRL set for `source` could be used for `target`; `none` if they coincide. -/
def extrapolationBasis (source target : Species × Foodstuff) : Option ExtrapolationBasis :=
  if source.1 = target.1 then
    (if source.2 = target.2 then none else some .sameSpeciesOtherFoodstuff)
  else some .otherSpecies

/-- Art. 5: every existing MRL usable for the target, with the kind of extrapolation. -/
def extrapolationCandidates (existing : List (Species × Foodstuff × Nat))
    (target : Species × Foodstuff) : List (ExtrapolationBasis × Nat) :=
  existing.filterMap fun e =>
    (extrapolationBasis (e.1, e.2.1) target).map fun b => (b, e.2.2)

/-- Art. 5: an MRL for another species is always an extrapolation candidate. -/
theorem other_species_candidate (s t : Species) (f g : Foodstuff) (h : s ≠ t) :
    extrapolationBasis (s, f) (t, g) = some .otherSpecies := by
  simp [extrapolationBasis, h]

/-- Art. 27(2): an extrapolation request for a substance with an MRL under Regulation 2377/90
    is made by the Commission or a Member State. -/
def mayRequestExtrapolation (r : Requester) (mrlUnder2377 : Bool) : Bool :=
  mrlUnder2377 && match r with
    | .commission | .memberState => true
    | _ => false

/-! ## Administration to food-producing animals (Arts. 1(3) and 16) -/

/-- Art. 16 and Art. 1(3): facts on an administration to a food-producing animal. -/
structure Administration where
  /-- Art. 14(2): the classification of the substance for the species concerned. -/
  classification : Option Classification
  /-- Art. 16(1): in accordance with Directive 2001/82/EC (now Regulation 2019/6, its Art. 149). -/
  inAccordanceWithVmpLaw : Bool
  /-- Art. 16(2): a clinical trial accepted by the competent authorities. -/
  acceptedClinicalTrial : Bool
  /-- Art. 16(2): foodstuffs from the trial animals contain residues hazardous to health. -/
  trialResiduesHazard : Bool
  /-- Art. 1(3): the use is banned by Directive 96/22/EC (hormones, thyrostatics,
      beta-agonists). -/
  hormoneBan : Bool := false
  deriving DecidableEq, Repr

/-- Art. 16 and Art. 1(3): the administration is lawful under this Regulation. -/
def mayAdminister (a : Administration) : Bool :=
  !a.hormoneBan &&
    ((isAllowed a.classification && a.inAccordanceWithVmpLaw) ||
      (a.acceptedClinicalTrial && !a.trialResiduesHazard))

/-- Art. 16(1): outside an accepted trial, a prohibited or unclassified substance may not be
    administered. -/
theorem not_allowed_not_administered (a : Administration) (h : isAllowed a.classification = false)
    (ht : a.acceptedClinicalTrial = false) : mayAdminister a = false := by
  simp [mayAdminister, h, ht]

/-- Art. 1(3): an allowed classification does not lift a ban of Directive 96/22/EC. -/
theorem hormone_ban_prevails (a : Administration) (h : a.hormoneBan = true) :
    mayAdminister a = false := by
  simp [mayAdminister, h]

/-- Art. 16(1), read with Art. 5(5) of Regulation 2019/6: the marketing authorisation facts for a
    product for food-producing species containing a substance so classified. -/
def maFacts (authorised established : Bool) (c : Option Classification) :
    EuLaw.Health.VeterinaryMedicines.MAFacts :=
  { authorised := authorised, establishedInUnion := established, foodProducing := true,
    substanceAllowed := isAllowed c }

/-- Art. 14(2)(d) with Art. 5(5) of Regulation 2019/6: no authorisation for a product for
    food-producing species containing a prohibited substance. -/
theorem prohibited_not_grantable (a e : Bool) :
    EuLaw.Health.VeterinaryMedicines.grantable (maFacts a e (some .prohibited)) = false := by
  simp [EuLaw.Health.VeterinaryMedicines.grantable, maFacts, isAllowed,
    Classification.allowed]

/-! ## Reference points for action (Arts. 18 and 19) -/

/-- Art. 18, first paragraph: an RPA may be set only for a substance not classified under
    Art. 14(2)(a), (b) or (c). -/
def rpaPermitted (c : Option Classification) : Bool := !isAllowed c

/-- Art. 19(1): the basis of a proposed RPA. -/
structure RpaBasis where
  /-- Art. 19(1): the RPA value. -/
  value : Nat
  /-- Art. 19(1): detectable and confirmable by official laboratories with a validated method. -/
  detectableAndConfirmable : Bool
  /-- Art. 19(1): the lowest concentration quantifiable with a validated method. -/
  lowestQuantifiable : Nat
  deriving DecidableEq, Repr

/-- Art. 19(1): the RPA rests on a confirmable content and is not below the lowest quantifiable
    concentration (Assumptions). -/
def RpaBasis.wellFounded (b : RpaBasis) : Bool :=
  b.detectableAndConfirmable && decide (b.lowestQuantifiable ≤ b.value)

/-- Art. 19(2): last day for EFSA's opinion on the adequacy of an RPA. -/
def efsaRpaOpinionDue (requestReceived : Date) : Date := requestReceived.addDays 210

/-! ## Non-compliance, controls and free circulation (Arts. 22 to 24) -/

/-- Art. 14(2): a classification entry; `none` for species or foodstuff means all. -/
structure Entry where
  /-- Art. 14(2): the species concerned, if specific. -/
  species : Option Species
  /-- Art. 14(2): the foodstuff concerned, if specific. -/
  food : Option Foodstuff
  /-- Art. 14(2): the outcome. -/
  cls : Classification
  deriving Repr

/-- Art. 14(2): the entry covers a foodstuff of a species. -/
def Entry.covers (e : Entry) (sp : Species) (f : Foodstuff) : Bool :=
  (match e.species with | none => true | some s => decide (s = sp)) &&
    (match e.food with | none => true | some g => decide (g = f))

/-- Art. 14(2), Art. 23: the classification of the substance for a foodstuff of a species on a
    date (first matching entry; a lapsed provisional MRL counts as no classification). -/
def classificationFor (es : List Entry) (sp : Species) (f : Foodstuff) (d : Date) :
    Option Classification :=
  effectiveOn ((es.find? (·.covers sp f)).map (·.cls)) d

/-- Art. 23: an analytical finding for one substance in a sample. -/
structure Finding where
  /-- Art. 23: the classification applying to the food sampled. -/
  classification : Option Classification
  /-- Art. 18, Art. 23(b): the RPA set for the substance, if any. -/
  rpa : Option Nat
  /-- Art. 2(a), Art. 23: the residue level found. -/
  level : Nat
  deriving DecidableEq, Repr

/-- Art. 23(b): an unclassified or prohibited substance: any residue, unless below an RPA. -/
def unallowedNonCompliant (rpa : Option Nat) (level : Nat) : Bool :=
  decide (0 < level) && match rpa with
    | none => true
    | some r => decide (r ≤ level)

/-- Art. 23, first paragraph: the food is considered not to comply with Union legislation. -/
def nonCompliant (f : Finding) : Bool :=
  match f.classification with
  | some (.mrl l) => decide (l < f.level)
  | some (.provisional l _) => decide (l < f.level)
  | some .noMrlRequired => false
  | some .prohibited => unallowedNonCompliant f.rpa f.level
  | none => unallowedNonCompliant f.rpa f.level

/-- Art. 23(a): a residue equal to the MRL complies. -/
theorem at_mrl_complies (l : Nat) (r : Option Nat) :
    nonCompliant ⟨some (.mrl l), r, l⟩ = false := by
  simp [nonCompliant]

/-- Art. 23(b): a residue equal to the RPA does not comply ("does not equal or exceed"). -/
theorem at_rpa_noncompliant (r : Nat) (hr : 0 < r) (c : Option Classification)
    (hc : isAllowed c = false) : nonCompliant ⟨c, some r, r⟩ = true := by
  cases c with
  | none => simp [nonCompliant, unallowedNonCompliant, hr]
  | some c =>
    cases c <;> simp_all [nonCompliant, unallowedNonCompliant, isAllowed, Classification.allowed]

/-- Art. 23(b): without an RPA, any residue of an unallowed substance is non-compliant. -/
theorem zero_tolerance (c : Option Classification) (hc : isAllowed c = false) (l : Nat)
    (hl : 0 < l) : nonCompliant ⟨c, none, l⟩ = true := by
  cases c with
  | none => simp [nonCompliant, unallowedNonCompliant, hl]
  | some c =>
    cases c <;> simp_all [nonCompliant, unallowedNonCompliant, isAllowed, Classification.allowed]

/-- Art. 23(a) and Art. 14(2)(c): a substance with no MRL required never makes food
    non-compliant. -/
theorem noMrl_complies (r : Option Nat) (l : Nat) :
    nonCompliant ⟨some .noMrlRequired, r, l⟩ = false := rfl

/-- Helper for Art. 23(b): monotone in the level. -/
theorem unallowedNonCompliant_mono (r : Option Nat) {a b : Nat} (h : a ≤ b)
    (ha : unallowedNonCompliant r a = true) : unallowedNonCompliant r b = true := by
  cases r <;> simp_all [unallowedNonCompliant] <;> omega

/-- Art. 23: a higher residue level is never more compliant. -/
theorem nonCompliant_mono (f : Finding) {b : Nat} (h : f.level ≤ b)
    (hf : nonCompliant f = true) : nonCompliant { f with level := b } = true := by
  obtain ⟨c, r, a⟩ := f
  simp only at h
  cases c with
  | none => exact unallowedNonCompliant_mono r h hf
  | some c =>
    cases c with
    | mrl l => simp_all [nonCompliant]; omega
    | provisional l u => simp_all [nonCompliant]; omega
    | noMrlRequired => simp [nonCompliant] at hf
    | prohibited => exact unallowedNonCompliant_mono r h hf

/-- Art. 18, Art. 23(b): setting an RPA can only relax the assessment. -/
theorem rpa_relaxes (c : Option Classification) (r l : Nat)
    (h : nonCompliant ⟨c, some r, l⟩ = true) : nonCompliant ⟨c, none, l⟩ = true := by
  cases c with
  | none => simp_all [nonCompliant, unallowedNonCompliant]
  | some c => cases c <;> simp_all [nonCompliant, unallowedNonCompliant]

/-- Art. 23: food with no residue complies. -/
theorem zero_complies (c : Option Classification) (r : Option Nat) :
    nonCompliant ⟨c, r, 0⟩ = false := by
  cases c with
  | none => simp [nonCompliant, unallowedNonCompliant]
  | some c => cases c <;> simp [nonCompliant, unallowedNonCompliant]

/-- Art. 24(1): results below the RPA of an unallowed substance trigger investigations into
    illegal administration. -/
def investigationRequired (f : Finding) : Bool :=
  !isAllowed f.classification && decide (0 < f.level) &&
    match f.rpa with
    | none => false
    | some r => decide (f.level < r)

/-- Art. 23(b) and Art. 24(1): for an unallowed substance with an RPA, every positive finding
    either makes the food non-compliant or triggers an investigation, never both. -/
theorem rpa_split (c : Option Classification) (hc : isAllowed c = false) (r l : Nat)
    (hl : 0 < l) :
    (nonCompliant ⟨c, some r, l⟩ = true ∧ investigationRequired ⟨c, some r, l⟩ = false) ∨
      (nonCompliant ⟨c, some r, l⟩ = false ∧ investigationRequired ⟨c, some r, l⟩ = true) := by
  by_cases h : r ≤ l
  · left
    have h' : ¬ l < r := by omega
    cases c with
    | none => simp [nonCompliant, unallowedNonCompliant, investigationRequired, isAllowed, hl, h, h']
    | some c =>
      cases c <;> simp_all [nonCompliant, unallowedNonCompliant, investigationRequired, isAllowed,
        Classification.allowed]
  · right
    have h' : l < r := by omega
    cases c with
    | none => simp [nonCompliant, unallowedNonCompliant, investigationRequired, isAllowed, hl, h, h']
    | some c =>
      cases c <;> simp_all [nonCompliant, unallowedNonCompliant, investigationRequired, isAllowed,
        Classification.allowed]

/-- Art. 24(2): a recurrent pattern of findings on products of the same origin is recorded and
    reported to the Commission and the Member States. -/
def mustRecordAndInform (recurrentPattern potentialProblem : Bool) : Bool :=
  recurrentPattern && potentialProblem

/-- Art. 22: a lot complies with the MRL and RPA rules if every finding does. -/
def lotCompliant (fs : List Finding) : Bool := fs.all fun f => !nonCompliant f

/-- Art. 22: a Member State may prohibit or impede the import or placing on the market on MRL or
    RPA grounds only if the lot does not comply. -/
def nationalRestrictionAllowed (fs : List Finding) : Bool := !lotCompliant fs

/-- Art. 22: a compliant lot circulates freely. -/
theorem compliant_circulates (fs : List Finding) (h : lotCompliant fs = true) :
    nationalRestrictionAllowed fs = false := by
  simp [nationalRestrictionAllowed, h]

end EuLaw.Food.VetResidues
