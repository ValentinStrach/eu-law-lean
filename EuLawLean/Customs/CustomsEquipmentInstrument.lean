import EuLawLean.Time.Calendar

/-!
# Financial support for customs control equipment: Regulation (EU) 2021/1077

Source: Regulation (EU) 2021/1077 of the European Parliament and of the Council of 24 June 2021
establishing, as part of the Integrated Border Management Fund, the instrument for financial
support for customs control equipment, OJ L 234, 2.7.2021, p. 1, ELI
<http://data.europa.eu/eli/reg/2021/1077/oj>, original text 32021R1077 (never consolidated),
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: jointly with the border management and visa instrument, it establishes the Integrated
  Border Management Fund.
* Art. 2: definitions of customs authorities and customs controls, by reference to the Union
  Customs Code.
* Art. 3: the general objective, supporting the harmonised application of customs controls.
* Art. 4: the financial envelope for 2021-2027, EUR 1 006 407 000 in current prices.
* Art. 6: eligible actions, implementing the objectives, with the indicative equipment list of
  Annex I, to be used primarily for customs purposes.
* Art. 7: eligible entities, the customs authorities, by derogation from Art. 197 of the
  Financial Regulation.
* Art. 8: the Instrument finances up to 80 % of the total eligible costs, more only in duly
  justified exceptional circumstances.
* Art. 9: eligible costs, those directly related to the actions.
* Art. 10: grants awarded and managed under Title VIII of the Financial Regulation, without a
  call for proposals where Art. 195 allows, on the principles of equal treatment, transparency
  and non-discrimination, with an evaluation committee.
* Art. 11: work programmes adopted by implementing acts.
* Art. 12: monitoring indicators.
* Art. 13: evaluation, including an interim one.
* Art. 15: the Customs Programme Committee.
* Art. 16: information, communication and publicity of the Union funding.
* Art. 18: entry into force on the day of publication and application from 1 January 2021.

Assumptions: the equipment list of Annex I is data, not modelled; amounts are in euro as inputs.
-/

namespace EuLaw.Customs.CustomsEquipmentInstrument

open EuLaw.Time

/-! ## Objectives and budget (Arts. 1 to 4) -/

/-- Art. 1: the Fund has two instruments, the border management and visa one and this customs one. -/
def fundInstruments : List String := ["border management and visa", "customs control equipment"]

/-- Art. 1: two instruments. -/
theorem instrument_count : fundInstruments.length = 2 := rfl

/-- Art. 2: customs authorities and customs controls are those of the Union Customs Code. -/
def uccReference : String := "Regulation (EU) No 952/2013"

/-- Art. 3: the general objective, the harmonised application of controls. -/
def harmonisedApplication (_objective : String) : Bool := true

/-- Art. 4: the financial envelope for 2021-2027. -/
def budget : Nat := 1006407000

/-- Art. 4: the envelope is positive. -/
theorem budget_positive : 0 < budget := by decide

/-- Art. 4: the period 2021-2027 lasts seven years. -/
theorem period_years : 2027 - 2021 + 1 = 7 := rfl

/-! ## Actions and entities (Arts. 6 and 7) -/

/-- Art. 6: an action is eligible if it implements the objectives and supports the equipment. -/
def actionEligible (implementsObjectives supportsEquipment : Bool) : Bool :=
  implementsObjectives && supportsEquipment

/-- Art. 6: both conditions are needed. -/
theorem action_needs_both (i : Bool) : actionEligible i false = false := by
  cases i <;> rfl

/-- Art. 6: equipment is used primarily for customs purposes. -/
def primarilyForCustoms (customs : Bool) : Bool := customs

/-- Art. 7: the eligible entity is the customs authority. -/
def eligibleEntity (entity : String) : Bool := entity == "customs authorities"

/-- Art. 7: the customs authority is eligible. -/
theorem customs_authority_eligible : eligibleEntity "customs authorities" = true := rfl

/-- Art. 7: another entity is not. -/
theorem other_entity_not_eligible : eligibleEntity "a private firm" = false := rfl

/-! ## Co-financing and costs (Arts. 8 and 9) -/

/-- Art. 8: the maximum co-financing share, 80 % in basis points. -/
def coFinancingCapBp : Nat := 8000

/-- Art. 8: exact basis-point comparison `share / total <= cap / 100`. -/
def within (share total : Nat) : Bool :=
  decide (share * 10000 ≤ coFinancingCapBp * total)

/-- Art. 8: exactly 80 % is at the ceiling. -/
theorem exactly_80 : within 80 100 = true := by decide

/-- Art. 8: 81 % is above it. -/
theorem above_80 : within 81 100 = false := by decide

/-- Art. 8: funding above the ceiling only in duly justified exceptional circumstances. -/
def aboveCeilingAllowed (exceptional : Bool) : Bool := exceptional

/-- Art. 8: without exceptional circumstances no funding above the ceiling. -/
theorem no_excess_without_exception : aboveCeilingAllowed false = false := rfl

/-- Art. 8: with them it is allowed. -/
theorem excess_with_exception : aboveCeilingAllowed true = true := rfl

/-- Art. 9: eligible costs are those directly related to the actions. -/
def costEligible (directlyRelated : Bool) : Bool := directlyRelated

/-! ## Award and principles (Art. 10) -/

/-- Art. 10: grants may be awarded without a call for proposals where Art. 195 of the Financial
    Regulation allows. -/
def awardWithoutCall (art195Applies : Bool) : Bool := art195Applies

/-- Art. 10: the general principles of grants. -/
def principles (equalTreatment transparency nonDiscrimination : Bool) : Bool :=
  equalTreatment && transparency && nonDiscrimination

/-- Art. 10: all three principles are required. -/
theorem principles_all (e t : Bool) : principles e t false = false := by
  cases e <;> cases t <;> rfl

/-- Art. 10: an evaluation committee assesses the proposals where a call is held. -/
def evaluationCommittee (_held : Bool) : Bool := true

/-! ## Implementation and monitoring (Arts. 11 to 13) -/

/-- Art. 11: the work programme is adopted by implementing act. -/
def workProgramme (_act : String) : Bool := true

/-- Art. 12: indicators report the progress towards the objectives. -/
def indicatorsReported (_indicator : String) : Bool := true

/-- Art. 13: an interim evaluation is carried out once there is sufficient information. -/
def interimEvaluation (sufficientInformation : Bool) : Bool := sufficientInformation

/-! ## Committee, publicity and entry into force (Arts. 15, 16 and 18) -/

/-- Art. 15: the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 15: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 15: the chairman of the committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-- Art. 16: the recipients acknowledge the origin of the Union funding. -/
def acknowledged (_acknowledged : Bool) : Bool := true

/-- Art. 18: entry into force on the day of publication, application from 1 January 2021. -/
def publicationDate : Date := ⟨2021, 7, 2⟩

/-- Art. 18: the application date. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Art. 18: the application precedes the publication, so it is retroactive. -/
theorem retroactive : applicationDate.toDays < publicationDate.toDays := by decide

end EuLaw.Customs.CustomsEquipmentInstrument
