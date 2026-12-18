import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Suspension of customs duties for products from Malta and Turkey (1995):
Council Regulation (EC) No 3010/95

Source: Council Regulation (EC) No 3010/95 of 18 December 1995 totally or partially
suspending the customs duties applicable to certain products falling within Chapters 1 to
24 and Chapter 27 of the Combined Nomenclature originating in Malta and Turkey (1995),
OJ L 314, 28.12.1995, p. 1, ELI <http://data.europa.eu/eli/reg/1995/3010/oj>, original text
(never consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: from 1 January to 31 December 1995, the products of Chapters 1 to 24 originating
  in Malta and Turkey (Annexes I and II) and the petroleum products refined in Turkey of
  Chapter 27 (Annex III) are accepted at the customs duties indicated.
* Art. 2: the rules of origin are those of the association agreements with Malta and
  Turkey, with the administrative cooperation of Decision No 5/72.
* Art. 3: the duties may be reintroduced in full or in part on material injury or threat
  of material injury to Community producers, also when limited to a single Community
  region.
* Art. 4: the Commission reintroduces the duties by regulation under the Art. 6(2)
  procedure.
* Art. 5: implementing provisions by that procedure, which may not carry over, amend the
  timetables, transfer quantities, open new quotas or affect certificate-administered
  quotas.
* Art. 6: the Customs Code Committee; three months of deferral when the measures are not in
  accordance with its opinion, the Council deciding by qualified majority.
* Art. 7: the Commission ensures the application in close cooperation with the Member
  States.
* Art. 8: entry into force on the third day following publication (28 December 1995, so
  31 December 1995), application from 1 January 1995, so retroactively.

Assumptions: none. Not modelled: the product lists and duty rates of Annexes I to III, and
the weighted majority of Art. 148(2) of the Treaty.
-/

namespace EuLaw.Customs.MaltaTurkeySuspension

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and period (Art. 1) -/

/-- The two beneficiary countries (Art. 1). -/
inductive Country where
  | malta
  | turkey
  deriving DecidableEq, Repr

/-- Two countries. -/
theorem countries_count : [Country.malta, Country.turkey].length = 2 := rfl

/-- They are distinct. -/
theorem countries_distinct : Country.malta ≠ Country.turkey := by decide

/-- Art. 1: Chapters 1 to 24 are covered; Chapter 27 only for petroleum products refined in
    Turkey and listed in Annex III. -/
def chapterCovered (chapter : Nat) (annexIII : Bool) : Bool :=
  (chapter >= 1 && chapter <= 24) || (annexIII && decide (chapter = 27))

/-- Chapter 1 is covered. -/
theorem chapter_1_covered : chapterCovered 1 false = true := by decide

/-- Chapter 24 is the last covered one. -/
theorem chapter_24_covered : chapterCovered 24 false = true := by decide

/-- Chapter 25 is not. -/
theorem chapter_25_not : chapterCovered 25 false = false := by decide

/-- Chapter 27 needs an Annex III product. -/
theorem chapter_27_not_without_annex : chapterCovered 27 false = false := by decide

/-- With one it is covered. -/
theorem chapter_27_with_annex : chapterCovered 27 true = true := by decide

/-- Chapter 28 is not, even as an Annex III product. -/
theorem chapter_28_not : chapterCovered 28 true = false := by decide

/-- The quota period, 1 January 1995. -/
def periodStart : Date := ⟨1995, 1, 1⟩

/-- Its end, 31 December 1995. -/
def periodEnd : Date := ⟨1995, 12, 31⟩

/-- The 1995 period has 365 days. -/
theorem period_days : periodEnd.toDays - periodStart.toDays + 1 = 365 := by decide

/-! ## Origin (Art. 2) -/

/-- Art. 2: the association agreement whose origin rules apply to each country. -/
def originAgreement : Country → String
  | .malta => "EEC-Malta Association Agreement"
  | .turkey => "EEC-Turkey Association Agreement"

/-- Malta follows its own agreement. -/
theorem malta_agreement :
    originAgreement .malta = "EEC-Malta Association Agreement" := rfl

/-- Turkey follows its own. -/
theorem turkey_agreement :
    originAgreement .turkey = "EEC-Turkey Association Agreement" := rfl

/-! ## Reintroduction of the duties (Arts. 3 and 4) -/

/-- Art. 3: the duties may be reintroduced on material injury or threat of it. -/
def mayReintroduce (injury threat : Bool) : Bool :=
  injury || threat

/-- Injury is a ground. -/
theorem injury_ground : mayReintroduce true false = true := rfl

/-- Threat of injury is a ground. -/
theorem threat_ground : mayReintroduce false true = true := rfl

/-- Neither, no reintroduction. -/
theorem no_ground : mayReintroduce false false = false := rfl

/-- Art. 3: the injury may be limited to a single Community region, both scopes being
    covered. -/
def injuryScopes : List String := ["the Community", "a single Community region"]

/-- Two scopes. -/
theorem injuryScopes_count : injuryScopes.length = 2 := rfl

/-! ## Limits of the implementing powers (Art. 5) -/

/-- The measures of Art. 5. -/
inductive Measure where
  | technicalAdaptation
  | carryOver
  | amendTimetable
  | transfer
  | openNewQuota
  | importCertificateLegislation
  deriving DecidableEq, Repr

/-- Art. 5(2): the measures the Commission may not adopt. -/
def forbiddenMeasures : List Measure :=
  [.carryOver, .amendTimetable, .transfer, .openNewQuota, .importCertificateLegislation]

/-- Five forbidden measures. -/
theorem forbidden_count : forbiddenMeasures.length = 5 := rfl

/-- They are distinct. -/
theorem forbidden_distinct : forbiddenMeasures.eraseDups.length = 5 := by decide

/-- Art. 5: a measure is adoptable unless forbidden. -/
def mayAdopt (m : Measure) : Bool :=
  !(decide (m ∈ forbiddenMeasures))

/-- No carry-over. -/
theorem carryOver_forbidden : mayAdopt .carryOver = false := by decide

/-- No new quota. -/
theorem newQuota_forbidden : mayAdopt .openNewQuota = false := by decide

/-- Technical adaptation is allowed. -/
theorem adaptation_allowed : mayAdopt .technicalAdaptation = true := by decide

/-! ## The committee (Art. 6) -/

/-- Art. 6(2): three months of deferral when the measures are not in accordance with the
    committee opinion. -/
def deferMonths (inAccordanceWithOpinion : Bool) : Nat :=
  if inAccordanceWithOpinion then 0 else 3

/-- Three months. -/
theorem defer_three : deferMonths false = 3 := rfl

/-- None when the opinion agrees. -/
theorem no_defer : deferMonths true = 0 := rfl

/-! ## Entry into force and application (Art. 8) -/

/-- Published on 28 December 1995 (OJ L 314). -/
def publishedOn : Date := ⟨1995, 12, 28⟩

/-- Art. 8: application from 1 January 1995. -/
def appliesFrom : Date := ⟨1995, 1, 1⟩

/-- Art. 8: entry on the third day following publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some (.nthDayFollowing 3))

/-- Three days after the publication day. -/
theorem entry_offset (d : Date) : (entryOn d).toDays = d.toDays + 3 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d (.nthDayFollowing 3) 3 rfl

/-- The date of entry into force. -/
def inForceOn : Date := entryOn publishedOn

/-- In force on 31 December 1995. -/
theorem inForceOn_eq : inForceOn = ⟨1995, 12, 31⟩ := by decide

/-- The application date precedes publication: the Regulation applies retroactively. -/
theorem retroactive : appliesFrom.toDays < publishedOn.toDays := by decide

/-- And it precedes the entry into force by almost a year. -/
theorem application_before_entry : appliesFrom.toDays < inForceOn.toDays := by decide

end EuLaw.Customs.MaltaTurkeySuspension
