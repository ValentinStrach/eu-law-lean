import EuLawLean.Time.Reg1182_71

/-!
# Council Regulation (EEC) No 3421/83: detailed rules for the China Trade Agreement

Source: Council Regulation (EEC) No 3421/83 of 14 November 1983 laying down certain detailed
rules for the implementation of the Trade Agreement between the Community and China, OJ L 346,
8.12.1983, p. 91, <https://eur-lex.europa.eu/eli/reg/1983/3421/oj>, text of CELEX 31983R3421
retrieved from CELLAR (<http://publications.europa.eu/resource/celex/31983R3421>) on
18 December 2026. The act was never consolidated, so the plain CELEX text is the version used.

Checked figures and rules:
* Art. 1: imports from China are subject to Regulation 1766/82 for products liberalised at
  Community level, and to Regulation 3420/83 for the other products.
* Art. 2: for the products under Regulation 1766/82, safeguard measures under Art. 5 of the
  Agreement follow the procedures of that Regulation (in particular Art. 12); where the
  conditions of Art. 5(2) are met, measures are adopted by the Commission (Art. 11) or by a
  Member State (Art. 13); the consultations take place in a joint meeting of the committees of
  Art. 5 of Regulation 1766/82 and Art. 12 of Regulation 3420/83.
* Art. 3: for the products under Regulation 3420/83, measures follow Arts. 7, 8 and 9; where
  Art. 5(2) is met, a Member State acts under Art. 10; the period of Art. 9(4) runs from the end
  of the consultations with China and in any event from the 30th day after the request was
  presented.
* Art. 4: the Commission consults China in the cases laid down in the Agreement.
* Art. 5: entry into force on the third day following publication.

Assumptions and readings:
* The referenced articles of the two Regulations are modelled as data.
* The 30-day maximum is a Regulation (EEC, Euratom) No 1182/71 period.
-/

namespace EuLaw.ExternalRelations.ChinaTradeSafeguards1983

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 1: the two regimes -/

/-- The two categories of products.
-/
inductive ProductCategory where
  | liberalisedAtCommunityLevel
  | otherProducts
  deriving DecidableEq, Repr

/-- The Regulation applicable to each category.
-/
def applicableRegulation : ProductCategory → String
  | .liberalisedAtCommunityLevel => "1766/82"
  | .otherProducts => "3420/83"

theorem liberalised_regulation : applicableRegulation .liberalisedAtCommunityLevel = "1766/82" :=
  rfl

theorem other_regulation : applicableRegulation .otherProducts = "3420/83" := rfl

theorem regimes_differ :
    applicableRegulation .liberalisedAtCommunityLevel
      ≠ applicableRegulation .otherProducts := by
  decide

/-! ## Art. 2 and Art. 3: the procedure references -/

/-- Art. 2: the articles of Regulation 1766/82 used (ordinary Art. 12, Commission urgency
Art. 11, Member State urgency Art. 13).
-/
def procedures1766 : List Nat := [12, 11, 13]

theorem procedures1766_count : procedures1766.length = 3 := rfl

theorem procedures1766_distinct : procedures1766.eraseDups.length = 3 := by decide

/-- Art. 2: the ordinary procedure comes after the Commission urgency one and before the
Member State urgency one in the numbering.
-/
theorem order1766 : 11 < 12 ∧ 12 < 13 := by decide

/-- Art. 3: the articles of Regulation 3420/83 used (Arts. 7, 8, 9), with the Member State
urgency Art. 10.
-/
def procedures3420 : List Nat := [7, 8, 9, 10]

theorem procedures3420_count : procedures3420.length = 4 := rfl

theorem procedures3420_distinct : procedures3420.eraseDups.length = 4 := by decide

/-- Art. 3: the ordinary articles come before the Member State urgency one.
-/
theorem nine_before_ten : 9 < 10 := by decide

/-- Art. 2: the two committees meeting jointly.
-/
inductive CommitteeSource where
  | regulation1766
  | regulation3420
  deriving DecidableEq, Repr

/-- Art. 2: the joint meeting.
-/
def jointMeeting : List CommitteeSource := [.regulation1766, .regulation3420]

theorem jointMeeting_count : jointMeeting.length = 2 := rfl

theorem jointMeeting_distinct : jointMeeting.eraseDups.length = 2 := by decide

/-! ## Art. 3: the 30-day maximum -/

/-- Art. 3: the period of Art. 9(4) runs in any event from the 30th day after the request, as a
Reg 1182/71 period.
-/
def consultationPeriod (request : Date) : Nat :=
  periodEnd [] request (.days 30)

/-- Art. 3: the period never ends before thirty days.
-/
theorem consultation_not_before_thirty_days (d : Date) :
    d.toDays + 30 ≤ consultationPeriod d :=
  days_le_periodEnd [] d 30

/-! ## Art. 5: entry into force -/

/-- Publication date, from the OJ header ("08/12/1983").
-/
def publicationDate : Date := ⟨1983, 12, 8⟩

/-- Art. 5: the third-day period.
-/
def entryDay : Nat :=
  periodEnd [] publicationDate (.days 3)

/-- Art. 5: the period never ends before the third day.
-/
theorem entry_not_before_third_day : publicationDate.toDays + 3 ≤ entryDay :=
  days_le_periodEnd [] publicationDate 3

/-- Adoption date, from the title ("14 November 1983").
-/
def adoptionDate : Date := ⟨1983, 11, 14⟩

/-- Art. 5: entry into force comes after adoption.
-/
theorem entry_after_adoption : adoptionDate.toDays < entryDay := by
  decide

end EuLaw.ExternalRelations.ChinaTradeSafeguards1983
