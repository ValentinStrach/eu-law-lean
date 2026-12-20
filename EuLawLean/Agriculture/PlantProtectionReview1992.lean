import EuLawLean.Time.Calendar

/-!
# Assessment programme for plant protection active substances:
Commission Regulation (EEC) No 3600/92

Source: Commission Regulation (EEC) No 3600/92 of 11 December 1992 laying down the detailed
rules for the implementation of the first stage of the programme of work referred to in
Article 8(2) of Council Directive 91/414/EEC, OJ L 366, 15.12.1992, p. 10, ELI
<http://data.europa.eu/eli/reg/1992/3600/oj>, consolidated version of 10 May 2008
(`01992R3600-20080510`), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the first stage assesses the substances of Annex I with a view to their inclusion
  in Annex I to Directive 91/414.
* Art. 2: the definitions, including "producers" and the Standing Committee on Plant
  Health.
* Art. 3: the Member States designate a coordinating authority.
* Art. 4: producers notify within six months of entry into force; if no producer notifies,
  a Member State may do so within six months of being informed; if nobody does, a decision
  not to include the substance may be taken.
* Art. 5: the list of substances adopted for assessment and a rapporteur Member State for
  each, with the dossier deadline, generally twelve months, and the elements the
  regulation must give.

Assumptions: none. Not modelled: Annex I's list of substances and Annex II's notification
form, and Arts. 6 to 10, which keep the act partial.
-/

namespace EuLaw.Agriculture.PlantProtectionReview1992

open EuLaw.Time

/-!
## Notification (Art. 4)
-/

/-- The notification window, six months after entry into force.
    -/
def notificationDeadline (entry : Date) : Date :=
  entry.addMonths 6

/-- The deadline never precedes the entry into force.
    -/
theorem deadline_after {d : Date} (hd : d.Valid) : d.toDays ≤ (notificationDeadline d).toDays :=
  Date.toDays_le_addMonths hd 6

/-- Who may notify.
    -/
inductive Notifier where
  | producer
  | memberState
  | nobody
  deriving DecidableEq, Repr

/-- Whether the programme may go on for a notifier. -/
def mayProceed : Notifier → Bool
  | .producer => true
  | .memberState => true
  | .nobody => false

/-- A producer may.
    -/
theorem producer_may : mayProceed .producer = true := rfl

/-- A Member State may if no producer did.
    -/
theorem memberState_may : mayProceed .memberState = true := rfl

/-- Nobody, no.
    -/
theorem nobody_may_not : mayProceed .nobody = false := rfl

/-- With nobody, a decision not to include the substance may be taken.
    -/
def exclusionPossible (n : Notifier) : Bool :=
  !(mayProceed n)

/-- For nobody, yes.
    -/
theorem exclusion_nobody : exclusionPossible .nobody = true := rfl

/-- For a producer, no.
    -/
theorem no_exclusion_producer : exclusionPossible .producer = false := rfl

/-!
## Assessment (Art. 5)
-/

/-- The dossier compilation period, generally twelve months.
    -/
def dossierMonths : Nat := 12

/-- One year.
    -/
theorem dossier_year : dossierMonths = 12 := rfl

/-- A rapporteur is designated for each substance: for three substances, three.
    -/
def rapporteurs (substances : Nat) : Nat :=
  substances

/-- Three substances give three rapporteurs.
    -/
theorem three_rapporteurs : rapporteurs 3 = 3 := rfl

/-- Similar substances may be grouped.
    -/
def mayGroup (similarStructure : Bool) : Bool :=
  similarStructure

/-- Grouping is possible for similar ones.
    -/
theorem group_similar : mayGroup true = true := rfl

/-- And not for dissimilar ones.
    -/
theorem no_group : mayGroup false = false := rfl

/-- The elements the regulation must give for each substance (Art. 5(4)), as read.
    -/
def entryElements : List String :=
  ["names of the notifying producers or Member States", "rapporteur Member State",
   "deadline for the dossier"]

/-- Three of them.
    -/
theorem elements_count : entryElements.length = 3 := rfl

/-!
## The committee (Art. 2)
-/

/-- The committee assisting the Commission.
    -/
def committee : String := "Standing Committee on Plant Health"

/-- As stated.
    -/
theorem committee_eq : committee = "Standing Committee on Plant Health" := rfl

/-- The decisions are adopted under Art. 19 of the Directive.
    -/
def procedureArticle : String := "Article 19 of Directive 91/414"

/-- As stated.
    -/
theorem procedure_eq : procedureArticle = "Article 19 of Directive 91/414" := rfl

end EuLaw.Agriculture.PlantProtectionReview1992
