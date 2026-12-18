import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EC) No 390/2001: Accession Partnership for Turkey

Source: Council Regulation (EC) No 390/2001 of 26 February 2001 on assistance to Turkey in the
framework of the pre-accession strategy, and in particular on the establishment of an Accession
Partnership, OJ L 58, 28.2.2001, p. 1,
<https://eur-lex.europa.eu/eli/reg/2001/390/oj>, text of CELEX 32001R0390 retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32001R0390>) on 18 December 2026. The act was
never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: an Accession Partnership for Turkey, a single framework covering the priorities and
  the financial resources.
* Art. 2: the Council decides by qualified majority on the principles, priorities, intermediate
  objectives and conditions of the Partnership, and on significant adjustments.
* Art. 3: the Regulation has no financial implications; assistance is that of the pre-accession
  programmes.
* Art. 4: where an essential element is lacking (EC-Turkey Agreement commitments not respected
  and/or insufficient progress towards the Copenhagen criteria), the Council may take steps on
  the pre-accession assistance to Turkey.
* Art. 5: entry into force on the third day following publication.

Assumptions and readings:
* The third-day period is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.ExternalRelations.TurkeyAccessionPartnership2001

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 2: framework and decision elements -/

/-- Art. 1: the two components of the Accession Partnership.
-/
inductive FrameworkComponent where
  | priorities
  | financialResources
  deriving DecidableEq, Repr

/-- Art. 1: the two components.
-/
def frameworkComponents : List FrameworkComponent := [.priorities, .financialResources]

theorem frameworkComponents_count : frameworkComponents.length = 2 := rfl

theorem frameworkComponents_distinct : frameworkComponents.eraseDups.length = 2 := by decide

/-- Art. 2: the four elements of the Council decision.
-/
inductive DecisionElement where
  | principles
  | priorities
  | intermediateObjectives
  | conditions
  deriving DecidableEq, Repr

/-- Art. 2: the four elements.
-/
def decisionElements : List DecisionElement :=
  [.principles, .priorities, .intermediateObjectives, .conditions]

theorem decisionElements_count : decisionElements.length = 4 := rfl

theorem decisionElements_distinct : decisionElements.eraseDups.length = 4 := by decide

/-! ## Art. 3: no financial implications -/

/-- Art. 3: the Regulation's own financial implications are nil.
-/
def financialImplications : Nat := 0

theorem none : financialImplications = 0 := rfl

/-! ## Art. 4: suspension of assistance -/

/-- Art. 4: the Council may act where the EC-Turkey Agreement commitments are not respected or
progress towards the Copenhagen criteria is insufficient.
-/
def mayAct (agreementCommitmentsRespected copenhagenProgressInsufficient : Bool) : Bool :=
  !agreementCommitmentsRespected || copenhagenProgressInsufficient

/-- Art. 4: no element is lacking only when the commitments are respected and the progress is
sufficient.
-/
theorem act_iff (a b : Bool) :
    mayAct a b = true ↔ a = false ∨ b = true := by
  cases a <;> cases b <;> simp [mayAct]

theorem no_action_without_deficiency : mayAct true false = false := rfl

theorem action_without_commitments : mayAct false false = true := rfl

theorem action_for_insufficient_progress : mayAct true true = true := rfl

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ header ("28.02.2001"). -/
def publicationDate : Date := ⟨2001, 2, 28⟩

/-- Art. 5: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 5: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Adoption date, from the title ("26 February 2001"). -/
def adoptionDate : Date := ⟨2001, 2, 26⟩

/-- Art. 5: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.ExternalRelations.TurkeyAccessionPartnership2001
