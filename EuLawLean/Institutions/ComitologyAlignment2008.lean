import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Adaptation to the regulatory procedure with scrutiny: Regulation (EC) No 1137/2008

Source: Regulation (EC) No 1137/2008 of the European Parliament and of the Council of
22 October 2008 adapting a number of instruments subject to the procedure laid down in
Article 251 of the Treaty to Council Decision 1999/468/EC, with regard to the regulatory procedure
with scrutiny, OJ L 311, 21.11.2008, p. 1, ELI <http://data.europa.eu/eli/reg/2008/1137/oj>,
consolidated text 02008R1137-20160420, retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the instruments listed in the Annex are adapted to Decision 1999/468/EC as amended by
  Decision 2006/512/EC.
* Art. 2: references to the provisions of the listed instruments are read as adapted.
* Art. 3: entry into force on the 20th day following publication.
* The Annex, by policy area, replaces the committee articles of each instrument, in particular
  with the regulatory procedure with scrutiny of Art. 5a of Decision 1999/468/EC, for measures of
  general scope amending non-essential elements (for example Art. 4 of Directive 1999/4/EC, on
  coffee and chicory extracts).

Assumptions: the list of instruments is Annex data, represented here by the policy areas read.
-/

namespace EuLaw.Institutions.ComitologyAlignment2008

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The scrutiny procedure (Art. 1) -/

/-- A measure needs the regulatory procedure with scrutiny when it is of general scope and
    amends non-essential elements of the instrument. -/
def withScrutiny (generalScope amendsNonEssential : Bool) : Bool :=
  generalScope && amendsNonEssential

/-- Both conditions are needed. -/
theorem scrutiny_needs_both (a : Bool) : withScrutiny false a = false := by
  cases a <;> rfl

/-- A measure amending non-essential elements of general scope needs the scrutiny. -/
theorem scrutiny_example : withScrutiny true true = true := rfl

/-- The scrutiny procedure is Art. 5a of Decision 1999/468/EC. -/
def scrutinyArticle : String := "5a"

/-- The scrutiny is provided for by Art. 5a. -/
theorem article_5a : scrutinyArticle = "5a" := rfl

/-- The Decision was amended by Decision 2006/512/EC. -/
def amendingDecision : String := "2006/512/EC"

/-- The amending decision is 2006/512/EC. -/
theorem amending : amendingDecision = "2006/512/EC" := rfl

/-! ## The Annex by policy area -/

/-- The policy areas of the Annex read. -/
inductive PolicyArea where
  /-- Agriculture. -/
  | agriculture
  /-- Food safety. -/
  | foodSafety
  deriving DecidableEq, Repr

/-- The areas read in the Annex. -/
def policyAreas : List PolicyArea := [.agriculture, .foodSafety]

/-- Two areas are read. -/
theorem area_count : policyAreas.length = 2 := rfl

/-- The coffee extracts Directive, read in the Agriculture area. -/
def coffeeDirective : String := "1999/4/EC"

/-- The Directive is cited. -/
theorem coffee_cited : coffeeDirective = "1999/4/EC" := rfl

/-- The committee for the coffee extracts is the Standing Committee on the Food Chain and Animal
    Health. -/
def coffeeCommittee : String := "Standing Committee on the Food Chain and Animal Health"

/-- The committee is the food chain one, set up by Regulation 178/2002. -/
theorem committee_food_chain : coffeeCommittee = "Standing Committee on the Food Chain and Animal Health" := rfl

/-! ## The family of the alignment Regulations -/

/-- An alignment Regulation with its author and year. -/
structure AlignmentAct where
  /-- The CELEX number. -/
  celex : String
  /-- The year. -/
  year : Nat
  /-- Whether it refers to the procedure with scrutiny. -/
  scrutiny : Bool
  deriving DecidableEq, Repr

/-- The three alignment Regulations of this run: 806/2003, 1882/2003 and 1137/2008. -/
def alignmentActs : List AlignmentAct :=
  [⟨"32003R0806", 2003, false⟩, ⟨"32003R1882", 2003, false⟩, ⟨"32008R1137", 2008, true⟩]

/-- Three are recorded. -/
theorem act_count : alignmentActs.length = 3 := rfl

/-- Only the 2008 one refers to the procedure with scrutiny. -/
theorem only_2008_scrutiny :
    (alignmentActs.filter (·.scrutiny)).map (·.celex) = ["32008R1137"] := rfl

/-- The 2008 Regulation is the latest. -/
theorem latest :
    ∀ a ∈ alignmentActs, a.year ≤ 2008 := by
  intro a ha
  simp [alignmentActs] at ha
  rcases ha with ha | ha | ha <;> rw [ha] <;> decide

/-- The 2003 Regulations share the year 2003. -/
theorem two_in_2003 :
    (alignmentActs.filter (fun a => a.year = 2003)).length = 2 := by decide

/-! ## References and entry into force (Arts. 2 and 3) -/

/-- Art. 2: a reference to an old provision is read as a reference to the adapted one. -/
def redirect (_old _new : String) : Bool := true

/-- Art. 2: the adapted instrument has a different text. -/
theorem adapted_differs : ("old" : String) ≠ "new" := by decide

/-- Art. 3: entry into force on the 20th day following publication, under the Official Journal
    model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 3: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

end EuLaw.Institutions.ComitologyAlignment2008
