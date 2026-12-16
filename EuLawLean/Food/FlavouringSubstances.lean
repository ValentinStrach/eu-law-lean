import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The Union list of flavouring substances: Regulation (EU) No 872/2012

Source: Commission Implementing Regulation (EU) No 872/2012 of 1 October 2012 adopting the
list of flavouring substances provided for by Regulation (EC) No 2232/96 of the European
Parliament and of the Council, introducing it in Annex I to Regulation (EC) No 1334/2008 of
the European Parliament and of the Council and repealing Commission Regulation (EC)
No 1565/2000 and Commission Decision 1999/217/EC, OJ L 267, 2.10.2012, p. 1, CELEX
32012R0872, ELI <https://eur-lex.europa.eu/eli/reg_impl/2012/872/oj>, retrieved from CELLAR on
16 December 2026 (never consolidated; the CELEX text carries version 32012R0872).

Checked figures and rules:
* Art. 1: the Union list is the list of flavourings and source materials in Annex I to
  Regulation 1334/2008 (a); an evaluated flavouring substance has no footnote in Part A (b);
  a flavouring substance under evaluation has footnote 1, 2, 3 or 4 (c).
* Art. 2: the list of flavouring substances of Art. 2(2) of Regulation 2232/96 is adopted as
  Part A of the Annex.
* Art. 3: the Annex is introduced into Annex I to Regulation 1334/2008.
* Art. 4: flavouring substances under evaluation may be placed on the market pending their
  inclusion as evaluated substances or their removal from the list.
* Art. 5: Part A is updated under the Art. 7 procedure of Regulation 1331/2008.
* Art. 6: the date of application of the list is 22 April 2013, and Arts. 1, 2, 3(1), 3(2),
  4(1) and 4(2) of Regulation 2232/96 with its Annex continue to apply to substances under
  evaluation.
* Art. 7: Regulation 1565/2000 is repealed from 22 April 2013, but continues to apply to
  substances under evaluation.
* Art. 8: Decision 1999/217/EC is repealed from 22 April 2013.
* Art. 9: Member States may keep more restrictive national provisions for infant and young
  child foods if they are essential and proportionate.
* Art. 10: entry into force on the twentieth day following publication (OJ of 2 October
  2012, so 22 October 2012) and application from 22 April 2013.

Assumptions:
* The Annex's list of substances (Part A) is not reproduced: only the statuses given by the
  footnotes are modelled.
* The "more restrictive" national provisions are a Boolean, with the other two conditions.
* Dates are calendar days.

Not modelled: the Annex list itself, the content of Regulation 1334/2008 and of the
Regulation 1331/2008 procedure.
-/

namespace EuLaw.Food.FlavouringSubstances

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: the Union list and the footnotes -/

/-- Art. 1(b) and (c): the footnotes of Part A of the Union list. -/
inductive Footnote where
  | none_
  | f1
  | f2
  | f3
  | f4
  deriving DecidableEq, Repr

/-- Art. 1(b): an evaluated flavouring substance has no footnote. -/
def isEvaluated (f : Footnote) : Bool := f == .none_

/-- Art. 1(c): a flavouring substance under evaluation has footnote 1, 2, 3 or 4. -/
def isUnderEvaluation (f : Footnote) : Bool := !isEvaluated f

/-- Art. 1: the two notions are exclusive. -/
theorem evaluated_not_under (f : Footnote) (h : isEvaluated f = true) :
    isUnderEvaluation f = false := by
  simp [isUnderEvaluation, h]

/-- Art. 1(b): no footnote means evaluated. -/
theorem no_footnote_evaluated : isEvaluated .none_ = true := rfl

/-- Art. 1(c): footnote 1 means under evaluation. -/
theorem footnote_1_under : isUnderEvaluation .f1 = true := rfl

/-- Art. 1(c): the four footnotes of a substance under evaluation. -/
def evaluationFootnotes : List Footnote := [.f1, .f2, .f3, .f4]

/-- Art. 1(c): four footnotes. -/
theorem footnote_count : evaluationFootnotes.length = 4 := rfl

/-! ## Arts. 2 and 3: the list -/

/-- Art. 2: the list is Part A of the Annex, introduced into Annex I to Regulation
    1334/2008 (Art. 3). -/
def inUnionList (listedInPartA : Bool) : Bool := listedInPartA

/-- Art. 2: the entries of Part A are the Union list. -/
theorem partA_is_union_list : inUnionList true = true := rfl

/-- Art. 3: an entry outside Part A is not in the list. -/
theorem outside_partA_not_listed : inUnionList false = false := rfl

/-! ## Art. 4: substances under evaluation -/

/-- The status of a flavouring substance in the Union list. -/
inductive ListStatus where
  | evaluated
  | underEvaluation
  | removed
  deriving DecidableEq, Repr

/-- Art. 4: substances under evaluation may be used pending their inclusion or removal. -/
def mayMarket : ListStatus → Bool
  | .evaluated => true
  | .underEvaluation => true
  | .removed => false

/-- Art. 4: an under-evaluation substance may still be used. -/
theorem under_evaluation_marketed : mayMarket .underEvaluation = true := rfl

/-- Art. 4: a removed substance may not. -/
theorem removed_not_marketed : mayMarket .removed = false := rfl

/-- The status given by the footnote (Art. 1). -/
def statusOf (f : Footnote) : ListStatus :=
  if f == .none_ then .evaluated else .underEvaluation

/-- Art. 4: a substance with a footnote may be used. -/
theorem footnote_marketed : mayMarket (statusOf .f2) = true := rfl

/-! ## Art. 5: updating -/

/-- Art. 5: an update follows the Art. 7 committee procedure of Regulation 1331/2008. -/
def updateAllowed (committeeProcedure : Bool) : Bool := committeeProcedure

/-- Art. 5: without the procedure, no update. -/
theorem no_update_without_procedure : updateAllowed false = false := rfl

/-! ## Arts. 6 to 8: application and repeals -/

/-- Art. 6(1), 7 and 8: the date of application and of the repeals. -/
def application : Date := ⟨2013, 4, 22⟩

/-- Art. 6(1): the application date is 22 April 2013. -/
theorem application_day : application.toDays = (⟨2013, 4, 22⟩ : Date).toDays := rfl

/-- Art. 6(2) and 7: the old rules continue for substances under evaluation. -/
def oldRulesApply (f : Footnote) : Bool := isUnderEvaluation f

/-- Art. 6(2): the old rules still apply to an under-evaluation substance. -/
theorem old_rules_for_under_evaluation : oldRulesApply .f3 = true := rfl

/-- Art. 6(2): not to an evaluated one. -/
theorem no_old_rules_for_evaluated : oldRulesApply .none_ = false := rfl

/-! ## Art. 9: infant foods -/

/-- Art. 9: a more restrictive national provision needs to be more restrictive, essential and
    proportionate. -/
def nationalInfantRule (moreRestrictive essential proportionate : Bool) : Bool :=
  moreRestrictive && essential && proportionate

/-- Art. 9: all three conditions are needed. -/
theorem infant_rule_needs_all : nationalInfantRule true true false = false := rfl

/-- Art. 9: a proportionate essential restriction is allowed. -/
theorem infant_rule_allowed : nationalInfantRule true true true = true := rfl

/-! ## Art. 10: entry into force -/

/-- Publication in the Official Journal (OJ L 267, 2.10.2012). -/
def published : Date := ⟨2012, 10, 2⟩

/-- Art. 10: entry into force on the twentieth day following publication. -/
def inForce : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 10: entry into force is 20 days after publication. -/
theorem inForce_offset : inForce.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 10: entry into force on 22 October 2012. -/
theorem inForce_day : inForce.toDays = (⟨2012, 10, 22⟩ : Date).toDays := by
  rw [inForce_offset]
  decide

/-- Art. 10: application from 22 April 2013 comes after entry into force. -/
theorem application_after_entry : inForce.toDays < application.toDays := by
  rw [inForce_offset]
  decide

end EuLaw.Food.FlavouringSubstances
