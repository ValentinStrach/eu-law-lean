import EuLawLean.Institutions.OfficialJournal

/-!
# Food for special medical purposes

Commission Delegated Regulation (EU) 2016/128 of 25 September 2015 supplementing
Regulation (EU) No 609/2013 of the European Parliament and of the Council as regards the
specific compositional and information requirements for food for special medical purposes
(OJ L 25, 2.2.2016, p. 30), consolidated 02016R0128-20210715 with Delegated
Regulation (EU) 2021/1047.
ELI: https://eur-lex.europa.eu/eli/reg_del/2016/128/oj

Checked figures and rules:
* Art. 1: placing on the market only for complying food.
* Art. 2(1): three categories, the two nutritionally complete ones and the incomplete one,
  which alone is not suitable as the sole source of nourishment. Art. 2(3): Part A of Annex I
  for products for infants, Part B otherwise.
* Art. 3: residues of at most 0,01 mg/kg per active substance unless an Annex II level is set,
  and 0,003 mg/kg for the substances of Annex III. In micrograms per kg: 10 by default, a
  specific level overrides it, and the control level of 3 is stricter.
* Art. 5(2): nine additional mandatory particulars (a) to (i), the first four (a) to (d)
  preceded by the words "important notice".
* Art. 6: the nutrition declaration is mandatory whatever the package size, with the
  mineral, vitamin, osmolality and protein-source entries added to Regulation (EU)
  No 1169/2011.
* Art. 7: no nutrition and health claims on food for special medical purposes.
* Art. 8: for infant products, no picture of infants, advertising only in baby-care and
  scientific publications, no samples for the general public or pregnant women, and samples
  allowed for health care professionals.
* Art. 9: notification to the competent authority of each Member State of marketing with the
  label model, unless a national exemption applies.
* Art. 10: Directive 1999/21/EC is repealed with effect from 22 February 2019, but continues
  until 21 February 2020 for infant products.
* Art. 11: entry into force on the twentieth day following the OJ publication of 2 February
  2016, that is 22 February 2016; application from 22 February 2019, three years later, and
  from 22 February 2020 for infant products, one year after that.

Assumptions:
* Article 6 (nutrition declaration) is modelled within Art. 5 as a further information duty.

Not modelled: the compositional requirements of Annex I (beyond which part applies), the
name of the food (Art. 4), the names of Annex IV, and the detailed presentation rules of
Art. 6(7).
-/

namespace EuLaw.Food.MedicalFoods2016

open EuLaw.Time EuLaw.Institutions.OfficialJournal

set_option maxRecDepth 100000

/-! ## Art. 1: placing on the market -/

/-- Art. 1: only food that complies with the Regulation may be placed on the market. -/
def mayPlaceOnMarket (complies : Bool) : Bool :=
  complies

/-- Art. 1: a non-complying product is not marketed. -/
theorem non_compliant_not_placed : mayPlaceOnMarket false = false := rfl

/-! ## Art. 2: categories -/

/-- The three categories of Art. 2(1). -/
inductive Category where
  | completeStandard
  | completeAdapted
  | incomplete
  deriving DecidableEq, Repr

/-- The three categories in the order of Art. 2(1). -/
def categories : List Category := [.completeStandard, .completeAdapted, .incomplete]

/-- Art. 2(1): three categories. -/
theorem three_categories : categories.length = 3 := rfl

/-- Art. 2(1): only the nutritionally complete foods are suitable as the sole source. -/
def soleSourceSuitable : Category → Bool
  | .incomplete => false
  | _ => true

/-- Art. 2(1)(c): the incomplete food is not a sole source. -/
theorem incomplete_not_sole_source : soleSourceSuitable .incomplete = false := rfl

/-- Art. 2(1)(b): the adapted complete food is. -/
theorem complete_sole_source : soleSourceSuitable .completeAdapted = true := rfl

/-- The two parts of Annex I (Art. 2(3)). -/
inductive AnnexPart where
  | partA
  | partB
  deriving DecidableEq, Repr

/-- Art. 2(3): Part A for infant products, Part B otherwise. -/
def annexPart (forInfants : Bool) : AnnexPart :=
  if forInfants then .partA else .partB

/-- Art. 2(3): infant products follow Part A. -/
theorem infant_part_a : annexPart true = .partA := by simp [annexPart]

/-- Art. 2(3): other products follow Part B. -/
theorem other_part_b : annexPart false = .partB := by simp [annexPart]

/-! ## Art. 3: pesticide residues -/

/-- Art. 3(2): the default maximum in micrograms per kg (0,01 mg/kg). -/
def defaultMaxMicrograms : Nat := 10

/-- Art. 3(4): the control level of Annex III substances (0,003 mg/kg). -/
def controlLevelMicrograms : Nat := 3

/-- Art. 3: the control level is stricter than the default maximum. -/
theorem control_below_default : controlLevelMicrograms < defaultMaxMicrograms := by decide

/-- Art. 3(3): an Annex II specific level overrides the default. -/
def maxResidue (specific : Option Nat) : Nat :=
  specific.getD defaultMaxMicrograms

/-- Art. 3(2): without a specific level the default applies. -/
theorem max_default : maxResidue none = 10 := rfl

/-- Art. 3(3): a specific level of 1 replaces it. -/
theorem max_specific : maxResidue (some 1) = 1 := rfl

/-! ## Arts. 5 and 6: information -/

/-- The additional mandatory particulars of Art. 5(2)(a) to (i). -/
inductive Particular where
  | medicalSupervision
  | soleSource
  | ageGroup
  | healthHazard
  | dietaryManagement
  | precautions
  | properties
  | parenteralUse
  | preparation
  deriving DecidableEq, Repr

/-- Art. 5(2): the nine particulars. -/
def particulars : List Particular :=
  [.medicalSupervision, .soleSource, .ageGroup, .healthHazard, .dietaryManagement,
   .precautions, .properties, .parenteralUse, .preparation]

/-- Art. 5(2): nine particulars. -/
theorem nine_particulars : particulars.length = 9 := rfl

/-- Art. 5(2): the particulars (a) to (d), preceded by the important notice. -/
def importantNotice : List Particular :=
  [.medicalSupervision, .soleSource, .ageGroup, .healthHazard]

/-- Art. 5(2): four particulars carry the important notice. -/
theorem four_important_notice : importantNotice.length = 4 := rfl

/-- Art. 5(2): they are among the mandatory particulars.
    -/
theorem important_notice_subset : ∀ p, p ∈ importantNotice → p ∈ particulars := by
  intro p hp
  simp [importantNotice] at hp
  simp [particulars]
  rcases hp with rfl | rfl | rfl | rfl <;> simp

/-- Art. 6: the nutrition declaration is mandatory for every product, whatever the package.
    -/
def nutritionDeclarationRequired (_packageSize : Nat) : Bool :=
  true

/-- Art. 6(3): even for a tiny package. -/
theorem declaration_for_tiny_package : nutritionDeclarationRequired 1 = true := rfl

/-! ## Art. 7: claims -/

/-- Art. 7: nutrition and health claims are not allowed. -/
def claimsCompliant (claimMade : Bool) : Bool :=
  !claimMade

/-- Art. 7: any claim breaks compliance. -/
theorem claim_non_compliant : claimsCompliant true = false := rfl

/-- Art. 7: without a claim it is compliant. -/
theorem no_claim_compliant : claimsCompliant false = true := rfl

/-! ## Art. 8: infant products -/

/-- The kinds of picture distinguished in Art. 8(2). -/
inductive Picture where
  | infant
  | graphicIdentification
  | other
  deriving DecidableEq, Repr

/-- Art. 8(2): no picture of infants, only graphic representations for identification and
    preparation. -/
def pictureAllowed : Picture → Bool
  | .graphicIdentification => true
  | _ => false

/-- Art. 8(2): no picture of infants. -/
theorem no_infant_picture : pictureAllowed .infant = false := rfl

/-- Art. 8(2): identification graphics are allowed. -/
theorem identification_picture_allowed : pictureAllowed .graphicIdentification = true := rfl

/-- The advertising media of Art. 8(4). -/
inductive Medium where
  | babyCarePublication
  | scientificPublication
  | generalPress
  | pointOfSale
  deriving DecidableEq, Repr

/-- Art. 8(4) and (5): advertising only in specialised publications, never at the point of
    sale. -/
def advertisingAllowed : Medium → Bool
  | .babyCarePublication => true
  | .scientificPublication => true
  | _ => false

/-- Art. 8(5): no point-of-sale advertising. -/
theorem no_point_of_sale : advertisingAllowed .pointOfSale = false := rfl

/-- Art. 8(4): the general press is not a specialised publication. -/
theorem no_general_press : advertisingAllowed .generalPress = false := rfl

/-- The recipients of Art. 8(6). -/
inductive Recipient where
  | healthProfessional
  | generalPublic
  | pregnantWoman
  deriving DecidableEq, Repr

/-- Art. 8(6): no free or low-priced products to the public or to pregnant women. -/
def samplesAllowed : Recipient → Bool
  | .healthProfessional => true
  | _ => false

/-- Art. 8(6): no samples to the general public. -/
theorem no_samples_public : samplesAllowed .generalPublic = false := rfl

/-- Art. 8(6): none to pregnant women either. -/
theorem no_samples_pregnant : samplesAllowed .pregnantWoman = false := rfl

/-- Art. 8(6): professionals may receive information or samples. -/
theorem samples_professionals : samplesAllowed .healthProfessional = true := rfl

/-! ## Art. 9: notification -/

/-- Art. 9: notification to each Member State of marketing, unless a national exemption
    applies. -/
def notificationRequired (marketed : Bool) (nationalExemption : Bool) : Bool :=
  marketed && !nationalExemption

/-- Art. 9: a national exemption removes the notification. -/
theorem no_notification_when_exempt : notificationRequired true true = false := rfl

/-- Art. 9: without exemption a marketed product is notified. -/
theorem notification_when_marketed : notificationRequired true false = true := rfl

/-! ## Arts. 10 and 11: dates -/

/-- Art. 11: publication on 2 February 2016 (OJ L 25). -/
def published : Date := ⟨2016, 2, 2⟩

/-- Art. 11: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 11: 22 February 2016. -/
theorem entry_eq : entryDate = ⟨2016, 2, 22⟩ := by decide

/-- Art. 11: exactly twenty days after the publication day. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 11: the general application date, 22 February 2019. -/
def applicationDate : Date := ⟨2019, 2, 22⟩

/-- Art. 11: the application date for infant products, 22 February 2020. -/
def infantApplicationDate : Date := ⟨2020, 2, 22⟩

/-- Art. 11: application exactly three years after entry into force. -/
theorem application_three_years :
    (entryDate.addMonths 36).toDays = applicationDate.toDays := by decide

/-- Art. 11: the infant application is one year later. -/
theorem infant_one_year_later :
    (applicationDate.addMonths 12).toDays = infantApplicationDate.toDays := by decide

/-- Art. 10: the repeal of Directive 1999/21/EC takes effect on the application date. -/
theorem repeal_on_application : (⟨2019, 2, 22⟩ : Date).toDays = applicationDate.toDays := rfl

/-- Art. 10: the old rules still apply to infant products on 21 February 2020, the last day
    before the new application date. -/
theorem old_last_day : (⟨2020, 2, 21⟩ : Date).toDays + 1 = infantApplicationDate.toDays := by
  decide

end EuLaw.Food.MedicalFoods2016
