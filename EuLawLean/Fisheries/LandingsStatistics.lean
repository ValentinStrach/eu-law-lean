import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.DelegationClause

/-!
# Statistics on landings of fishery products: Regulation (EC) No 1921/2006

Source: Regulation (EC) No 1921/2006 of the European Parliament and of the Council of
12 December 2006 on the submission of statistical data on landings of fishery products in Member
States and repealing Council Regulation (EEC) No 1382/91, OJ L 403, 30.12.2006, p. 1, ELI
<http://data.europa.eu/eli/reg/2006/1921/oj>, consolidated text 02006R1921-20140110, retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: definitions, Community fishing vessels, landings, unit value.
* Art. 2: each Member State submits annually the data on fishery products landed on its territory
  by Community and EFTA vessels.
* Art. 3: total landings on national territory, sampling techniques possible.
* Art. 4: total quantities and unit values for the reference calendar year, with defined
  variables.
* Art. 5: annual submission in the Annex I format, with the codes of Annexes II and III.
* Art. 6: the detailed methodological report by 19 January 2008.
* Art. 7: transitional periods of not more than three years.
* Art. 8: derogations where the burden is disproportionate.
* Arts 9 and 10a: delegated acts, technical amendments to the Annexes, the exercise of the
  delegation.
* Art. 10: the assessment report by 19 January 2010 and every three years thereafter.
* Art. 11: the European Statistical System Committee.
* Art. 12: repeal of Regulation 1382/91.
* Art. 13: entry into force on the twentieth day following publication.

Assumptions: the variables and codes of the Annexes are data; quantities and values are inputs.
-/

namespace EuLaw.Fisheries.LandingsStatistics

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope (Arts. 2 and 3) -/

/-- Art. 2(1): landings by Community and EFTA fishing vessels are covered. -/
def vesselCovered (community efta : Bool) : Bool :=
  community || efta

/-- Art. 2(1): a Community vessel is covered. -/
theorem community_covered : vesselCovered true false = true := rfl

/-- Art. 2(1): an EFTA vessel is covered. -/
theorem efta_covered : vesselCovered false true = true := rfl

/-- Art. 2(1): a third-country vessel is not. -/
theorem third_country_not_covered : vesselCovered false false = false := rfl

/-- Art. 3(1): the data cover the total landings on national territory. -/
def nationalTotal (landings : List Nat) : Nat :=
  landings.foldl (· + ·) 0

/-- Art. 3(1): the total of three landings. -/
theorem total_example : nationalTotal [10, 20, 12] = 42 := rfl

/-- Art. 3(2): sampling techniques are possible. -/
def samplingPossible (_structuralCharacteristics : Bool) : Bool := true

/-! ## The statistical data (Art. 4) -/

/-- Art. 4: the unit value of a quantity is its value divided by the quantity, or zero for a zero
    quantity. -/
def unitValue (value quantity : Nat) : Nat :=
  if quantity = 0 then 0 else value / quantity

/-- Art. 4: a zero quantity gives a zero unit value, without division by zero. -/
theorem unit_value_zero (v : Nat) : unitValue v 0 = 0 := by
  unfold unitValue
  simp

/-- Art. 4: a value of 100 for 10 tonnes is a unit value of 10. -/
theorem unit_value_example : unitValue 100 10 = 10 := by decide

/-- Art. 4: with a positive quantity the unit value is the quotient. -/
theorem unit_value_pos (v q : Nat) (h : q ≠ 0) : unitValue v q = v / q := by
  unfold unitValue
  simp [h]

/-! ## Submission and methodology (Arts. 5 and 6) -/

/-- Art. 5: the data are submitted annually, one submission per reference year. -/
def submissions (years : Nat) : Nat := years

/-- Art. 5: three years give three submissions. -/
theorem three_submissions : submissions 3 = 3 := rfl

/-- Art. 6: the methodological report is due by 19 January 2008. -/
def methodologyLimit : Date := ⟨2008, 1, 19⟩

/-- Art. 6: the report date is in 2008. -/
theorem methodology_year : methodologyLimit.year = 2008 := rfl

/-- Art. 6: a report on 19 January 2008 is in time. -/
def reportedBy (d : Date) : Bool := decide (d.toDays ≤ methodologyLimit.toDays)

/-- Art. 6: on the limit day it is in time. -/
theorem on_limit : reportedBy ⟨2008, 1, 19⟩ = true := by decide

/-- Art. 6: the next day it is late. -/
theorem late : reportedBy ⟨2008, 1, 20⟩ = false := by decide

/-! ## Transitions and derogations (Arts. 7 and 8) -/

/-- Art. 7: a transitional period of not more than three years. -/
def transitionValid (years : Nat) : Bool := decide (years ≤ 3)

/-- Art. 7: three years are admissible. -/
theorem three_ok : transitionValid 3 = true := by decide

/-- Art. 7: four are not. -/
theorem four_not : transitionValid 4 = false := by decide

/-- Art. 8: a derogation is requested where the burden is disproportionate. -/
def derogationRequested (disproportionate : Bool) : Bool := disproportionate

/-! ## Delegation, assessment and committee (Arts. 9 to 11) -/

/-- Art. 9: delegated acts amend the Annexes technically. -/
def delegatedAct (_act : String) : Bool := true

/-- Art. 10: the assessment is three-yearly from 2010. -/
def assessmentBaseYear : Nat := 2010

/-- Art. 10: the period of the assessments. -/
def assessmentPeriodYears : Nat := 3

/-- Art. 10: the n-th assessment year. -/
def assessmentYear (n : Nat) : Nat := assessmentBaseYear + assessmentPeriodYears * n

/-- Art. 10: the first assessment is in 2010. -/
theorem assessment_2010 : assessmentYear 0 = 2010 := rfl

/-- Art. 10: the second in 2013. -/
theorem assessment_2013 : assessmentYear 1 = 2013 := rfl

/-- Art. 10: the assessments are three years apart. -/
theorem assessments_spaced (n : Nat) : assessmentYear (n + 1) = assessmentYear n + 3 := by
  unfold assessmentYear assessmentBaseYear assessmentPeriodYears
  omega

/-- Art. 11: the committee follows the examination procedure of Regulation 182/2011. -/
def examinationArticle : Nat := 5

/-- Art. 11: the procedure is that of Art. 5. -/
theorem examination_art5 : examinationArticle = 5 := rfl

/-! ## Repeal and entry into force (Arts. 12 and 13) -/

/-- Art. 12: Regulation 1382/91 is repealed. -/
def repealedRegulation : String := "1382/91"

/-- Art. 12: the repealed Regulation is 1382/91. -/
theorem repealed : repealedRegulation = "1382/91" := rfl

/-- Art. 13: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 13: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset (d : Date) : (entryDate d).toDays = d.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset d .twentiethDay 20 rfl

/-! ## Definitions (Art. 1) and the exercise of the delegation (Art. 10a) -/

/-- Art. 1(1) and (2): a Community fishing vessel flies the flag of a Member State and is
    registered in the Community (both needed); an EFTA fishing vessel flies the flag of, or is
    registered in, an EFTA country (either suffices). -/
def isCommunityVessel (memberStateFlag registeredInCommunity : Bool) : Bool :=
  memberStateFlag && registeredInCommunity

/-- Art. 1(2): an EFTA vessel needs only the flag or the registration. -/
def isEftaVessel (eftaFlag eftaRegistered : Bool) : Bool := eftaFlag || eftaRegistered

/-- Art. 1(1): a Member State flag without Community registration is not enough. -/
theorem community_needs_both : isCommunityVessel true false = false := rfl

/-- Art. 1(2): EFTA registration alone suffices. -/
theorem efta_registration_suffices : isEftaVessel false true = true := rfl

/-- Art. 1(3)(b): for products not immediately sold, the unit value is the estimated average
    price per tonne; for products sold, Art. 1(3)(a) is the quotient of `unitValue`. -/
def unitValueDefinition (immediatelySold : Bool) (value tonnes estimatedAverage : Nat) : Nat :=
  if immediatelySold then unitValue value tonnes else estimatedAverage

/-- Art. 1(3)(b): an unsold product takes the estimated average price. -/
theorem unsold_uses_estimate : unitValueDefinition false 1000 10 95 = 95 := rfl

/-- Art. 10a(2): the delegation of Art. 9, five years from 10 January 2014, report nine months
    before the end, opposition to tacit extension three months before, objection period of two
    months extendable by two (Art. 10a(5)). -/
def delegation : EuLaw.Institutions.DelegationClause.Terms :=
  { start := ⟨2014, 1, 10⟩, periodYears := some 5, reportMonthsBefore := 9,
    oppositionMonthsBefore := 3, objectionMonths := 2, extensionMonths := 2 }

/-- Art. 10a(2): the first period ends on 10 January 2019, the report is due by 10 April 2018
    and opposition to the extension by 10 October 2018. -/
theorem delegation_dates :
    delegation.firstEnd = some ⟨2019, 1, 10⟩ ∧ delegation.reportBy = some ⟨2018, 4, 10⟩ ∧
      delegation.oppositionBy = some ⟨2018, 10, 10⟩ := by decide

/-- Art. 10a(3) and (5): an objection by the Parliament or the Council blocks a delegated act. -/
theorem delegated_act_blocked (n d : Date) (e p c : Bool) :
    EuLaw.Institutions.DelegationClause.entersIntoForce delegation n d e true p c = false :=
  EuLaw.Institutions.DelegationClause.objection_blocks _ _ _ _ _ _

/-- Art. 10a(5): notified on 1 March 2015 without extension, the act can enter into force after
    1 May 2015, and with the two-month extension only after 1 July 2015. -/
theorem objection_window :
    EuLaw.Institutions.DelegationClause.objectionEnd delegation ⟨2015, 3, 1⟩ false = ⟨2015, 5, 1⟩ ∧
      EuLaw.Institutions.DelegationClause.objectionEnd delegation ⟨2015, 3, 1⟩ true = ⟨2015, 7, 1⟩ := by decide

end EuLaw.Fisheries.LandingsStatistics
