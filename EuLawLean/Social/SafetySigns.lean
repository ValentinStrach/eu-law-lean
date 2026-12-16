import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal

/-!
# Safety and health signs at work: Council Directive 92/58/EEC

Source: Council Directive 92/58/EEC of 24 June 1992 on the minimum requirements for the
provision of safety and/or health signs at work (the ninth individual directive within the
meaning of Art. 16(1) of Directive 89/391/EEC), OJ L 245, 26.8.1992, p. 23, ELI
<http://data.europa.eu/eli/dir/1992/58/oj>, consolidated version 01992L0058-20190726
(Directive (EU) 2019/1243 on delegation), retrieved from CELLAR.

Checked figures and rules:
* Art. 1: the ninth individual directive, with minimum requirements for signs.
* Art. 2: the definitions of signs, signboards, safety colour, symbol and the other
  sign notions.
* Art. 3(1): signs are provided where hazards cannot be avoided or adequately reduced by
  collective protection techniques or work measures; Art. 3(2): the other forms of
  sign, including the road, rail, inland waterway, sea and air transport signs (Art. 6(2)).
* Art. 4: a sign used for the first time on or after the transposition date must fulfil
  the requirements from the start.
* Art. 5: a sign already in use must fulfil them within eighteen months of that date.
* Art. 6: exemptions for categories of undertakings, with alternative measures giving the
  same level of protection.
* Art. 7: workers are informed and instructed on the signs.
* Art. 8: consultation and participation of workers (Art. 11 of Directive 89/391/EEC).
* Art. 9, 9a and 9b: amendment of the Annexes by delegated acts, five years from
  26 July 2019, report nine months before the end, tacit extension unless opposed within
  three months, revocation, objection within two months extended by two months, urgency
  procedure.
* Art. 10: further information duties.
* Art. 11: transposition by 24 June 1994.
* Art. 12: addressees.
* Annexes I to IX: general requirements; signboards; containers and pipes;
  fire-fighting equipment; obstacles, dangerous locations and traffic routes;
  illuminated signs; acoustic signs; verbal communication; hand signals.

Assumptions: none. Not modelled: the detailed design requirements of the signboards.
-/

namespace EuLaw.Social.SafetySigns

open EuLaw.Time EuLaw.Institutions.OfficialJournal

/-! ## Scope and sign types (Arts. 1, 2 and 3) -/

/-- Art. 1: the Directive is the ninth individual directive under Art. 16(1) of
    89/391. -/
def individualDirectiveNumber : Nat := 9

/-- Annex I, point 2.1.1: the five categories of permanent signboards. -/
def signboardCategories : List String :=
  ["prohibitions", "warnings", "mandatory requirements",
   "emergency escape routes and first-aid facilities", "fire-fighting equipment"]

/-- Annex I, point 2.1.1: five categories. -/
theorem signboard_count : signboardCategories.length = 5 := rfl

/-- Annex I, point 2.2.1: the three forms of occasional sign. -/
def occasionalForms : List String := ["illuminated signs", "acoustic signals",
                                      "verbal communication"]

/-- Annex I, point 2.2.1: three forms. -/
theorem occasional_count : occasionalForms.length = 3 := rfl

/-- Art. 3(1): a sign is required only where the hazard remains after collective protection
    and work measures. -/
def signRequired (hazardRemains : Bool) : Bool := hazardRemains

/-- Art. 3(1): with a residual hazard, a sign is required. -/
theorem sign_when_residual : signRequired true = true := rfl

/-- Art. 3(1): with the hazard eliminated, no sign is required.
    -/
theorem no_sign_when_eliminated : signRequired false = false := rfl

/-- Art. 3(2) and Art. 6(2): the five transport modes whose signs follow Annex V. -/
def transportModes : List String := ["road", "rail", "inland waterway", "sea", "air"]

/-- Art. 3(2): five modes. -/
theorem transport_count : transportModes.length = 5 := rfl

/-! ## Deadlines (Arts. 4, 5 and 11) -/

/-- Art. 11(1): transposition by 24 June 1994. -/
def transpositionDeadline : Date := ⟨1994, 6, 24⟩

/-- Art. 5: signs already in use get eighteen months more. -/
def existingSignsDeadline : Date := transpositionDeadline.addMonths 18

/-- Art. 5: the existing-signs deadline is 24 December 1995. -/
theorem existing_deadline_eq : existingSignsDeadline = ⟨1995, 12, 24⟩ := by decide

/-- Art. 5: existing signs have eighteen months after the transposition date, 548
    days. -/
theorem eighteen_months :
    existingSignsDeadline.toDays - transpositionDeadline.toDays = 548 := by decide

/-- Art. 5: whether an existing sign was brought into compliance in time. -/
def compliantBy (d : Date) : Bool := decide (d.toDays ≤ existingSignsDeadline.toDays)

/-- Art. 5: on the deadline, in time. -/
theorem at_deadline : compliantBy ⟨1995, 12, 24⟩ = true := by decide

/-- Art. 5: one day later, late. -/
theorem one_day_late : compliantBy ⟨1995, 12, 25⟩ = false := by decide

/-- Art. 6(1): an exemption is allowed only if the alternative measures give the same
    level of protection. -/
def exemptionOk (sameProtectionLevel : Bool) : Bool := sameProtectionLevel

/-- Art. 6(1): without the same protection level, no exemption. -/
theorem no_exemption_without_protection :
    exemptionOk false = false := rfl

/-! ## Information, consultation and annexes (Arts. 7, 8 and 10) -/

/-- Art. 7: the two duties towards workers, information and instruction. -/
def workerDuties : List String := ["information", "instruction"]

/-- Art. 7: two duties. -/
theorem worker_duties_count : workerDuties.length = 2 := rfl

/-- Art. 8: consultation under Art. 11 of Directive 89/391. -/
def consultationArticle : String := "Art. 11 of Directive 89/391/EEC"

/-- The nine Annexes, in order. -/
def annexes : List (String × String) :=
  [("I", "general requirements"),
   ("II", "signboards"),
   ("III", "containers and pipes"),
   ("IV", "fire-fighting equipment"),
   ("V", "obstacles, dangerous locations and traffic routes"),
   ("VI", "illuminated signs"),
   ("VII", "acoustic signs"),
   ("VIII", "verbal communication"),
   ("IX", "hand signals")]

/-- Nine Annexes. -/
theorem annex_count : annexes.length = 9 := rfl

/-- Annex V: the transport-mode signs of Art. 3(2) draw on one Annex. -/
theorem annex_v_at :
    annexes[4]? = some ("V", "obstacles, dangerous locations and traffic routes") := by
  decide

/-! ## Delegation (Arts. 9, 9a and 9b) -/

/-- Art. 9a(2): the delegation runs for five years from 26 July 2019. -/
def delegationFrom : Date := ⟨2019, 7, 26⟩

/-- Art. 9a(2): the end of the first period, 26 July 2024. -/
def delegationEnd : Date := delegationFrom.addMonths 60

/-- Art. 9a(2): the report is due by 26 October 2023. -/
def reportDeadline : Date := delegationFrom.addMonths 51

/-- Art. 9a(2): the opposition is due by 26 April 2024. -/
def oppositionDeadline : Date := delegationFrom.addMonths 57

/-- Art. 9a(2): the three dates. -/
theorem delegation_dates :
    delegationEnd = ⟨2024, 7, 26⟩ ∧ reportDeadline = ⟨2023, 10, 26⟩ ∧
    oppositionDeadline = ⟨2024, 4, 26⟩ := by decide

/-- Art. 9a(6): the objection period of two months, extended once by two months. -/
def objectionMaxMonths : Nat := 4

/-- Art. 9b(1): under urgency, the act enters into force without delay.
    Art. 9b(2): on objection, it is repealed immediately.
    -/
def urgencyOutcome (objected : Bool) : String :=
  if objected then "repealed" else "applies"

/-- Art. 9b: no objection, it applies. -/
theorem urgency_applies : urgencyOutcome false = "applies" := rfl

/-- Art. 9b: an objection repeals it. -/
theorem urgency_repealed : urgencyOutcome true = "repealed" := rfl

end EuLaw.Social.SafetySigns
