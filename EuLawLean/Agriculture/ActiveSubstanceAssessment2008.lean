import EuLawLean.Time.Calendar

/-!
# Regular and accelerated assessment of active substances:
Commission Regulation (EC) No 33/2008

Source: Commission Regulation (EC) No 33/2008 of 17 January 2008 laying down detailed rules
for the application of Council Directive 91/414/EEC as regards a regular and an accelerated
procedure for the assessment of active substances which were part of the programme of work
referred to in Article 8(2) of that Directive but have not been included into its Annex I,
OJ L 15, 18.1.2008, p. 5, ELI <http://data.europa.eu/eli/reg/2008/33/oj>, consolidated
version of 29 January 2010 (`02008R0033-20100129`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the substances evaluated in the review programme but not included by given dates:
  31 December 2006 for the first stage (30 June 2010 for metalaxyl), 30 September 2007 for
  the second, 31 December 2009 for the third and fourth.
* Art. 2: the four stages, with their source Regulations 3600/92, 451/2000, 1490/2002 and
  2229/2004.
* Art. 3: the application to a rapporteur Member State with a complete dossier, with
  confidentiality and data protection requests.
* Art. 4: the summary dossier of six elements (a) to (f) and the complete dossier.
* Art. 5: the completeness check within 30 days; missing elements to be submitted within no
  more than six months; failing that, a non-inclusion decision, with a new application
  possible at any time.
* Art. 6: publication of four items once completeness is established.

Assumptions: none. Not modelled: the detailed evaluation and peer-review steps of the rest
of the Regulation, which keep the act partial.
-/

namespace EuLaw.Agriculture.ActiveSubstanceAssessment2008

open EuLaw.Time

/-!
## The stages (Arts. 1 and 2)
-/

/-- The four stages of the review programme. -/
inductive Stage where
  | first
  | second
  | third
  | fourth
  deriving DecidableEq, Repr

/-- The source Regulation of each stage. -/
def sourceRegulation : Stage → String
  | .first => "Regulation 3600/92"
  | .second => "Regulation 451/2000"
  | .third => "Regulation 1490/2002"
  | .fourth => "Regulation 2229/2004"

/-- All four stages as a list. -/
def stages : List Stage := [.first, .second, .third, .fourth]

/-- Four stages. -/
theorem stages_count : stages.length = 4 := rfl

/-- The source Regulations are distinct. -/
theorem sources_distinct :
    (stages.map sourceRegulation).eraseDups.length = 4 := by decide

/-- The first stage source. -/
theorem first_source : sourceRegulation .first = "Regulation 3600/92" := rfl

/-!
## The deadlines (Art. 1)
-/

/-- The first-stage deadline, 31 December 2006. -/
def firstDeadline : Date := ⟨2006, 12, 31⟩

/-- The second-stage deadline, 30 September 2007. -/
def secondDeadline : Date := ⟨2007, 9, 30⟩

/-- The third and fourth stage deadline, 31 December 2009. -/
def laterDeadline : Date := ⟨2009, 12, 31⟩

/-- The metalaxyl deadline, 30 June 2010. -/
def metalaxylDeadline : Date := ⟨2010, 6, 30⟩

/-- The deadlines increase with the stage. -/
theorem deadlines_ordered :
    firstDeadline.toDays < secondDeadline.toDays ∧
    secondDeadline.toDays < laterDeadline.toDays ∧
    laterDeadline.toDays < metalaxylDeadline.toDays := by decide

/-!
## The dossier (Arts. 3 and 4)
-/

/-- The six elements of the summary dossier, (a) to (f).
    -/
def summaryElements : List String :=
  ["representative uses", "data points for the substance", "data points for the product",
   "completeness checklist", "reasons why the reports are necessary",
   "assessment of all information"]

/-- Six elements. -/
theorem summary_count : summaryElements.length = 6 := rfl

/-- They are distinct. -/
theorem summary_distinct : summaryElements.eraseDups.length = 6 := by decide

/-- The two dossiers the application includes (Art. 3(1)).
    -/
def dossierKinds : List String := ["summary dossier", "complete dossier"]

/-- Two of them. -/
theorem dossiers_count : dossierKinds.length = 2 := rfl

/-!
## The completeness check (Art. 5)
-/

/-- The check is within 30 days of the application.
    -/
def checkDays : Nat := 30

/-- The missing elements are due within at most six months.
    -/
def missingMaxMonths : Nat := 6

/-- Thirty days is less than six months.
    -/
theorem check_shorter :
    ((⟨2000, 1, 1⟩ : Date).addDays checkDays).toDays <
      ((⟨2000, 1, 1⟩ : Date).addMonths missingMaxMonths).toDays := by decide

/-- The outcome after the missing elements are or are not submitted.
    -/
inductive Outcome where
  | assessmentContinues
  | nonInclusionDecision
  deriving DecidableEq, Repr

/-- The outcome.
    -/
def outcomeOf (submittedInTime : Bool) : Outcome :=
  if submittedInTime then .assessmentContinues else .nonInclusionDecision

/-- Submitted in time, the assessment goes on.
    -/
theorem continues : outcomeOf true = .assessmentContinues := rfl

/-- Otherwise, a non-inclusion decision.
    -/
theorem non_inclusion : outcomeOf false = .nonInclusionDecision := rfl

/-- A new application is possible at any time.
    -/
def mayReapply : Bool := true

/-- It is.
    -/
theorem reapply : mayReapply = true := rfl

/-!
## Publication (Art. 6)
-/

/-- The four published items, (a) to (d).
    -/
def publishedItems : List String :=
  ["name of the active substance", "date of application", "name and address of applicants",
   "rapporteur Member State"]

/-- Four items. -/
theorem published_count : publishedItems.length = 4 := rfl

/-- They are distinct. -/
theorem published_distinct : publishedItems.eraseDups.length = 4 := by decide

end EuLaw.Agriculture.ActiveSubstanceAssessment2008
