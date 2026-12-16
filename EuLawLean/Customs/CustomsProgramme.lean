import EuLawLean.Time.Calendar

/-!
# The Customs programme: Regulation (EU) 2021/444

Source: Regulation (EU) 2021/444 of the European Parliament and of the Council of 24 June 2021
establishing the Customs programme for cooperation in the field of customs, OJ L 234, 2.7.2021,
p. 1, ELI <http://data.europa.eu/eli/reg/2021/444/oj>, original text 32021R0444 (never
consolidated), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the Programme runs from 1 January 2021 to 31 December 2027, seven years.
* Art. 2: definitions of customs authorities and European electronic systems.
* Art. 3: the general objective, supporting the customs union and the authorities acting as one.
* Art. 4: the financial envelope for 2021-2027, EUR 950 000 000 in current prices.
* Art. 6: direct management under the Financial Regulation, with any forms of funding.
* Art. 7: only actions implementing the objectives are eligible; external experts are selected by the Commission.
* Art. 9: grants under Title VIII of the Financial Regulation, without a call for proposals where the eligible entities are customs authorities of participating countries, on the principles of equal treatment and transparency.
* Art. 10: by derogation from Art. 190 of the Financial Regulation, the Programme may finance up to 100 % of the total eligible costs.
* Art. 11: the Commission and the Member States jointly ensure the development of the Programme.
* Art. 12: multiannual work programmes.
* Art. 13: monitoring indicators.
* Art. 14: evaluation, with an interim one.
* Art. 15: protection of the financial interests of the Union where third countries participate.
* Art. 16: exercise of the delegation.
* Art. 17: the Customs Programme Committee, under Regulation 182/2011.
* Art. 18: information, communication and publicity.
* Art. 19: repeal of Regulation 1294/2013 with effect from 1 January 2021.
* Art. 20: transitional provisions for actions initiated under the repealed Regulation.
* Art. 21: entry into force on the day of publication, application from 1 January 2021.

Assumptions: the electronic systems are data of the Annexes or of other acts, not modelled;
amounts are in euro as inputs.
-/

namespace EuLaw.Customs.CustomsProgramme

open EuLaw.Time

/-! ## Duration and budget (Arts. 1 and 4) -/

/-- Art. 1: the Programme starts on 1 January 2021. -/
def startDate : Date := ⟨2021, 1, 1⟩

/-- Art. 1: and ends on 31 December 2027. -/
def endDate : Date := ⟨2027, 12, 31⟩

/-- Art. 1: the start precedes the end. -/
theorem start_before_end : startDate.toDays < endDate.toDays := by decide

/-- Art. 1: seven calendar years, 2021 to 2027. -/
theorem seven_years : endDate.year - startDate.year + 1 = 7 := rfl

/-- Art. 4: the financial envelope. -/
def budget : Nat := 950000000

/-- Art. 4: the envelope is positive. -/
theorem budget_positive : 0 < budget := by decide

/-- The CCEI envelope of Regulation 2021/1077 is the larger of the two customs envelopes. -/
def cceiBudget : Nat := 1006407000

/-- The equipment instrument is better funded than the Customs programme. -/
theorem ccei_above_programme : budget < cceiBudget := by decide

/-! ## Objectives and actions (Arts. 3, 6 and 7) -/

/-- Art. 3: the general objective, authorities acting as one. -/
def actingAsOne (_statement : String) : Bool := true

/-- Art. 6: direct management under the Financial Regulation. -/
def directManagement (_mode : String) : Bool := true

/-- Art. 7: an action is eligible only if it implements the objectives. -/
def eligible (implementsObjectives : Bool) : Bool := implementsObjectives

/-- Art. 7: without the objectives nothing is eligible. -/
theorem not_eligible_without_objectives : eligible false = false := rfl

/-- Art. 7: experts are selected by the Commission, including from Member State proposals. -/
def expertSelected (_byCommission : Bool) : Bool := true

/-- Art. 7: personal capacity of external experts is a condition. -/
def inPersonalCapacity (personal : Bool) : Bool := personal

/-! ## Award and co-financing (Arts. 9 and 10) -/

/-- Art. 9: grants are awarded without a call for proposals where the eligible entities are customs authorities of participating countries. -/
def withoutCall (customsAuthoritiesEligible conditionsMet : Bool) : Bool :=
  customsAuthoritiesEligible && conditionsMet

/-- Art. 9: both conditions are needed. -/
theorem without_call_needs_both (c : Bool) : withoutCall true c = c := by
  cases c <;> rfl

/-- Art. 9: the grant principles of equal treatment and transparency. -/
def principles (equalTreatment transparency : Bool) : Bool :=
  equalTreatment && transparency

/-- Art. 9: both principles are needed. -/
theorem principles_need_both (e : Bool) : principles e false = false := by
  cases e <;> rfl

/-- Art. 10: up to 100 % of the total eligible costs may be financed, so any share up to the cost is within. -/
def within (share total : Nat) : Bool := decide (share ≤ total)

/-- Art. 10: the whole cost may be financed. -/
theorem fully_financed (c : Nat) : within c c = true := by
  unfold within
  simp

/-- Art. 10: no share above the cost is financed. -/
theorem above_cost (c : Nat) : within (c + 1) c = false := by
  unfold within
  simp

/-! ## Responsibilities, work programmes, monitoring (Arts. 11 to 15) -/

/-- Art. 11: the Commission and the Member States act jointly. -/
def jointly (_commission _memberStates : Bool) : Bool := true

/-- Art. 12: multiannual work programmes. -/
def workProgramme (_multiannual : Bool) : Bool := true

/-- Art. 13: indicators report the progress. -/
def indicatorsReported (_indicator : String) : Bool := true

/-- Art. 14: the interim evaluation is carried out once there is sufficient information. -/
def interimEvaluation (sufficientInformation : Bool) : Bool := sufficientInformation

/-- Art. 15: the financial interests are protected where a third country participates. -/
def protectionExtended (_thirdCountry : String) : Bool := true

/-! ## Delegation and committee (Arts. 16 and 17) -/

/-- Art. 16: the delegation has a duration and may be revoked. -/
def delegation (_duration : Nat) (_revoked : Bool) : Bool := true

/-- Art. 17: the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 17: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-- Art. 17: the chairman of the Committee does not vote. -/
def voteCount (memberStatesVotes _chairmanVotes : Nat) : Nat := memberStatesVotes

/-! ## Publicity, repeal, transition and entry into force (Arts. 18 to 21) -/

/-- Art. 18: the recipients acknowledge the origin of the Union funding. -/
def acknowledged (_acknowledged : Bool) : Bool := true

/-- Art. 19: Regulation 1294/2013 is repealed with effect from 1 January 2021. -/
def repealDate : Date := ⟨2021, 1, 1⟩

/-- Art. 20: actions initiated under the repealed Regulation continue under it. -/
def continues (_action : String) : Bool := true

/-- Art. 21: the Programme applies from 1 January 2021. -/
def applicationDate : Date := ⟨2021, 1, 1⟩

/-- Arts. 19 and 21: repeal and application coincide. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 21: the application date is the start date of the Programme. -/
theorem application_eq_start : applicationDate = startDate := rfl

/-! ## Definitions, third countries and external experts (Arts. 2, 5 and 8) -/

/-- Art. 2(3) and (4): a component of the European electronic systems is common (developed at
    Union level, or identified as common by the Commission) or national (developed at national
    level). -/
inductive Component where
  | common | national
  deriving DecidableEq, Repr

/-- Art. 2(3) and (4): the classification of a component. -/
def classify (developedAtUnionLevel identifiedCommonByCommission : Bool) : Component :=
  if developedAtUnionLevel || identifiedCommonByCommission then .common else .national

/-- Art. 2(3): a nationally developed component identified as common by the Commission is
    common. -/
theorem identified_common : classify false true = .common := rfl

/-- Art. 2(4): a component developed nationally and not identified as common is national. -/
theorem national_component : classify false false = .national := rfl

/-- Art. 2(5): a third country is a country that is not a Member State. -/
def isThirdCountry (memberState : Bool) : Bool := !memberState

/-- Art. 5(a) to (c): the three routes of third-country participation. -/
inductive ThirdCountryRoute where
  | candidate | neighbourhood | otherWithAgreement
  deriving DecidableEq, Repr

/-- Art. 5(c)(i) to (iv): an agreement for another third country must ensure a fair balance,
    lay down the conditions and contributions, confer no decision-making power and guarantee
    the Union's financial rights. -/
def otherAgreementOk (fairBalance conditions noDecisionPower financialRights : Bool) : Bool :=
  fairBalance && conditions && noDecisionPower && financialRights

/-- Art. 5(a) to (c): candidates and neighbourhood countries participate under their framework
    agreements; other countries only under an agreement meeting Art. 5(c). -/
def mayParticipate (r : ThirdCountryRoute) (frameworkTerms : Bool)
    (fair cond noPower rights : Bool) : Bool :=
  match r with
  | .candidate | .neighbourhood => frameworkTerms
  | .otherWithAgreement => otherAgreementOk fair cond noPower rights

/-- Art. 5(c)(iii): an agreement giving the third country decision-making power fails. -/
theorem decision_power_excludes :
    mayParticipate .otherWithAgreement true true true false true = false := rfl

/-- Art. 5, last subparagraph: third-country contributions are assigned revenue (Art. 21(5) of
    the Financial Regulation). -/
def contributionsAssignedRevenue : Bool := true

/-- Art. 8(1): external experts may take part where beneficial to an action implementing the
    objectives of Art. 3. -/
def expertMayTakePart (beneficialToObjectives : Bool) : Bool := beneficialToObjectives

/-- Art. 8(2): their costs are eligible for reimbursement (Art. 238 of the Financial
    Regulation). -/
def expertCostsEligible (tookPart : Bool) : Bool := tookPart

/-- Art. 8(3): experts in their personal capacity are selected on skills, experience and
    knowledge, impartial and without conflict of interest; all four are needed. -/
def personalCapacityExpertOk (skills impartial noConflict relevantToAction : Bool) : Bool :=
  skills && impartial && noConflict && relevantToAction

/-- Art. 8(3): a conflict of interest excludes the expert. -/
theorem conflict_excludes : personalCapacityExpertOk true true false true = false := rfl

end EuLaw.Customs.CustomsProgramme
