import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# The Union's action after its accession to the Geneva Act of the Lisbon Agreement:
Regulation (EU) 2019/1753

Source: Regulation (EU) 2019/1753 of the European Parliament and of the Council of
23 October 2019 on the action of the Union following its accession to the Geneva Act of
the Lisbon Agreement on Appellations of Origin and Geographical Indications, OJ L 271,
24.10.2019, p. 1, ELI <http://data.europa.eu/eli/reg/2019/1753/oj>, consolidated version
02019R1753-20251201 (Regulation 2025/... on craft and industrial GIs), retrieved from
CELLAR.

Checked figures and rules:
* Art. 1: subject matter, the Union's actions following its accession to the Geneva Act.
* Art. 2: the international registration of geographical indications.
* Art. 3: the cancellation of a Member State GI registered internationally.
* Art. 4: the publication of third-country GIs registered internationally.
* Art. 5: the assessment of a third-country international registration within four
  months of the date of its registration in the International Register, not covering
  other Union provisions (sanitary, marketing, labelling).
* Art. 6: the opposition, lodged within four months of the date of publication by a
  Member State authority, a third-country authority other than the Contracting Party of
  Origin, or a natural or legal person with a legitimate interest, and admissible only
  if in time and on one of the listed grounds.
* Art. 7: the decision on protection.
* Art. 8: the use of GIs.
* Art. 9: the invalidation of the effects in the Union.
* Art. 10: the relationship with trade marks: a prior trade mark's validity is not
  prejudiced.
* Art. 11 and Art. 12: the transitional provisions for Member State appellations of
  origin and third-country ones registered under the Lisbon Agreement.
* Art. 13: the fees are borne by the Member State of origin.
* Art. 14: the special financial contribution.
* Art. 15: the committee procedures.
* Art. 16: the review by 14 November 2021.
* Art. 17: entry into force on the twentieth day following publication (OJ of
  24 October 2019, so 13 November 2019).

Assumptions: dates and time limits in months. Not modelled: the content of the Annexes
and of the Common Regulations.
-/

namespace EuLaw.IP.LisbonGeneva

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## The two four-month time limits (Arts. 5 and 6) -/

/-- Art. 5(2): the assessment deadline, four months from the international registration. -/
def assessmentDeadline (registration : Date) : Date := registration.addMonths 4

/-- Art. 6(1): the opposition deadline, four months from the publication. -/
def oppositionDeadline (publication : Date) : Date := publication.addMonths 4

/-- Arts. 5 and 6: the span of the four-month limits from 1 January 2026 is 120 days,
    the same for the assessment of Art. 5 and the opposition of Art. 6. -/
theorem four_months_span :
    (assessmentDeadline ⟨2026, 1, 1⟩).toDays - (⟨2026, 1, 1⟩ : Date).toDays = 120 ∧
    (oppositionDeadline ⟨2026, 1, 1⟩).toDays - (⟨2026, 1, 1⟩ : Date).toDays = 120 := by
  decide

/-- Art. 5(2): a registration on 1 January 2026 is assessed by 1 May 2026. -/
theorem assessment_example : assessmentDeadline ⟨2026, 1, 1⟩ = ⟨2026, 5, 1⟩ := by decide

/-- Art. 6(1): a publication on 1 January 2026 gives an opposition by 1 May 2026. -/
theorem opposition_example : oppositionDeadline ⟨2026, 1, 1⟩ = ⟨2026, 5, 1⟩ := by decide

/-- The time limit boundary: an opposition on the deadline is in time, the day after is
    late. -/
def oppositionInTime (publication lodged : Date) : Bool :=
  decide (lodged.toDays ≤ (oppositionDeadline publication).toDays)

/-- An opposition one day after the four months is late. -/
theorem opposition_late :
    oppositionInTime ⟨2026, 1, 1⟩ ⟨2026, 5, 2⟩ = false := by decide

/-- An opposition on the deadline is in time. -/
theorem opposition_on_time :
    oppositionInTime ⟨2026, 1, 1⟩ ⟨2026, 5, 1⟩ = true := by decide

/-! ## The actors (Arts. 5 to 7) -/

/-- Arts. 5 and 7: the actor for a GI, the Commission for food and drink, the Office for
    craft and industrial products. -/
inductive Actor where
  /-- The Commission. -/
  | commission
  /-- The European Union Intellectual Property Office. -/
  | office
  deriving DecidableEq, Repr

/-- The actor for craft and industrial products. -/
def craftActor : Actor := .office

/-- The actor for food and drink products. -/
def foodActor : Actor := .commission

/-- Art. 6(1): the three kinds of potential opponents. -/
inductive Opponent where
  /-- A competent authority of a Member State. -/
  | memberState
  /-- A third-country authority other than the Contracting Party of Origin. -/
  | otherThirdCountry
  /-- A natural or legal person with a legitimate interest. -/
  | interestedPerson
  deriving DecidableEq, Repr

/-- Art. 6(1): three kinds. -/
def opponents : List Opponent := [.memberState, .otherThirdCountry, .interestedPerson]

/-- Art. 6(1): three. -/
theorem opponent_count : opponents.length = 3 := rfl

/-- Art. 6(2): the opposition is admissible only in time and on a listed ground. -/
def admissible (inTime grounded : Bool) : Bool := inTime && grounded

/-- Art. 6(2): late, not admissible. -/
theorem late_not_admissible (g : Bool) : admissible false g = false := by
  cases g <;> rfl

/-- Art. 6(2): in time without a ground, not admissible. -/
theorem ungrounded_not_admissible : admissible true false = false := rfl

/-- Art. 6(2): in time with a ground, admissible. -/
theorem admissible_ok : admissible true true = true := rfl

/-! ## Relations and fees (Arts. 10 and 13) -/

/-- Art. 10: a prior trade mark keeps its validity. -/
def priorTradeMarkSurvives (priorTmExists : Bool) : Bool := priorTmExists

/-- Art. 10: with a prior trade mark, it survives. -/
theorem tm_survives : priorTradeMarkSurvives true = true := rfl

/-- Art. 13: the fees are borne by the Member State in which the GI originates. -/
def feePayer : String := "Member State in which the geographical indication originates"

/-- Art. 13: the payer is the Member State of origin, whatever the International Bureau's register. -/
theorem payer_is_origin :
    feePayer = "Member State in which the geographical indication originates" := rfl

/-! ## Review and entry into force (Arts. 16 and 17) -/

/-- Art. 16: the review deadline, 14 November 2021. -/
def reviewDeadline : Date := ⟨2021, 11, 14⟩

/-- Art. 17: publication in the Official Journal on 24 October 2019. -/
def published : Date := ⟨2019, 10, 24⟩

/-- Art. 17: entry into force on the twentieth day following publication. -/
def entryDate : Date := entryIntoForce published (some .twentiethDay)

/-- Art. 17: entry into force is twenty days after publication. -/
theorem entry_offset : entryDate.toDays = published.toDays + 20 :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce_offset published .twentiethDay 20 rfl

/-- Art. 17: the Regulation entered into force on 13 November 2019. -/
theorem entry_eq : entryDate = ⟨2019, 11, 13⟩ := by decide

/-- Art. 16: the review deadline is two years and one day after entry. -/
theorem review_after : reviewDeadline.toDays = entryDate.toDays + 732 := by decide

end EuLaw.IP.LisbonGeneva
