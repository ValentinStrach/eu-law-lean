import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Ecodesign requirements for electronic displays: Regulation (EU) 2019/2021

Source: Commission Regulation (EU) 2019/2021 of 1 October 2019 laying down ecodesign
requirements for electronic displays pursuant to Directive 2009/125/EC, OJ L 315, 5.12.2019, p. 241,
ELI <http://data.europa.eu/eli/reg/2019/2021/oj>, consolidated text 02019R2021-20210501,
retrieved from CELLAR.

Checked figures and rules:
* Art. 1: scope, electronic displays including televisions, monitors and digital signage displays,
  with exclusions and with the Annex II requirements not applying to certain displays (broadcast,
  professional, security, interactive whiteboards, photo frames, signage).
* Art. 2: definitions.
* Art. 3: the requirements of Annex II apply from the dates indicated.
* Art. 4: conformity assessment by internal design control or management system, with the
  technical documentation.
* Art. 5: verification procedure of Annex IV.
* Art. 6: circumvention and software updates, no product designed to detect tests.
* Art. 7: indicative benchmarks of Annex V.
* Art. 8: review by 25 December 2022.
* Art. 9: amendment of Regulation 1275/2008.
* Art. 10: repeal of Regulation 642/2009 with effect from 1 March 2021.
* Art. 11: entry into force on the twentieth day following publication, application from 1 March
  2021, and Art. 6 first paragraph from 25 December 2019.
* Art. 12: transitional compliance equivalence for models placed on the market between
  1 November 2020 and 28 February 2021 under conditions.

Assumptions: the technical limits of the Annexes are data, not modelled.
-/

namespace EuLaw.Energy.EcodesignDisplays

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Application dates (Art. 11) -/

/-- Art. 11: the OJ publication of 5 December 2019. -/
def publication : Date := ⟨2019, 12, 5⟩

/-- Art. 11: the general application date, 1 March 2021. -/
def applicationDate : Date := ⟨2021, 3, 1⟩

/-- Art. 11: the early application of Art. 6 first paragraph, 25 December 2019. -/
def antiCircumventionDate : Date := ⟨2019, 12, 25⟩

/-- Art. 11: entry into force on the twentieth day following publication, under the Official
    Journal model. -/
def entryDate (d : Date) : Date :=
  entryIntoForce d (some .twentiethDay)

/-- Art. 11: entry into force is exactly 20 days after publication. -/
theorem entryDate_offset : (entryDate publication).toDays = publication.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset publication .twentiethDay 20 rfl

/-- Art. 11: the anti-circumvention rule applies from 25 December 2019, the very day of entry
    into force. -/
theorem anti_circumvention_on_entry : entryDate publication = antiCircumventionDate := by decide

/-- Art. 11: the general application comes later. -/
theorem application_after_entry : (entryDate publication).toDays < applicationDate.toDays := by
  decide

/-! ## Repeal and review (Arts. 8 and 10) -/

/-- Art. 10: Regulation 642/2009 is repealed with effect from 1 March 2021. -/
def repealDate : Date := ⟨2021, 3, 1⟩

/-- Art. 10: the repeal takes effect with the application of the new Regulation. -/
theorem repeal_eq_application : repealDate = applicationDate := rfl

/-- Art. 8: the review is presented to the Consultation Forum by 25 December 2022. -/
def reviewLimit : Date := ⟨2022, 12, 25⟩

/-- Art. 8: the review comes after the application. -/
theorem review_after_application : applicationDate.toDays < reviewLimit.toDays := by decide

/-! ## Transitional compliance (Art. 12) -/

/-- Art. 12: the transitional window starts on 1 November 2020. -/
def transitionStart : Date := ⟨2020, 11, 1⟩

/-- Art. 12: and ends on 28 February 2021. -/
def transitionEnd : Date := ⟨2021, 2, 28⟩

/-- Art. 12: the window is ordered. -/
theorem transition_ordered : transitionStart.toDays < transitionEnd.toDays := by decide

/-- Art. 12: the window ends the day before the application. -/
theorem transition_before_application : transitionEnd.toDays < applicationDate.toDays := by
  decide

/-- Art. 12: a unit placed on the market within the window and compliant is deemed compliant
    only if no unit of the same model was placed before 1 November 2020. -/
def transitionalCompliance (placedBefore compliant : Bool) : Bool :=
  !placedBefore && compliant

/-- Art. 12: with a compliant unit and no earlier unit, the equivalence applies. -/
theorem equivalence : transitionalCompliance false true = true := rfl

/-- Art. 12: with an earlier unit of the same model, it does not. -/
theorem no_equivalence : transitionalCompliance true true = false := rfl

/-! ## Conformity (Art. 4) -/

/-- Art. 4(1): conformity is assessed by internal design control or by a management system. -/
def conformityValid (internalDesignControl managementSystem : Bool) : Bool :=
  internalDesignControl || managementSystem

/-- Art. 4(1): either procedure suffices. -/
theorem either_ok : conformityValid true false = true ∧ conformityValid false true = true :=
  ⟨rfl, rfl⟩

/-- Art. 4(1): neither fails. -/
theorem neither_fails : conformityValid false false = false := rfl

/-- Art. 4(2): the technical documentation contains the reasons for unmarked plastic parts and the calculations of the Annexes. -/
def documentation : List String :=
  ["reasons for unmarked plastic parts", "details and results of the calculations"]

/-- Art. 4(2): two items are read. -/
theorem documentation_count : documentation.length = 2 := rfl

/-! ## Circumvention (Art. 6) -/

/-- Art. 6: a product designed to detect tests and react to them is not placed on the market. -/
def mayPlace (detectsTests : Bool) : Bool :=
  !detectsTests

/-- Art. 6: a product detecting tests may not be placed. -/
theorem detects_not_placed : mayPlace true = false := rfl

/-- Art. 6: a normal product may. -/
theorem normal_placed : mayPlace false = true := rfl

/-- Art. 6: software updates keep the performance of the product. -/
def updateKeeps (keeps : Bool) : Bool := keeps

/-! ## Other provisions (Arts. 1, 5, 7 and 9) -/

/-- Art. 1: the displays to which the Annex II requirements do not apply. -/
def excludedFromRequirements : List String :=
  ["broadcast displays", "professional displays", "security displays", "interactive whiteboards",
   "photo frames", "signage displays"]

/-- Art. 1: six kinds are excluded from the requirements. -/
theorem exclusion_count : excludedFromRequirements.length = 6 := rfl

/-- Art. 5: the verification procedure is the one of Annex IV. -/
def verificationAnnex : Nat := 4

/-- Art. 7: the benchmarks are in Annex V. -/
def benchmarkAnnex : Nat := 5

/-- The verification and benchmark Annexes differ. -/
theorem annexes_differ : verificationAnnex ≠ benchmarkAnnex := by decide

/-- Art. 9: Annex I to Regulation 1275/2008 is amended. -/
def amendedRegulation : String := "1275/2008"

end EuLaw.Energy.EcodesignDisplays
