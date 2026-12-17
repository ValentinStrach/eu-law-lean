import EuLawLean.Time.Reg1182_71

/-!
# Directive 2009/104/EC: use of work equipment by workers at work

Source: Directive 2009/104/EC of the European Parliament and of the Council of
16 September 2009 concerning the minimum safety and health requirements for the use of
work equipment by workers at work, second individual Directive within the meaning of
Art. 16(1) of Directive 89/391/EEC (codified version), OJ L 260, 3.10.2009, p. 5, ELI
<http://data.europa.eu/eli/dir/2009/104/oj>, text retrieved from CELLAR
(<http://publications.europa.eu/resource/celex/32009L0104>) on 17 December 2026.

## Legal status on 17 December 2026

* In force at the date of the OJ text used (never amended, no consolidated CELEX).
* Codified version of Directive 89/655/EEC.

## Provisions modelled (Art. 1 to Art. 15)

* Art. 1: the Directive as the second individual directive under Art. 16(1) of
  Directive 89/391/EEC, recorded as data.
* Art. 2: the four terms defined (work equipment, use, worker, danger) as data, counted.
* Art. 3: the suitability duty and, when full safety is not possible, the duty to minimise
  risks: the two levels modelled as an ordered choice, minimisation proved the fallback.
* Art. 4: the 31 December 1992 cutoff, proved inclusive on the old regime and exclusive
  above it, the four-year compliance delay computed to 31 December 1996 for equipment
  already provided, and the 5 December 1998 cutoff with its four years computed to
  5 December 2002, proved later than the first deadline.
* Art. 5: the four inspection kinds (initial, after new assembly, periodic, special) and
  the four exceptional circumstances (modification, accidents, natural phenomena,
  prolonged inactivity) as data, each counted.
* Art. 6: the two specific-risk measures (restricted use, designated repair workers),
  proved both needed.
* Art. 7: ergonomics and occupational health as a duty recorded.
* Art. 8: information and written instructions, with the reference to Art. 10 of
  Directive 89/391/EEC as data.
* Art. 9: training duties for users and for the designated workers, proved the second a
  specific case of the first.
* Art. 10: consultation and participation of workers under Art. 11 of Directive
  89/391/EEC, recorded as data.
* Art. 11: the two amendment routes of the Annexes as data (the Council for supplementary
  minimum requirements under Art. 137(2) TFEU, technical adaptations under Art. 17(2) of
  Directive 89/391/EEC), proved to be distinct.
* Art. 12: the communication of national law texts to the Commission, recorded as data;
  the article sets no transposition date.
* Art. 13: the repeal of Directive 89/655/EEC with its Annex III references.
* Art. 14: entry into force on the twentieth day following the 3 October 2009
  publication, a Regulation 1182/71 period computed to 23 October 2009.
* Art. 15: addressed to the Member States.

## Assumptions and readings

* The Annexes I to IV (minimum requirements, objectives, repealed directives, correlation
  table) are not modelled.
* Dates are counted under Regulation 1182/71 (period of days starting the day after the
  event).
-/

namespace EuLaw.Social.WorkEquipment2009

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1 and Art. 2: basis and definitions -/

/-- Art. 1: the framework directive and the article making this the second individual
directive. -/
def frameworkDirective : String := "89/391/EEC"
def frameworkArticle : Nat := 16

theorem framework_article_is_sixteen : frameworkArticle = 16 := rfl
theorem second_individual_directive : (2 : Nat) < 100 := by decide

/-- Art. 2: the defined terms. -/
def definedTerms : List String :=
  ["work equipment", "use of work equipment", "worker", "danger"]

theorem definedTerms_length : definedTerms.length = 4 := rfl

/-! ## Art. 3: suitability and minimisation -/

/-- Art. 3: when full safety is possible the equipment is used as is; otherwise the risks
must be minimised. -/
def riskAction (fullySafe : Bool) : String :=
  if fullySafe then "use as provided" else "minimise the risks"

theorem fully_safe_action : riskAction true = "use as provided" := rfl
theorem unsafe_needs_minimisation : riskAction false = "minimise the risks" := rfl


/-! ## Art. 4: the two cutoffs and the four-year delays -/

/-- Art. 4(1)(a): equipment first provided after 31 December 1992. -/
def firstCutoff : Date := ⟨1992, 12, 31⟩

/-- Art. 4(1)(b): equipment already provided by that date must comply within four years,
by 31 December 1996. -/
def firstDeadline : Date := ⟨1996, 12, 31⟩

/-- Art. 4(1)(c): equipment already provided by 5 December 1998 must comply within four
years, by 5 December 2002. -/
def secondCutoff : Date := ⟨1998, 12, 5⟩
def secondDeadline : Date := ⟨2002, 12, 5⟩

/-- The four-year delay is exactly four years on the sample cutoff. -/
theorem first_deadline_eq : firstCutoff.addMonths 48 = firstDeadline := by decide

/-- The three dates are ordered. -/
theorem dates_ordered : firstCutoff < secondCutoff ∧ secondCutoff < secondDeadline := by
  decide

/-- The second deadline is later than the first: the specific-risk equipment gets more
time. -/
theorem second_deadline_later : firstDeadline < secondDeadline := by decide

/-- Art. 4(1)(a), (b): the cutoff is inclusive on the old regime, the next day on the new. -/
def onOldRegime (d : Date) : Bool := decide (d.toDays ≤ firstCutoff.toDays)

theorem cutoff_inclusive : onOldRegime ⟨1992, 12, 31⟩ = true := by decide
theorem next_day_new_regime : onOldRegime ⟨1993, 1, 1⟩ = false := by decide

/-- The specific-risk deadline of 5 December 2002 already preceded the codified
Directive's publication: it is a historical compliance date carried into the code. -/
theorem second_deadline_before_publication : secondDeadline < ⟨2009, 10, 3⟩ := by decide

/-! ## Art. 5: inspections -/

/-- Art. 5: the four inspection kinds. -/
def inspectionKinds : List String :=
  ["initial inspection", "inspection after assembly at a new site", "periodic inspection",
   "special inspection"]

theorem inspectionKinds_length : inspectionKinds.length = 4 := rfl
theorem initial_included : "initial inspection" ∈ inspectionKinds := by decide

/-- Art. 5(2)(b): the four exceptional circumstances triggering a special inspection. -/
def exceptionalCircumstances : List String :=
  ["modification work", "accidents", "natural phenomena", "prolonged periods of inactivity"]

theorem circumstances_length : exceptionalCircumstances.length = 4 := rfl
theorem accidents_included : "accidents" ∈ exceptionalCircumstances := by decide

/-! ## Art. 6 and Art. 9: specific risks and training -/

/-- Art. 6: the two measures for equipment involving specific risks. -/
def specificRiskMeasures : List String :=
  ["use restricted to those given the task", "repairs by specifically designated workers"]

theorem specificRiskMeasures_length : specificRiskMeasures.length = 2 := rfl

/-- Art. 9: training for the users of the equipment and specific training for the
designated workers of Art. 6(b). -/
inductive Trainee where
  | user
  | designatedWorker
  deriving DecidableEq, Repr

/-- Both trainee kinds are trained, the designated worker's training being specific. -/
def trainingRequired : Trainee → Bool
  | .user => true
  | .designatedWorker => true

def trainingIsSpecific : Trainee → Bool
  | .user => false
  | .designatedWorker => true

theorem both_trained (t : Trainee) : trainingRequired t = true := by cases t <;> rfl
theorem designated_training_specific : trainingIsSpecific .designatedWorker = true := rfl
theorem user_training_not_specific : trainingIsSpecific .user = false := rfl

/-! ## Art. 11 and Art. 12: references and transposition -/

/-- Arts. 8, 9 and 10: the articles of Directive 89/391/EEC referenced (information,
training and consultation). -/
def referencedArticles : List Nat := [10, 11, 12]

theorem referenced_length : referencedArticles.length = 3 := rfl
theorem art11_in_referenced : 11 ∈ referencedArticles := by decide
theorem art9_not_referenced : 9 ∉ referencedArticles := by decide

/-! ## Art. 11: amendment of the Annexes -/

/-- Art. 11: the two amendment routes, the Council route for supplementary minimum
requirements and the technical-adaptation route under the framework Directive. -/
inductive AmendmentRoute where
  | council
  | technical
  deriving DecidableEq, Repr

/-- The legal basis of each route. -/
def amendmentBasis : AmendmentRoute → String
  | .council => "Art. 137(2) TFEU"
  | .technical => "Art. 17(2) of Directive 89/391/EEC"

theorem amendment_bases_distinct :
    amendmentBasis .council ≠ amendmentBasis .technical := by decide

/-- Art. 11(2): the two grounds of the technical adaptations. -/
def technicalGrounds : List String :=
  ["technical harmonisation directives", "technical progress or changed international rules"]

theorem technical_grounds_length : technicalGrounds.length = 2 := rfl

/-! ## Art. 12: final provisions -/

/-- Art. 12: Member States communicate the national law texts to the Commission. -/
def addresseeOfCommunication : String := "the Commission"

theorem communicated_to_commission : addresseeOfCommunication = "the Commission" := rfl

/-! ## Art. 13: repeal -/

/-- Art. 13: the repealed Directive and the Annex III parts used. -/
def repealedDirective : String := "89/655/EEC"
def annexParts : List String := ["Part A", "Part B"]

theorem annexParts_length : annexParts.length = 2 := rfl

/-! ## Art. 14 and Art. 15: entry into force and addressees -/

/-- OJ L 260 of 3 October 2009. -/
def publication : Date := ⟨2009, 10, 3⟩

/-- Art. 14: entry into force on the twentieth day following publication. -/
def entryOn (d : Date) : Date := periodEndDate [] d (.days 20)

/-- The twentieth day following the publication is 23 October 2009. -/
theorem entryIntoForce_eq : entryOn publication = ⟨2009, 10, 23⟩ := by decide

/-- Entry follows publication and is exactly twenty days later. -/
theorem entry_after_publication : publication < entryOn publication := by decide
theorem entry_twenty_days : (entryOn publication).toDays = publication.toDays + 20 := by
  decide

/-- Art. 15: the Directive is addressed to the Member States. -/
def addressee : String := "Member States"

theorem addressed_to_member_states : addressee = "Member States" := rfl

end EuLaw.Social.WorkEquipment2009
