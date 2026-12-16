import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Certain sugars intended for human consumption: Directive 2001/111/EC

Source: Council Directive 2001/111/EC of 20 December 2001 relating to certain sugars intended
for human consumption, OJ L 10, 12.1.2002, p. 53, CELEX 32001L0111, ELI
<https://eur-lex.europa.eu/eli/dir/2001/111/oj>, consolidated version 02001L0111-20131118
(amended by Regulation (EU) No 1021/2013? see the consolidated text: M1), retrieved from
CELLAR on 16 December 2026.

Checked figures and rules:
* Art. 1: the products defined in Part A of the Annex, except in the forms of icing sugars,
  candy sugars and sugars in loaf form.
* Art. 2: Directive 2000/13/EC applies subject to the conditions: the Part A names are
  reserved (the name of point 2 may designate the product of point 3); qualifying terms and
  composed names; no net weight for pre-packaged products below 20 g (2); the dry matter and
  invert sugar content of the solution and syrup products (3); the term "crystallised" for
  invert sugar syrup with crystals (4); the glucose-fructose renaming where the products of
  points 7 and 8 contain more than 5 % of fructose on a dry matter basis (5).
* Art. 3: no national provisions not provided for by the Directive.
* Art. 4: delegated acts amending Part B of the Annex.
* Art. 5: delegation for five years from 18 November 2013, report nine months before its end,
  tacit extension unless opposed three months before, two months of objection extended by
  two.
* Art. 6: repeal of Directive 73/437/EEC from 12 July 2003.
* Art. 7: transposition before 12 July 2003, marketing authorised from then and non-compliant
  marketing prohibited from 12 July 2004, stocks labelled before then sold until exhausted.
* Art. 8: entry into force on the day of publication (OJ of 12 January 2002).
* Art. 9: addressed to the Member States.
* Annex A: the characteristics of the sugar kinds, in particular:
  * semi-white sugar: polarisation at least 99,5 °Z, invert sugar at most 0,1 %, loss on
    drying at most 0,1 %;
  * sugar (white sugar): polarisation at least 99,7 °Z, invert sugar at most 0,04 %, loss at
    most 0,06 %, colour type at most 9 points;
  * extra-white sugar: the white sugar characteristics with at most 8 points in total, of
    which at most 4 for the colour type, 6 for the ash content and 3 for the colour in
    solution;
  * sugar solution: dry matter at least 62 %, invert sugar at most 3 % of dry matter with a
    fructose/dextrose ratio of 1,0 ± 0,2, conductivity ash at most 0,1 % of dry matter,
    colour in solution at most 45 ICUMSA units;
  * invert sugar solution: dry matter at least 62 %, invert sugar over 3 % and at most 50 %
    of dry matter with a ratio of 1,0 ± 0,1, ash at most 0,4 %;
  * invert sugar syrup: invert sugar over 50 % with the same ratio, meeting 5(a) and (c);
  * glucose syrup: dry matter at least 70 %, dextrose equivalent at least 20 %, sulphated
    ash at most 1 %;
  * dried glucose syrup: dry matter at least 93 %;
  * dextrose monohydrate: dextrose at least 99,5 % of dry matter, dry matter at least 90 %,
    ash at most 0,25 %;
  * dextrose anhydrous: dry matter at least 98 %;
  * fructose: fructose at least 98 %, glucose at most 0,5 %, loss at most 0,5 %, ash at most
    0,1 %.

Assumptions:
* Percentages are in hundredths of a percent, polarisation in tenths of a °Z, ratios in
  tenths.
* The characteristics are single numbers per product, compared with a minimum or a maximum.
* Dates are calendar days.

Not modelled: Part B of the Annex (methods of analysis) and the full list of products of
Part A.
-/

namespace EuLaw.Food.Sugars

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Art. 1: scope -/

/-- The form of the product (Art. 1). -/
inductive SugarForm where
  | ordinary
  | icing
  | candy
  | loaf
  deriving DecidableEq, Repr

/-- Art. 1: the Annex products, except icing, candy and loaf sugars. -/
def inScope : SugarForm → Bool
  | .ordinary => true
  | .icing => false
  | .candy => false
  | .loaf => false

/-- Art. 1: icing sugar is out of scope. -/
theorem icing_out : inScope .icing = false := rfl

/-- Art. 1: an ordinary product is in scope. -/
theorem ordinary_in : inScope .ordinary = true := rfl

/-! ## Art. 2: labelling -/

/-- Art. 2(1): a Part A name is reserved to the defined product. -/
def nameReserved (definedProduct : Bool) : Bool := definedProduct

/-- Art. 2(2): the net weight is required from 20 g. -/
def netWeightRequired (grams : Nat) : Bool := decide (20 ≤ grams)

/-- Art. 2(2): at 20 g, required. -/
theorem net_at_20 : netWeightRequired 20 = true := rfl

/-- Art. 2(2): at 19 g, not. -/
theorem net_at_19 : netWeightRequired 19 = false := rfl

/-- Art. 2(5): the fructose threshold of the renaming, 5 % of dry matter in hundredths. -/
def fructoseRenameThreshold : Nat := 500

/-- Art. 2(5): the renaming applies above 5 %. -/
def renamed (fructoseHundredths : Nat) : Bool :=
  decide (fructoseRenameThreshold < fructoseHundredths)

/-- Art. 2(5): at 5 %, no renaming. -/
theorem at_5_no_rename : renamed 500 = false := rfl

/-- Art. 2(5): above, renaming. -/
theorem above_5_rename : renamed 501 = true := rfl

/-- Art. 2(5): the name depends on which component predominates. -/
def syrupName (glucoseGreater : Bool) : String :=
  if glucoseGreater then "glucose-fructose syrup" else "fructose-glucose syrup"

/-- Art. 2(5): with glucose predominant, "glucose-fructose syrup". -/
theorem name_glucose : syrupName true = "glucose-fructose syrup" := rfl

/-- Art. 2(4): "crystallised" for an invert sugar syrup with crystals. -/
def crystallisedTerm (crystals : Bool) : Bool := crystals

/-! ## Art. 3: national provisions -/

/-- Art. 3: none beyond the Directive. -/
def nationalProvisionAllowed (providedByDirective : Bool) : Bool := providedByDirective

/-- Art. 3: a provision not provided is not allowed. -/
theorem not_provided_not_allowed : nationalProvisionAllowed false = false := rfl

/-! ## Arts. 4 and 5: delegation -/

/-- Art. 5: the delegation lasts five years from 18 November 2013. -/
def delegationYears : Nat := 5

/-- Art. 5: the objection period is two months. -/
def objectionMonths : Nat := 2

/-- Art. 5: extended by two months. -/
def extendedObjectionMonths : Nat := 4

/-- Art. 5: the extended period is twice the ordinary one. -/
theorem extended_twice : extendedObjectionMonths = 2 * objectionMonths := rfl

/-- Art. 5: the report is due nine months before the end. -/
def reportMonthsBefore : Nat := 9

/-- Art. 5: the report precedes the three-month opposition window. -/
theorem report_after_opposition : 3 < reportMonthsBefore := by decide

/-! ## Arts. 6 to 9: transposition and entry into force -/

/-- Art. 7: marketing authorised from 12 July 2003. -/
def marketingFrom : Date := ⟨2003, 7, 12⟩

/-- Art. 7: non-compliant marketing prohibited from 12 July 2004. -/
def prohibitionFrom : Date := ⟨2004, 7, 12⟩

/-- Art. 7: the prohibition comes after the authorisation. -/
theorem transposition_order : marketingFrom.toDays < prohibitionFrom.toDays := by decide

/-- Art. 7: stocks labelled before the prohibition may be sold until exhausted. -/
def stocksAllowed (labelledBeforeProhibition : Bool) : Bool := labelledBeforeProhibition

/-- Publication in the Official Journal (OJ L 10, 12.1.2002, p. 53). -/
def published : Date := ⟨2002, 1, 12⟩

/-- Art. 8: entry into force on the day of publication. -/
def entryOn (d : Date) : Date := entryIntoForce d (some .dayOfPublication)

/-- Art. 8: entry into force is the publication day itself. -/
theorem entry_eq (d : Date) : entryOn d = d := rfl

/-- Art. 8: the transposition deadline comes after entry into force. -/
theorem transposition_after_entry : published.toDays < marketingFrom.toDays := by decide

/-- Art. 9: addressed to the Member States. -/
def addressed (isMemberState : Bool) : Bool := isMemberState

/-- Art. 9: a Member State is an addressee. -/
theorem addressed_member_state : addressed true = true := rfl

/-! ## Annex A: characteristics of the sugars -/

/-- Annex A point 1: semi-white sugar polarisation, in tenths of a °Z. -/
def semiWhitePolarisationMin : Nat := 9950

/-- Annex A point 2: white sugar polarisation. -/
def whitePolarisationMin : Nat := 9970

/-- Annex A: white sugar is more polarised than semi-white sugar. -/
theorem polarisation_stricter : semiWhitePolarisationMin < whitePolarisationMin := by
  decide

/-- Annex A point 1: semi-white invert sugar maximum, in hundredths of a percent. -/
def semiWhiteInvertMax : Nat := 10

/-- Annex A point 2: white sugar invert sugar maximum. -/
def whiteInvertMax : Nat := 4

/-- Annex A: white sugar is stricter on invert sugar. -/
theorem invert_stricter : whiteInvertMax < semiWhiteInvertMax := by decide

/-- Annex A point 1: semi-white loss on drying maximum. -/
def semiWhiteLossMax : Nat := 10

/-- Annex A point 2: white sugar loss on drying maximum. -/
def whiteLossMax : Nat := 6

/-- Annex A: white sugar is stricter on the loss on drying. -/
theorem loss_stricter : whiteLossMax < semiWhiteLossMax := by decide

/-- Annex A point 2: the colour type maximum of white sugar, in points. -/
def whiteColourMax : Nat := 9

/-- Annex A point 3: the total of extra-white sugar, in points. -/
def extraWhiteTotalMax : Nat := 8

/-- Annex A point 3: its colour type sub-limit. -/
def extraWhiteColourMax : Nat := 4

/-- Annex A point 3: its ash content sub-limit. -/
def extraWhiteAshMax : Nat := 6

/-- Annex A point 3: its colour in solution sub-limit. -/
def extraWhiteSolutionMax : Nat := 3

/-- Annex A: extra-white sugar is below white sugar's colour type limit. -/
theorem extra_white_below_white : extraWhiteTotalMax < whiteColourMax := by decide

/-- Annex A: the three sub-limits add up to more than the total, so they cannot all be reached
    at once. -/
theorem sub_limits_exceed_total :
    extraWhiteTotalMax < extraWhiteColourMax + extraWhiteAshMax + extraWhiteSolutionMax := by
  decide

/-- A fructose to dextrose ratio within 1,0 plus or minus the tolerance (in tenths). -/
def ratioWithin (tolerance ratioTenths : Nat) : Bool :=
  decide (10 - tolerance ≤ ratioTenths) && decide (ratioTenths ≤ 10 + tolerance)

/-- Annex A point 4: 1,0 ± 0,2 accepts a ratio of 0,8. -/
theorem wide_accepts_8 : ratioWithin 2 8 = true := rfl

/-- Annex A point 5: 1,0 ± 0,1 refuses it. -/
theorem narrow_refuses_8 : ratioWithin 1 8 = false := rfl

/-- Annex A: both accept exactly 1,0. -/
theorem both_accept_10 : ratioWithin 2 10 = true ∧ ratioWithin 1 10 = true := by decide

/-- Annex A point 4(b): an invert sugar solution, over 3 % and at most 50 % of dry matter.
    -/
def isInvertSolution (invert : Nat) : Bool := decide (300 < invert) && decide (invert ≤ 5000)

/-- Annex A point 6: an invert sugar syrup, over 50 %.
    -/
def isInvertSyrup (invert : Nat) : Bool := decide (5000 < invert)

/-- Annex A: a solution is never a syrup.
    -/
theorem solution_not_syrup (invert : Nat) (h : isInvertSolution invert = true) :
    isInvertSyrup invert = false := by
  have h' := h
  simp only [isInvertSolution, Bool.and_eq_true] at h'
  have hle : invert ≤ 5000 := of_decide_eq_true h'.2
  simp [isInvertSyrup, Nat.not_lt.mpr hle]

/-- Annex A point 7(a): glucose syrup dry matter minimum, in hundredths of a percent. -/
def glucoseDryMatterMin : Nat := 7000

/-- Annex A point 8: dried glucose syrup dry matter minimum. -/
def driedGlucoseDryMatterMin : Nat := 9300

/-- Annex A: drying raises the dry matter. -/
theorem dried_more_dry_matter : glucoseDryMatterMin < driedGlucoseDryMatterMin := by
  decide

end EuLaw.Food.Sugars
