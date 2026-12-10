import EuLawLean.Health.Regime

/-!
# Scope of the centralised procedure

Old law: Regulation (EC) No 726/2004, Art. 3 and Annex I (consolidated 02004R0726-20220128).
* Art. 3(1): a product in the Annex may be placed on the market only with a Union MA.
* Annex point 1: biotechnology (recombinant DNA technology; controlled expression of genes coding
  for biologically active proteins in prokaryotes and eukaryotes; hybridoma and monoclonal
  antibody methods). Point 1a: advanced therapy medicinal products (ATMPs, Regulation
  1394/2007). Point 3: a new active substance not authorised in the Union on 20 May 2004 with a
  therapeutic indication for AIDS, cancer, neurodegenerative disorder or diabetes, and, from
  20 May 2008, auto-immune diseases and other immune dysfunctions or viral diseases. Point 4:
  designated orphan medicinal products.
* Art. 3(2) (optional scope): (a) an active substance not authorised in the Union on
  20 May 2004, or (b) significant therapeutic, scientific or technical innovation, or interest
  of patients' health at Union level. Art. 3(3): a generic of a centrally authorised reference
  product may be authorised nationally (it may also use the centralised procedure, Art. 3(3)
  being permissive).

New law: Regulation (EU) 2026/2648, Art. 3 and Annex I (from 24 December 2028).
* Annex I point 1: biotechnology (recombinant nucleic acid technology; controlled expression of
  genes ...; the hybridoma and monoclonal antibody methods are no longer listed). Point 2: ATMPs.
  Point 3: every product containing a new active substance not authorised in the Union on
  24 December 2028, except allergen and herbal products. Point 4: a new active substance not
  authorised on 20 May 2004, not covered by point 3, for the six diseases of old point 3.
  Point 5: designated orphan products. Point 6: paediatric use MAs. Point 7: priority
  antimicrobials (Art. 41).
* Art. 3(2) (optional scope): (a) innovation or interest of patients at Union level, including
  antimicrobial resistance and public health emergencies; (b) intended solely for paediatric use;
  (c) refers to a centrally authorised reference product; (d) a new active substance not
  authorised on 20 May 2004. Art. 3(3): homeopathic products are excluded.

Assumptions:
* "A new active substance which on date D was not authorised in the Union" is read from the
  date on which the active substance was first authorised in the Union (`substanceFirstAuthorised`,
  `none` if never): the condition holds when that date is after D or does not exist.
* Monoclonal antibodies are in practice also produced by recombinant DNA technology; the field
  `hybridoma` is for a product made only by hybridoma methods.
-/

namespace EuLaw.Health.Scope

open EuLaw.Time EuLaw.Health

/-- Therapeutic areas listed in old Annex point 3 and new Annex I point 4. -/
inductive Disease where
  | aids | cancer | neurodegenerative | diabetes | autoImmune | viral | other
  deriving DecidableEq, Repr

/-- The facts that decide the scope. -/
structure Product where
  recombinant : Bool := false
  /-- Controlled expression of genes coding for biologically active proteins. -/
  geneExpression : Bool := false
  /-- Hybridoma and monoclonal antibody methods only. -/
  hybridoma : Bool := false
  atmp : Bool := false
  /-- First authorisation of the active substance in the Union, `none` if never authorised. -/
  substanceFirstAuthorised : Option Date := none
  indications : List Disease := []
  orphanDesignated : Bool := false
  allergen : Bool := false
  herbal : Bool := false
  homeopathic : Bool := false
  paediatricUseMA : Bool := false
  solelyPaediatric : Bool := false
  priorityAntimicrobial : Bool := false
  /-- Significant innovation or interest of patients' health at Union level. -/
  innovative : Bool := false
  /-- Generic (or hybrid, biosimilar) of a centrally authorised reference product. -/
  refersToCentralReference : Bool := false
  deriving Repr

/-- The active substance was not authorised in the Union on date `d`. -/
def Product.newOn (p : Product) (d : Date) : Bool :=
  match p.substanceFirstAuthorised with
  | none => true
  | some a => decide (d < a)

/-- Old Annex point 3 diseases (the last two only from 20 May 2008). -/
def oldAnnexDisease (application : Date) : Disease → Bool
  | .aids | .cancer | .neurodegenerative | .diabetes => true
  | .autoImmune | .viral => decide (⟨2008, 5, 20⟩ ≤ application)
  | .other => false

/-- New Annex I point 4 diseases. -/
def newAnnexDisease : Disease → Bool
  | .other => false
  | _ => true

/-- Reg 726/2004 Annex: the centralised procedure is mandatory (old law). -/
def mandatoryOld (p : Product) (application : Date) : Bool :=
  p.recombinant || p.geneExpression || p.hybridoma || p.atmp ||
    (p.newOn reg726InForce && p.indications.any (oldAnnexDisease application)) ||
    p.orphanDesignated

/-- Reg 726/2004 Art. 3(2) and (3): the centralised procedure is optional (old law). -/
def optionalOld (p : Product) : Bool :=
  p.newOn reg726InForce || p.innovative || p.refersToCentralReference

/-- Reg 2026/2648 Annex I point 3: any new active substance (not authorised on
    24 December 2028), except allergen and herbal products. -/
def newPoint3 (p : Product) : Bool :=
  p.newOn packageApplies && !p.allergen && !p.herbal

/-- Reg 2026/2648 Annex I: the centralised procedure is mandatory (new law). -/
def mandatoryNew (p : Product) : Bool :=
  !p.homeopathic &&
  (p.recombinant || p.geneExpression || p.atmp || newPoint3 p ||
    (p.newOn reg726InForce && !newPoint3 p && p.indications.any newAnnexDisease) ||
    p.orphanDesignated || p.paediatricUseMA || p.priorityAntimicrobial)

/-- Reg 2026/2648 Art. 3(2) and (3): the centralised procedure is optional (new law). -/
def optionalNew (p : Product) : Bool :=
  !p.homeopathic &&
  (p.innovative || p.solelyPaediatric || p.refersToCentralReference || p.newOn reg726InForce)

/-- The status of the centralised procedure for a product. -/
inductive Access where
  | mandatory | optional | excluded
  deriving DecidableEq, Repr

/-- Access to the centralised procedure, for an application submitted on `application`. -/
def access (p : Product) (application : Date) : Access :=
  match regimeOf application with
  | .old => if mandatoryOld p application then .mandatory
            else if optionalOld p then .optional else .excluded
  | .new => if mandatoryNew p then .mandatory
            else if optionalNew p then .optional else .excluded

/-! ## Theorems -/

/-- New Annex I point 3: every product with a substance never authorised in the Union is in the
    mandatory scope after 24 December 2028, whatever its indication (unless it is an allergen,
    herbal or homeopathic product). Under the old law this needed one of the six diseases. -/
theorem newSubstance_mandatory_new (p : Product) (h : p.substanceFirstAuthorised = none)
    (ha : p.allergen = false) (hh : p.herbal = false) (hm : p.homeopathic = false) :
    mandatoryNew p = true := by
  simp [mandatoryNew, newPoint3, Product.newOn, h, ha, hh, hm]

/-- Counterexample: a new active substance for a non-listed disease (say, hypertension) is only
    in the optional scope under the old law. -/
theorem newSubstance_optional_old :
    access { substanceFirstAuthorised := none, indications := [.other] } ⟨2026, 12, 10⟩ =
      .optional := by decide

/-- Orphan designation always makes the centralised procedure mandatory, in both regimes (old
    Annex point 4, new Annex I point 5). -/
theorem orphan_mandatory (p : Product) (h : p.orphanDesignated = true)
    (hm : p.homeopathic = false) (d : Date) : access p d = .mandatory := by
  unfold access
  cases regimeOf d <;> simp [mandatoryOld, mandatoryNew, h, hm]

/-- Homeopathic products can never use the centralised procedure under the new law
    (Art. 3(3)). -/
theorem homeopathic_excluded_new (p : Product) (h : p.homeopathic = true) (d : Date)
    (hd : regimeOf d = .new) : access p d = .excluded := by
  simp [access, hd, mandatoryNew, optionalNew, h]

/-- The hybridoma method alone no longer triggers the mandatory scope under the new Annex I. -/
theorem hybridoma_dropped :
    access { hybridoma := true, substanceFirstAuthorised := some ⟨1998, 1, 1⟩ }
      ⟨2026, 12, 10⟩ = .mandatory ∧
    access { hybridoma := true, substanceFirstAuthorised := some ⟨1998, 1, 1⟩ }
      ⟨2029, 1, 10⟩ = .excluded := by decide

end EuLaw.Health.Scope
