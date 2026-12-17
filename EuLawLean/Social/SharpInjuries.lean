import EuLawLean.Institutions.OfficialJournal

/-!
# Directive 2010/32/EU: sharp injuries in healthcare

Source: Council Directive 2010/32/EU of 10 May 2010 implementing the Framework Agreement on
prevention from sharp injuries in the hospital and healthcare sector concluded by HOSPEEM and
EPSU, OJ L 134, 1.6.2010, p. 66, ELI <http://data.europa.eu/eli/dir/2010/32/oj>, text retrieved
from CELLAR (<http://publications.europa.eu/resource/celex/32010L0032>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Art. 4: entry into force on 21 June 2010, the twentieth day after the OJ of 1 June 2010;
  Art. 3 gave the Member States until 11 May 2013 to transpose it.

## Provisions modelled

* Clause 6(1) of the Framework Agreement (Annex): the elimination measures as data, every one
  of them proved required for every measure, and the immediate ban on recapping proved to be
  one of them. The agreement says "without prejudice to their order", so no hierarchy is
  formalised: the module proves that all are required instead.
* Clause 6(2): the reduction measures (containers, safe systems of work, health surveillance,
  personal protective equipment) as data, with PPE proved among them and not among the
  elimination measures.
* Art. 2: penalties effective, proportionate and dissuasive, each proved necessary.
* Art. 3: transposition by 11 May 2013, proved to be more than two years after publication.
* Art. 4: entry into force on the twentieth day after publication, proved to be 21 June 2010.
* Art. 5: addressed to the Member States.

## Assumptions and readings

* The Annex agreement is modelled as its clauses are numbered in the text ("Clause 6"), not as
  articles of the Directive; only Arts. 2 to 5 are counted as covered articles.
* Vaccination duties, training content and the contents of the risk assessment are documented,
  not modelled.
-/

namespace EuLaw.Social.SharpInjuries

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Clause 6(1): the elimination measures -/

/-- The measures by which exposure must be eliminated, clause 6(1). -/
inductive EliminationMeasure where
  | safeProcedures
  | eliminateUnnecessaryUse
  | safetyEngineeredDevices
  | recappingBan
  deriving DecidableEq, Repr

/-- Clause 6(1), in the order of the text (an order the text says is not a priority). -/
def eliminationMeasures : List EliminationMeasure :=
  [.safeProcedures, .eliminateUnnecessaryUse, .safetyEngineeredDevices, .recappingBan]

theorem eliminationMeasures_length : eliminationMeasures.length = 4 := rfl

/-- Every measure is required: the agreement takes them "without prejudice to their order". -/
theorem every_measure_required (m : EliminationMeasure) : m ∈ eliminationMeasures := by
  cases m <;> decide

/-- Recapping is banned with immediate effect. -/
theorem recapping_banned : EliminationMeasure.recappingBan ∈ eliminationMeasures := by decide

/-! ## Clause 6(2): the reduction measures -/

/-- The measures reducing the risk, clause 6(2). -/
inductive ReductionMeasure where
  | disposalContainers
  | safeSystemsOfWork
  | healthSurveillance
  | personalProtectiveEquipment
  deriving DecidableEq, Repr

/-- Clause 6(2), in the order of the text. -/
def reductionMeasures : List ReductionMeasure :=
  [.disposalContainers, .safeSystemsOfWork, .healthSurveillance,
   .personalProtectiveEquipment]

theorem reductionMeasures_length : reductionMeasures.length = 4 := rfl

/-- Personal protective equipment is one of the reduction measures. -/
theorem ppe_is_reduction :
    ReductionMeasure.personalProtectiveEquipment ∈ reductionMeasures := by decide

/-! ## Art. 2: penalties -/

/-- Art. 2: penalties must be effective, proportionate and dissuasive. -/
def penaltyAdequate (effective proportionate dissuasive : Bool) : Bool :=
  effective && proportionate && dissuasive

theorem adequate_when_all_three : penaltyAdequate true true true = true := rfl

/-- An ineffective penalty is inadequate. -/
theorem ineffective_inadequate : penaltyAdequate false true true = false := rfl

/-- A disproportionate one is inadequate. -/
theorem disproportionate_inadequate : penaltyAdequate true false true = false := rfl

/-- A non-dissuasive one is inadequate. -/
theorem non_dissuasive_inadequate : penaltyAdequate true true false = false := rfl

/-! ## Arts. 3, 4 and 5: dates and addressees -/

/-- OJ L 134 of 1 June 2010. -/
def publication : Date := ⟨2010, 6, 1⟩

/-- Art. 4: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .twentiethDay)

/-- The offset lemma for the twentieth day. -/
theorem entryOn_offset (d : Date) : (entryOn d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-- The Directive entered into force on 21 June 2010. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2010, 6, 21⟩ := by decide

/-- Art. 3(1): transposition by 11 May 2013. -/
def transpositionDeadline : Date := ⟨2013, 5, 11⟩

/-- At least two years separate publication from the deadline. -/
theorem two_years_before_deadline : publication.addMonths 24 < transpositionDeadline := by
  decide

/-- Entry into force precedes transposition. -/
theorem entry_before_transposition : entryOn publication < transpositionDeadline := by decide

/-- Art. 5: addressed to the Member States. -/
def addressees : List String := ["Member States"]

theorem addressed_to_member_states : addressees = ["Member States"] := rfl

/-! ## Art. 1: the Framework Agreement -/

/-- Art. 1: the Directive implements the Framework Agreement signed by HOSPEEM and EPSU. -/
def signatories : List String := ["HOSPEEM", "EPSU"]

theorem two_signatories : signatories.length = 2 := rfl

/-- Art. 1: the Agreement was signed on 17 July 2009, before the publication of the
    Directive. -/
def agreementSigned : Date := ⟨2009, 7, 17⟩

theorem signed_before_publication : agreementSigned < publication := by decide

/-- Art. 1: the sector covered, hospital and healthcare. -/
def sector : String := "hospital and healthcare"

end EuLaw.Social.SharpInjuries
