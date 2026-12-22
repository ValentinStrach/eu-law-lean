import EuLawLean.Time.Calendar
import EuLawLean.Institutions.DelegationClause
import EuLawLean.Institutions.RegulatoryProcedure1999

/-!
# Fruit juices and similar products: Council Directive 2001/112/EC

Source: Council Directive 2001/112/EC of 20 December 2001 relating to fruit juices and
certain similar products intended for human consumption, OJ L 10, 12.1.2002, p. 58, ELI
<http://data.europa.eu/eli/dir/2001/112/oj>, consolidated version of 14 June 2026
(`02001L0112-20260614`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the products defined in Annex I, subject to general food law unless provided
  otherwise.
* Art. 3: reserved names, the fruit name for a single fruit, the descending order of the
  fruits by volume for several, "several fruits" or the number allowed from three fruits,
  the "from concentrate" wording, the minimum fruit content for nectars.
* Art. 4: the labelling of concentrated juice not intended for the final consumer.
* Art. 5: no national provisions not provided for.
* Art. 6: only the treatments and substances of Annex I Part II and the raw materials of
  Annex II, nectars complying with Annex IV.
* Art. 7: delegated acts to amend the Annexes, except Part I of Annex I and Annex II.
* Art. 7a: delegation for five years from 28 October 2013, report nine months before the end,
  tacit extension, objection within three months before the end.

* Arts. 7(2), 7b, 7c and 9 to 12: the 2024 delegation, the committee, the origin report, the
  repeal, the transitional rules for old stocks, the entry into force and the addressees.

Assumptions: none. Outside the model: the Annexes' composition tables.
-/

namespace EuLaw.Consumer.FruitJuices

open EuLaw.Time

/-! ## Naming of the fruits (Art. 3) -/

/-- The fruits used, in descending order of volume, for two fruits. -/
def ordered (a b : Nat) : List Nat :=
  [max a b, min a b]

/-- The larger volume comes first. -/
theorem ordered_head (a b : Nat) : (ordered a b).head? = some (max a b) := rfl

/-- The second is the smaller. -/
theorem ordered_second (a b : Nat) : (ordered a b)[1]? = some (min a b) := rfl

/-- With equal volumes, both are equal. -/
theorem equal_volumes (a : Nat) : ordered a a = [a, a] := by
  unfold ordered
  rw [Nat.max_self, Nat.min_self]

/-- For three fruits or more, the names may be replaced by "several fruits" or the number
    (Art. 3(3)). -/
def mayReplaceNames (fruitCount : Nat) : Bool :=
  fruitCount ≥ 3

/-- Two fruits: no. -/
theorem two_no : mayReplaceNames 2 = false := by decide

/-- Three fruits: yes. -/
theorem three_yes : mayReplaceNames 3 = true := by decide

/-! ## Concentrate wording (Art. 3(6)) -/

/-- The nature of a juice as to concentration. -/
inductive ConcentrateStatus where
  | pure
  | fromConcentrate
  | partiallyFromConcentrate
  deriving DecidableEq, Repr

/-- The mandatory wording near the product name. -/
def concentrateWording : ConcentrateStatus → Option String
  | .pure => none
  | .fromConcentrate => some "from concentrate(s)"
  | .partiallyFromConcentrate => some "partially from concentrate(s)"

/-- A pure juice needs none. -/
theorem pure_none : concentrateWording .pure = none := rfl

/-- A concentrated one needs the wording. -/
theorem from_some :
    concentrateWording .fromConcentrate = some "from concentrate(s)" := rfl

/-- A partly concentrated one needs the other. -/
theorem partially_some :
    concentrateWording .partiallyFromConcentrate = some "partially from concentrate(s)" :=
  rfl

/-! ## Restoration and pulp (Art. 3(5)) -/

/-- A restoration to the original state does not require an ingredient list. -/
def ingredientListRequired (restoration : Bool) : Bool :=
  !restoration

/-- Restored, no list. -/
theorem restored_no_list : ingredientListRequired true = false := by decide

/-- Otherwise the general rule applies. -/
theorem not_restored_list : ingredientListRequired false = true := by decide

/-- The addition of extra pulp must be indicated. -/
def extraPulpIndicated (extraPulpAdded : Bool) : Bool :=
  extraPulpAdded

/-- With extra pulp, yes. -/
theorem pulp_yes : extraPulpIndicated true = true := rfl

/-- Without, no indication. -/
theorem pulp_no : extraPulpIndicated false = false := rfl

/-! ## Nectar (Art. 3(7)) -/

/-- The minimum fruit content is declared for nectars. -/
def fruitContentDeclared (isNectar : Bool) : Bool :=
  isNectar

/-- For a nectar, yes. -/
theorem nectar_declared : fruitContentDeclared true = true := rfl

/-- For a juice, not required. -/
theorem juice_not : fruitContentDeclared false = false := rfl

/-! ## Manufacturing (Art. 6) -/

/-- A product may be manufactured only from the authorised treatments and raw materials. -/
def mayManufacture (authorisedTreatment authorisedRawMaterial : Bool) : Bool :=
  authorisedTreatment && authorisedRawMaterial

/-- With both. -/
theorem may_manufacture : mayManufacture true true = true := rfl

/-- Without the raw material, no. -/
theorem no_raw (a : Bool) : mayManufacture a false = false := by
  cases a <;> rfl

/-! ## Delegation (Art. 7a) -/

/-- The delegation starts on 28 October 2013. -/
def delegationStart : Date := ⟨2013, 10, 28⟩

/-- For five years, ending on 28 October 2018. -/
def delegationEnd : Date := delegationStart.addMonths 60

/-- The end date. -/
theorem delegationEnd_eq : delegationEnd = ⟨2018, 10, 28⟩ := by decide

/-- The report is due nine months before the end, 28 January 2018. -/
def reportDue : Date := ⟨2018, 1, 28⟩

/-- Before the end. -/
theorem report_before_end : reportDue.toDays < delegationEnd.toDays := by decide

/-- The opposition is due three months before the end, 28 July 2018. -/
def oppositionDue : Date := ⟨2018, 7, 28⟩

/-- After the report and before the end. -/
theorem opposition_window : reportDue.toDays < oppositionDue.toDays ∧
    oppositionDue.toDays < delegationEnd.toDays := by decide

/-! ## Second delegation, committee and origin report (Arts. 7(2), 7a, 7b and 7c) -/

/-- Art. 7a(2), second subparagraph (Directive (EU) 2024/1438): the delegation of Art. 7(2)
    runs for five years from 13 June 2024. -/
def delegation2024 : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2024, 6, 13⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 7a(2): its first period ends on 13 June 2029, with a report by 13 September 2028 and
    opposition by 13 March 2029. -/
theorem delegation2024_dates :
    delegation2024.firstEnd = some ⟨2029, 6, 13⟩ ∧
      delegation2024.reportBy = some ⟨2028, 9, 13⟩ ∧
      delegation2024.oppositionBy = some ⟨2029, 3, 13⟩ := by decide

/-- Art. 7b(2): implementing acts on the methods of analysis (Art. 7(3)) follow the
    examination procedure, and are not adopted without an opinion. -/
def analysisMethodsAdoptable (o : EuLaw.Institutions.RegulatoryProcedure1999.Opinion) : Bool :=
  EuLaw.Institutions.RegulatoryProcedure1999.adoptableSince2011 o

/-- Art. 7b(2): no opinion, no adoption. -/
theorem no_opinion_no_methods : analysisMethodsAdoptable .noOpinion = false := rfl

/-- Art. 7c: the report on the labelling of the country of harvest is due by 14 June 2027. -/
def originReportDue : Date := ⟨2027, 6, 14⟩

/-- Art. 7c: it comes before the end of the first period of the 2024 delegation. -/
theorem origin_report_before_end : originReportDue < ⟨2029, 6, 13⟩ := by decide

/-! ## Repeal, transposition and final provisions (Arts. 9 to 12) -/

/-- Art. 9: Directive 93/77/EEC is repealed with effect from 12 July 2003. -/
def repealDate : Date := ⟨2003, 7, 12⟩

/-- Art. 9: the Directive a reference is read to, from the repeal. -/
def referenceRead (d : Date) : String := if repealDate ≤ d then "2001/112/EC" else "93/77/EEC"

/-- Art. 10: products that comply are authorised from 12 July 2003. -/
def authorisedFrom : Date := ⟨2003, 7, 12⟩

/-- Art. 10: products that do not comply are prohibited from 12 July 2004. -/
def prohibitedFrom : Date := ⟨2004, 7, 12⟩

/-- Art. 10: whether a product may be marketed under the transitional rules. `labelledOn` is
    the date of a label complying with Directive 93/77/EEC, if any: such stocks may be sold
    until they run out. -/
def mayMarket (complies : Bool) (labelledOn : Option Date) (d : Date) : Bool :=
  (complies && decide (authorisedFrom ≤ d)) || decide (d < prohibitedFrom) ||
    (match labelledOn with
     | some l => decide (l < prohibitedFrom)
     | none => false)

/-- Art. 10: in 2005, an old stock labelled on 11 July 2004 may still be sold, one labelled on
    12 July 2004 may not. -/
theorem old_stock_boundary :
    mayMarket false (some ⟨2004, 7, 11⟩) ⟨2005, 1, 1⟩ = true ∧
      mayMarket false (some ⟨2004, 7, 12⟩) ⟨2005, 1, 1⟩ = false := by decide

/-- Art. 10: a compliant product may always be marketed from 12 July 2003. -/
theorem compliant_marketable (l : Option Date) (d : Date) (h : authorisedFrom ≤ d) :
    mayMarket true l d = true := by simp [mayMarket, h]

/-- Art. 11: in force on the day of publication, 12 January 2002. -/
def entryDate : Date := ⟨2002, 1, 12⟩

/-- Arts. 10 and 11: eighteen months from entry into force to the transposition limit. -/
theorem transposition_eighteen_months : entryDate.addMonths 18 = authorisedFrom := by decide

/-- Art. 12: the Directive is addressed to the Member States. -/
def addressees : List String := ["Member States"]

end EuLaw.Consumer.FruitJuices
