import EuLawLean.Budget.EPPO
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU) 2018/1727: the European Union Agency for Criminal Justice Cooperation (Eurojust)

Source: Regulation (EU) 2018/1727 of the European Parliament and of the Council of 14 November 2018
on the European Union Agency for Criminal Justice Cooperation (Eurojust), and replacing and
repealing Council Decision 2002/187/JHA, OJ L 295, 21.11.2018, p. 138,
ELI <http://data.europa.eu/eli/reg/2018/1727/oj>, retrieved from CELLAR.

## Legal status on 11 December 2026

In force, applicable since 12 December 2019 (Art. 82). Version used: the consolidated text
`02018R1727-20251104`, which includes all three amending acts recorded by CELLAR:

* M1, Regulation (EU) 2022/838 (OJ L 148, 31.5.2022, p. 1): core international crimes evidence
  (among others Art. 4(1)(j), the automated data management and storage facility of Art. 80(8),
  Annex II points 1(n) and 2(f)).
* M2, Regulation (EU) 2023/2131 (OJ L, 2023/2131, 11.10.2023), corrected by OJ L 90233,
  13.3.2025: digital exchange of terrorism information (among others Art. 3(5), Art. 20, Art. 21,
  Arts. 21a, 22a to 22c, 27(5), 29(1a), 54a, Art. 80(10) and (11), Annex III).
* M3, Regulation (EU) 2025/2082 (OJ L, 2025/2082, 15.10.2025): the extension to 1 December 2027 of
  the old case management system (Art. 80(9)).

The consolidated version is dated after M3, so no amending act remains to be checked. CELLAR links
no judgment of the Court of Justice to the act; none is cited. Pending proposals were not checked
against their text; none is modelled.

The EPPO start date and the participating Member States are reused from
`EuLawLean.Budget.EPPO` (Regulation 2017/1939, Art. 120(2), and the joining decisions), and the
working-day count from `EuLawLean.Institutions.AccessToDocuments`.

## Checked figures and rules

* Art. 2(1): tasks for serious crime within Art. 3(1) and (3) affecting two or more Member States
  or requiring prosecution on common bases; Art. 2(3): at the request of national authorities, on
  its own initiative or at the request of the EPPO.
* Art. 3(1): competence for the forms of serious crime in Annex I; from the day the EPPO assumes
  its tasks, Eurojust does not exercise it for crimes for which the EPPO exercises its competence,
  except where non-participating Member States are also involved and at their request or at the
  request of the EPPO. Art. 3(2): Eurojust exercises its competence for crimes against the financial
  interests of the Union where the EPPO has no competence or decides not to exercise it.
  Art. 3(3): other crimes, on request of a competent authority. Art. 3(4): related offences
  (means, facilitation, impunity). Art. 3(5): a Member State and a third country or international
  organisation, with an Art. 52 agreement or an essential interest. Art. 3(6): one Member State,
  repercussions at Union level, on request of that State or of the Commission, which the State may
  oppose.
* Annex I: thirty forms of serious crime, the last being genocide, crimes against humanity and war
  crimes.
* Art. 4(4) and (6): written opinion where Member States cannot agree; refusal grounds (essential
  national security, success of an investigation, safety of an individual).
* Art. 5(2)(d), (e) and 5(5): two-thirds of the members for the budget, the programming document,
  the annual report and the rules of procedure (simple majority if two-thirds cannot be reached).
* Art. 7(1), (5), (7): one national member per Member State; term five years, renewable once;
  holdover with the consent of the Member State where the deputy cannot act; substitution by the
  deputy, or by an Assistant with the status of Art. 7(4).
* Art. 8(3) to (5): measures with the agreement of the national authority, in urgent cases
  without it (informing it as soon as possible), proposal only in case of conflict with
  constitutional rules or fundamental aspects of the criminal justice system.
* Art. 10(1): the College is the national members plus one Commission representative when it
  exercises management functions.
* Art. 11(1), (4), (6): President and two Vice-Presidents elected by two-thirds of the members;
  from the third round, simple majority for the Vice-Presidents only; four-year term, re-election
  once; dismissal on a proposal of one third, by two-thirds of the members excluding the person
  concerned.
* Art. 12(2), (3): compensation of 50 % of the national salary of the person seconded to
  reinforce the national desk of the President.
* Art. 13(2): at least one College meeting per month; a meeting at the request of one third of the
  members.
* Art. 14: decisions by a majority of the members unless stated otherwise; one vote each; deputy,
  then Assistant, votes in the absence of the member (subject to Art. 7(7)).
* Art. 17(3), (4): Administrative Director, four years, extension once for no more than four years.
* Art. 21: information duties: Art. 21(4) joint investigation teams; Art. 21(5) cases affecting at
  least three Member States with requests transmitted to at least two, where (a) a listed offence
  punishable by at least five or six years (as decided by the Member State), (b) a criminal
  organisation or (c) a serious cross-border dimension; Art. 21(6) conflicts of jurisdiction,
  controlled deliveries affecting at least three countries of which at least two Member States,
  repeated difficulties; exemptions in Art. 21(7) and (10); Art. 21(2) no implied request.
* Art. 21a: terrorism cases: every judicial investigation, prosecution, court proceeding and
  decision, unless the case clearly affects only one Member State; exceptions in 21a(2); Annex III
  data, point (d) only if held under national law and necessary for reliable identification
  (21a(4)); changes without undue delay and where possible within 10 working days (21a(5)); no
  duty if already transmitted (21a(6)).
* Art. 29(1): storage limit of operational personal data: first of (a) limitation barred in all
  Member States concerned, (b) acquittal final, (c) three years after the last final decision,
  (d) end of coordination unless an Art. 21(5) or (6) duty, (e) three years after an Art. 21(5)
  or (6) transmission. Art. 29(1a): Art. 21a data: first of limitation, five years after the last
  final decision (two years after an acquittal or a final decision not to prosecute), and an
  Art. 27(5) decision. Art. 29(2): review every three years after entry; EDPS informed of Art.
  27(4) data stored more than five years. Art. 29(3), (4): continued storage only on a recorded
  decision, otherwise automatic deletion; EDPS review every three years. Art. 29(5), (7): file
  destruction and its exceptions.
* Art. 31: request through a national supervisory authority referred within one month; answer
  within three months of receipt by Eurojust; a Member State's objection binds Eurojust;
  disagreement between national members goes to the College, two-thirds.
* Art. 71(2): internal language arrangements by two-thirds of the members.
* Art. 80(2): national members under Decision 2002/187/JHA may be extended once irrespective of a
  previous extension. Art. 80(9): old case management system until 1 December 2027 unless the new
  one and the migration are completed earlier. Art. 80(10), (11): other channels and non-semi-
  automated transmission until the first day of the month following two years after the entry
  into force of the Art. 22b implementing act.
* Art. 82: entry into force on the twentieth day after publication (11 December 2018); application
  from 12 December 2019.

## Assumptions

* The Member States in a case are listed without repetition.
* Art. 3(1) exception: read as "non-participating Member States involved" and ("request of those
  Member States" or "request of the EPPO").
* The Art. 3(1) bar applies to every basis of action (Arts. 2(1), 3(3), 3(5), 3(6)): Eurojust does
  not exercise its competence "with regard to crimes" for which the EPPO exercises its own.
* Art. 3(5) and (6) extend the territorial reach, not the material scope: the crime must be an
  Annex I form (or related, Art. 3(4)), or Art. 3(3) assistance must have been requested.
* Art. 3(6): a request of the Commission counts only if the Member State does not oppose within
  the deadline set by Eurojust (opposition is an input).
* Art. 8(5): where a conflict exists, the national member only submits a proposal and does not
  act directly under Art. 8(3) or (4).
* Art. 10(1)(b): the Commission representative counts as a member, with one vote (Art. 14(2)),
  only when the College exercises management functions; the number of national members is a
  parameter (the position of Member States not bound by the Regulation was not checked, since the
  recitals are not in the consolidated text).
* Art. 31(4) "two-thirds majority" is read as two-thirds of the members, as elsewhere in the act.
* Periods in years are calendar months (`addMonths (12 * n)`); the Reg 1182/71 extension to the
  next working day is not applied to storage limits, which are maxima, but is applied to the
  Art. 31 answer deadlines.
* "Until" a date (Art. 80(9) to (11)) is read as including that date.
* Art. 21a(5) "where possible, no later than 10 working days": a target counted in working days
  from the day of the change, not a strict breach.
* Qualitative conditions (essential interest, conflict with constitutional rules, criminal
  organisation, serious cross-border dimension, jeopardy) are Boolean inputs.
-/

namespace EuLaw.CriminalProcedure.Eurojust

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Calendar helper -/

/-- Helper for Arts. 7(5) and 29: adding more months never gives an earlier key. -/
theorem addMonths_key_le_of_le (d : Date) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).key ≤ (d.addMonths b).key := by
  rcases Nat.lt_or_eq_of_le h with h | h
  · simp only [Date.addMonths, Date.key]
    have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h2 := Nat.min_le_right d.day
      (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
        ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    omega
  · subst h; exact Nat.le_refl _

/-- Helper for Arts. 7(5) and 29: for a valid date, a period of more months ends later. -/
theorem addMonths_toDays_le_of_le {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays :=
  Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
    (addMonths_key_le_of_le d h)

/-! ## Annex I and Art. 3(4): the forms of serious crime -/

/-- Annex I: the forms of serious crime with which Eurojust is competent to deal (Art. 3(1)). -/
inductive CrimeForm where
  | terrorism | organisedCrime | drugTrafficking | moneyLaundering | nuclearRadioactive
  | immigrantSmuggling | traffickingInHumanBeings | motorVehicleCrime | murderGrievousInjury
  | organTrade | kidnapping | racismXenophobia | robberyAggravatedTheft | culturalGoods
  | swindlingFraud | financialInterests | insiderDealing | racketeeringExtortion
  | counterfeitingPiracy | forgeryAdministrativeDocuments | forgeryMoney | computerCrime
  | corruption | armsTrafficking | endangeredAnimals | endangeredPlants | environmentalCrime
  | hormonalSubstances | sexualAbuse | coreInternationalCrimes
  deriving DecidableEq, Repr

/-- Annex I: the list, in the order of the text. -/
def CrimeForm.all : List CrimeForm :=
  [.terrorism, .organisedCrime, .drugTrafficking, .moneyLaundering, .nuclearRadioactive,
   .immigrantSmuggling, .traffickingInHumanBeings, .motorVehicleCrime, .murderGrievousInjury,
   .organTrade, .kidnapping, .racismXenophobia, .robberyAggravatedTheft, .culturalGoods,
   .swindlingFraud, .financialInterests, .insiderDealing, .racketeeringExtortion,
   .counterfeitingPiracy, .forgeryAdministrativeDocuments, .forgeryMoney, .computerCrime,
   .corruption, .armsTrafficking, .endangeredAnimals, .endangeredPlants, .environmentalCrime,
   .hormonalSubstances, .sexualAbuse, .coreInternationalCrimes]

/-- Annex I lists thirty forms of serious crime. -/
theorem CrimeForm.all_length : CrimeForm.all.length = 30 := rfl

/-- Annex I: the list is complete. -/
theorem CrimeForm.mem_all (c : CrimeForm) : c ∈ CrimeForm.all := by
  cases c <;> decide

/-- Art. 3(4): the links that make an offence a related criminal offence. -/
inductive RelatedLink where
  /-- Art. 3(4)(a): committed to procure the means of committing an Annex I crime. -/
  | procureMeans
  /-- Art. 3(4)(b): committed to facilitate or commit an Annex I crime. -/
  | facilitate
  /-- Art. 3(4)(c): committed to ensure the impunity of those committing an Annex I crime. -/
  | ensureImpunity
  deriving DecidableEq, Repr

/-- Arts. 3(1), 3(3) and 3(4): the offence of a case. -/
inductive Offence where
  /-- Art. 3(1): a form of serious crime listed in Annex I. -/
  | annexI (c : CrimeForm)
  /-- Art. 3(4): an offence related to an Annex I crime. -/
  | related (c : CrimeForm) (link : RelatedLink)
  /-- Art. 3(3): another form of crime. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(1) and (4): the offence falls within Eurojust's competence. -/
def Offence.inCompetence : Offence → Bool
  | .annexI _ => true
  | .related _ _ => true
  | .other => false

/-! ## Arts. 2 and 3: competence and its exercise -/

/-- Art. 3: a Member State, as in Regulation 2017/1939 (the same 27 States). -/
abbrev MS := EuLaw.Budget.EPPO.MemberState

/-- Arts. 2 and 3: the facts of a case relevant to Eurojust's competence. -/
structure Case where
  /-- Art. 3(1), (3), (4): the offence. -/
  offence : Offence
  /-- Art. 2(1): the Member States affected, without repetition. -/
  states : List MS
  /-- Art. 3(1): the day on which Eurojust would act. -/
  date : Date
  /-- Art. 2(1): the case requires prosecution on common bases. -/
  commonBases : Bool := false
  /-- Art. 3(5): a third country or an international organisation is also affected. -/
  thirdPartyAffected : Bool := false
  /-- Art. 3(5): an Art. 52 cooperation agreement or arrangement exists with it. -/
  cooperationAgreement : Bool := false
  /-- Art. 3(5): an essential interest in providing assistance in the specific case. -/
  essentialInterest : Bool := false
  /-- Art. 3(6): repercussions at Union level. -/
  unionRepercussions : Bool := false
  /-- Arts. 2(3), 3(3), 3(6): request of a competent authority of a Member State. -/
  requestByAuthority : Bool := false
  /-- Art. 3(6): request of the Commission. -/
  requestByCommission : Bool := false
  /-- Art. 3(6): the Member State concerned opposes the Commission's request. -/
  memberStateOpposes : Bool := false
  /-- Art. 3(1) and (2): the EPPO has competence for the crime. -/
  eppoCompetent : Bool := false
  /-- Art. 3(1) and (2): the EPPO exercises (does not decline) its competence. -/
  eppoExercises : Bool := false
  /-- Art. 3(1): request of the non-participating Member States involved. -/
  requestByNonParticipants : Bool := false
  /-- Arts. 2(3) and 3(1): request of the EPPO. -/
  requestByEPPO : Bool := false

/-- Art. 3(1) and (4): Eurojust is competent for the crime (the material scope). -/
def Case.competent (c : Case) : Bool := c.offence.inCompetence

/-- Art. 2(1): the crime affects two or more Member States or requires prosecution on common
    bases. -/
def Case.crossBorder (c : Case) : Bool := decide (2 ≤ c.states.length) || c.commonBases

/-- Art. 3(1): a Member State not participating in the enhanced cooperation on the EPPO is
    involved (participation as of the day of the case, Reg 2017/1939 Art. 120(2)). -/
def Case.nonParticipantInvolved (c : Case) : Bool :=
  c.states.any (fun ms => !ms.participates c.date)

/-- Art. 3(1), exception: non-participating Member States are also involved, and those Member
    States or the EPPO request Eurojust's action. -/
def Case.art3_1Exception (c : Case) : Bool :=
  c.nonParticipantInvolved && (c.requestByNonParticipants || c.requestByEPPO)

/-- Art. 3(1): from the day the EPPO assumed its tasks (Reg 2017/1939 Art. 120(2)), Eurojust does
    not exercise its competence for crimes for which the EPPO exercises its competence, outside
    the exception. -/
def Case.eppoBar (c : Case) : Bool :=
  EuLaw.Budget.EPPO.operational c.date && c.eppoCompetent && c.eppoExercises &&
    !c.art3_1Exception

/-- Art. 3(1) and (2): Eurojust may exercise its competence for the crime. -/
def Case.mayExercise (c : Case) : Bool := c.competent && !c.eppoBar

/-- Arts. 3(1), 3(3), 3(4): the material scope of Eurojust's action: an Annex I or related crime,
    or another crime where a competent national authority requests assistance. -/
def Case.materialScope (c : Case) : Bool := c.competent || c.requestByAuthority

/-- Art. 2(1) with Art. 3(1) and (3): the ordinary task, for cross-border cases. -/
def Case.art2Task (c : Case) : Bool := c.crossBorder && c.materialScope

/-- Art. 3(5): a single Member State and a third country or international organisation, with an
    Art. 52 agreement or an essential interest. -/
def Case.art3_5 (c : Case) : Bool :=
  c.states.length == 1 && c.thirdPartyAffected && c.materialScope &&
    (c.cooperationAgreement || c.essentialInterest)

/-- Art. 3(6): a single Member State, repercussions at Union level, on request of that Member State
    or of the Commission (unless the Member State opposes). -/
def Case.art3_6 (c : Case) : Bool :=
  c.states.length == 1 && !c.thirdPartyAffected && c.unionRepercussions && c.materialScope &&
    (c.requestByAuthority || (c.requestByCommission && !c.memberStateOpposes))

/-- Arts. 2(1), 3(1), 3(3), 3(5), 3(6): Eurojust may act in the case. -/
def Case.mayAct (c : Case) : Bool :=
  !c.eppoBar && (c.art2Task || c.art3_5 || c.art3_6)

/-- Art. 3(1): where the EPPO is operational and exercises its competence for the crime, and the
    exception does not apply, Eurojust neither exercises its competence nor acts in the case. -/
theorem not_competent_where_eppo_exercises (c : Case)
    (hop : EuLaw.Budget.EPPO.operational c.date = true) (hc : c.eppoCompetent = true)
    (he : c.eppoExercises = true) (hx : c.art3_1Exception = false) :
    c.mayExercise = false ∧ c.mayAct = false := by
  have hb : c.eppoBar = true := by simp [Case.eppoBar, hop, hc, he, hx]
  simp [Case.mayExercise, Case.mayAct, hb]

/-- Art. 3(1): if every Member State in the case participates in the EPPO, the exception can never
    apply, whoever requests. -/
theorem no_exception_of_all_participate (c : Case)
    (hall : ∀ ms ∈ c.states, ms.participates c.date = true) :
    c.art3_1Exception = false := by
  have hn : c.nonParticipantInvolved = false := by
    unfold Case.nonParticipantInvolved
    rw [List.any_eq_false]
    intro ms hms
    simp [hall ms hms]
  simp [Case.art3_1Exception, hn]

/-- Art. 3(1): a case among participating Member States only, which the EPPO handles, is outside
    Eurojust's action. -/
theorem eppo_participants_only (c : Case)
    (hop : EuLaw.Budget.EPPO.operational c.date = true) (hc : c.eppoCompetent = true)
    (he : c.eppoExercises = true) (hall : ∀ ms ∈ c.states, ms.participates c.date = true) :
    c.mayAct = false :=
  (not_competent_where_eppo_exercises c hop hc he (no_exception_of_all_participate c hall)).2

/-- Art. 3(2): where the EPPO has no competence or decides not to exercise it, the Art. 3(1) bar
    does not apply and Eurojust exercises its competence. -/
theorem art3_2_no_bar (c : Case) (h : c.eppoCompetent = false ∨ c.eppoExercises = false) :
    c.eppoBar = false := by
  rcases h with h | h <;> simp [Case.eppoBar, h]

/-- Art. 3(2): in particular, for crimes against the financial interests of the Union, Eurojust
    exercises its competence whenever the EPPO does not. -/
theorem art3_2_pif (c : Case) (hpif : c.offence = .annexI .financialInterests)
    (h : c.eppoCompetent = false ∨ c.eppoExercises = false) : c.mayExercise = true := by
  simp [Case.mayExercise, Case.competent, hpif, Offence.inCompetence, art3_2_no_bar c h]

/-- Art. 3(1): before the EPPO assumed its tasks (1 June 2021), the bar did not apply. -/
theorem no_bar_before_eppo (c : Case) (h : EuLaw.Budget.EPPO.operational c.date = false) :
    c.eppoBar = false := by
  simp [Case.eppoBar, h]

/-- Art. 3(1): competence (as opposed to its exercise) depends only on the offence. -/
theorem competent_iff (c : Case) : c.competent = true ↔ c.offence ≠ .other := by
  cases h : c.offence <;> simp [Case.competent, h, Offence.inCompetence]

/-- Art. 3(1), (3): a crime outside Annex I without any request is outside Eurojust's action. -/
theorem other_needs_request (c : Case) (ho : c.offence = .other)
    (hr : c.requestByAuthority = false) : c.mayAct = false := by
  simp [Case.mayAct, Case.art2Task, Case.art3_5, Case.art3_6, Case.materialScope,
    Case.competent, ho, hr, Offence.inCompetence]

/-- Art. 3(1): a Danish-German fraud case the EPPO handles, on 11 December 2026, at the request of
    Denmark (not participating). -/
def exceptionCase : Case :=
  { offence := .annexI .financialInterests, states := [.DK, .DE], date := ⟨2026, 12, 11⟩,
    eppoCompetent := true, eppoExercises := true, requestByNonParticipants := true }

/-- Art. 3(1): the claim "Eurojust may never act where the EPPO exercises its competence" is false:
    the exception for non-participating Member States applies. -/
theorem eppo_bar_not_unconditional :
    exceptionCase.eppoCompetent = true ∧ exceptionCase.eppoExercises = true ∧
      exceptionCase.mayExercise = true ∧ exceptionCase.mayAct = true := by
  decide

/-- Art. 3(1): the same case without Denmark's (or the EPPO's) request is barred. -/
theorem exception_needs_request :
    ({ exceptionCase with requestByNonParticipants := false } : Case).mayAct = false := by
  decide

/-! ## Art. 4: operational functions -/

/-- Art. 4(4): Eurojust issues a written opinion where two or more Member States cannot agree
    which of them should investigate or prosecute after an Art. 4(2)(a) or (b) request. -/
def opinionDue (statesInDisagreement : Nat) (requestUnder4_2ab : Bool) : Bool :=
  requestUnder4_2ab && decide (2 ≤ statesInDisagreement)

/-- Art. 4(6): grounds on which national authorities may refuse a request or opinion. -/
structure RefusalGrounds where
  /-- Art. 4(6): harm to essential national security interests. -/
  nationalSecurity : Bool := false
  /-- Art. 4(6): jeopardy to the success of an ongoing investigation. -/
  investigation : Bool := false
  /-- Art. 4(6): jeopardy to the safety of an individual. -/
  safety : Bool := false

/-- Art. 4(6): the national authority may refuse to comply. -/
def RefusalGrounds.mayRefuse (g : RefusalGrounds) : Bool :=
  g.nationalSecurity || g.investigation || g.safety

/-! ## Arts. 7 and 8: national members -/

/-- Art. 7(5): the term of office of national members and deputies, in years. -/
def termYears : Nat := 5

/-- Art. 7(5): the end of the term after `renewals` renewals. -/
def termEnd (start : Date) (renewals : Nat) : Date :=
  start.addMonths (12 * termYears * (renewals + 1))

/-- Art. 7(5), with Art. 80(2): the term is renewable once; for members seconded under Decision
    2002/187/JHA, only renewals under this Regulation count. -/
def mayRenew (renewalsUnderRegulation : Nat) : Bool := renewalsUnderRegulation == 0

/-- Art. 7(5): renewable once only. -/
theorem mayRenew_iff (n : Nat) : mayRenew n = true ↔ n = 0 := by
  simp [mayRenew]

/-- Art. 7(5): with its single renewal, a national member serves ten years. -/
theorem termEnd_one_renewal (s : Date) : termEnd s 1 = s.addMonths 120 := by
  unfold termEnd termYears; rfl

/-- Art. 7(5): a renewal extends the term. -/
theorem termEnd_mono {s : Date} (hs : s.Valid) {a b : Nat} (h : a ≤ b) :
    (termEnd s a).toDays ≤ (termEnd s b).toDays := by
  unfold termEnd termYears
  exact addMonths_toDays_le_of_le hs (by
    have : 12 * 5 * (a + 1) ≤ 12 * 5 * (b + 1) := Nat.mul_le_mul_left _ (by omega)
    exact this)

/-- Art. 7(5), second sentence: the facts for remaining in office after the term. -/
structure Holdover where
  /-- Art. 7(5): the deputy is unable to act on behalf of or substitute for the member. -/
  deputyUnable : Bool := false
  /-- Art. 7(5): the Member State consents. -/
  memberStateConsents : Bool := false
  /-- Art. 7(5): the term has been renewed or the member replaced. -/
  renewedOrReplaced : Bool := false

/-- Art. 7(5): the national member is in office on day `d`. -/
def inOffice (start : Date) (renewals : Nat) (h : Holdover) (d : Date) : Bool :=
  decide (d < termEnd start renewals) ||
    (h.deputyUnable && h.memberStateConsents && !h.renewedOrReplaced)

/-- Arts. 7(7) and 14(2): who casts the vote of a Member State's national desk. -/
inductive Voter where
  | nationalMember | deputy | assistant
  deriving DecidableEq, Repr

/-- Art. 14(2) with Art. 7(7): the member votes; in the member's absence the deputy; in the
    deputy's absence an Assistant with the status of Art. 7(4). -/
def voter (memberPresent deputyPresent assistantPresent assistantHasStatus : Bool) :
    Option Voter :=
  if memberPresent then some .nationalMember
  else if deputyPresent then some .deputy
  else if assistantPresent && assistantHasStatus then some .assistant
  else none

/-- Art. 7(7): an Assistant without the status of Art. 7(4) never votes. -/
theorem assistant_needs_status (m d a : Bool) : voter m d a false ≠ some .assistant := by
  cases m <;> cases d <;> cases a <;> simp [voter]

/-- Art. 8(3) to (5): the route available to a national member for a measure. -/
inductive Art8Route where
  /-- Art. 8(3): with the agreement of the competent national authority. -/
  | withAgreement
  /-- Art. 8(4): urgent case, authority not identifiable or contactable in time. -/
  | urgent
  /-- Art. 8(5): only a proposal to the competent national authority. -/
  | proposalOnly
  /-- No power under Art. 8(3) to (5). -/
  | none
  deriving DecidableEq, Repr

/-- Art. 8(3) to (5): `conflict` is a conflict with constitutional rules or fundamental aspects
    of the criminal justice system (Art. 8(5)(a), (b)). -/
def art8Route (conflict agreement urgentUnreachable : Bool) : Art8Route :=
  if conflict then .proposalOnly
  else if agreement then .withAgreement
  else if urgentUnreachable then .urgent
  else .none

/-- Art. 8(4): the national member informs the competent authority as soon as possible. -/
def Art8Route.mustInform : Art8Route → Bool
  | .urgent => true
  | _ => false

/-! ## Arts. 10 to 14, 17, 31(4), 71(2): the College -/

/-- Art. 10(1): the number of members of the College. -/
def collegeSize (nationalMembers : Nat) (management : Bool) : Nat :=
  nationalMembers + if management then 1 else 0

/-- Arts. 5, 11, 14, 31, 71: the majorities, both counted on the members of the College. -/
inductive Threshold where
  /-- Art. 14(1): a majority of the members. -/
  | majority
  /-- Arts. 5(2)(d), (e), 5(5), 11(1), (6), 31(4), 71(2): two thirds of the members. -/
  | twoThirds
  deriving DecidableEq, Repr

/-- Arts. 5 and 14: `votes` in favour out of `members` reach the threshold. -/
def Threshold.passes : Threshold → Nat → Nat → Bool
  | .majority, votes, members => decide (members < 2 * votes)
  | .twoThirds, votes, members => decide (2 * members ≤ 3 * votes)

/-- Arts. 5, 11, 14, 31, 71: the College decisions modelled. -/
inductive Decision where
  /-- Art. 14(1): any decision for which the Regulation states no other rule. -/
  | ordinary
  /-- Art. 5(2)(d): the annual budget. -/
  | budget
  /-- Art. 5(2)(e): the programming document of Art. 15. -/
  | programmingDocument
  /-- Art. 5(2)(e): the annual report. -/
  | annualReport
  /-- Art. 5(5): the rules of procedure; `fallback` once two-thirds cannot be reached. -/
  | rulesOfProcedure (fallback : Bool)
  /-- Art. 11(1): election of the President, in round `round`. -/
  | electPresident (round : Nat)
  /-- Art. 11(1): election of a Vice-President, in round `round`. -/
  | electVicePresident (round : Nat)
  /-- Art. 31(4): a data subject's access request on which the national members disagree. -/
  | accessRequest
  /-- Art. 71(2): internal language arrangements. -/
  | languageArrangements
  deriving DecidableEq, Repr

/-- Arts. 5(2)(d), (e), 5(5), 11(1), 14(1), 31(4), 71(2): the threshold of each decision. -/
def Decision.threshold : Decision → Threshold
  | .ordinary => .majority
  | .budget | .programmingDocument | .annualReport => .twoThirds
  | .rulesOfProcedure fb => if fb then .majority else .twoThirds
  | .electPresident _ => .twoThirds
  | .electVicePresident r => if r ≤ 2 then .twoThirds else .majority
  | .accessRequest | .languageArrangements => .twoThirds

/-- Art. 14: the decision is adopted with `votes` out of `members`. -/
def adopted (d : Decision) (votes members : Nat) : Bool := d.threshold.passes votes members

/-- Art. 11(6): dismissal of the President or a Vice-President, on a proposal of one third of the
    members, by two thirds of the members excluding the person concerned. -/
def dismissed (proposers votes members : Nat) : Bool :=
  decide (members ≤ 3 * proposers) && Threshold.twoThirds.passes votes (members - 1)

/-- Art. 13(2): a meeting is due at the request of at least one third of the members. -/
def meetingOnRequest (requesters members : Nat) : Bool := decide (members ≤ 3 * requesters)

/-- Art. 13(2): the minimum number of College meetings per month. -/
def minMeetingsPerMonth : Nat := 1

/-- Art. 11(4): the term of the President and Vice-Presidents, in years; re-election once. -/
def presidentTermYears : Nat := 4

/-- Art. 11(4): the President or a Vice-President may be re-elected once. -/
def mayBeReelected (reelections : Nat) : Bool := reelections == 0

/-- Art. 17(3): the term of the Administrative Director, in years. -/
def directorTermYears : Nat := 4

/-- Art. 17(4): the term may be extended once, for no more than four years. -/
def validDirectorExtension (priorExtensions years : Nat) : Bool :=
  priorExtensions == 0 && decide (years ≤ 4)

/-- Art. 12(2): a Member State whose national member is President may claim compensation, on a
    justified request. -/
def compensationAvailable (elected requested justified : Bool) : Bool :=
  elected && requested && justified

/-- Art. 12(3): the compensation equals 50 % of the national salary of the seconded person (cents;
    living costs are compensated separately). -/
def compensationCents (salaryCents : Nat) : Nat := salaryCents / 2

/-- Helper for Art. 14: two thirds of a non-empty College is a majority. -/
theorem twoThirds_imp_majority {v n : Nat} (hn : 0 < n)
    (h : Threshold.twoThirds.passes v n = true) : Threshold.majority.passes v n = true := by
  simp [Threshold.passes] at *
  omega

/-- Art. 14: more votes never lose a vote. -/
theorem passes_mono (t : Threshold) {v w : Nat} (n : Nat) (h : v ≤ w)
    (hv : t.passes v n = true) : t.passes w n = true := by
  cases t <;> simp [Threshold.passes] at * <;> omega

/-- Art. 11(1): the President is never elected by a simple majority, in any round. -/
theorem president_always_twoThirds (r : Nat) :
    (Decision.electPresident r).threshold = .twoThirds := rfl

/-- Art. 11(1): from the third round, a Vice-President is elected by a simple majority. -/
theorem vicePresident_third_round (r : Nat) (h : 3 ≤ r) :
    (Decision.electVicePresident r).threshold = .majority := by
  simp [Decision.threshold]; omega

/-- Art. 11(1): with 27 members, 14 votes elect a Vice-President in round 3 but not the
    President. -/
theorem vp_but_not_president :
    adopted (.electVicePresident 3) 14 27 = true ∧ adopted (.electPresident 3) 14 27 = false := by
  decide

/-- Art. 5(2)(d): the budget needs 18 of 27 members; 17 is not enough. -/
theorem budget_27 : adopted .budget 18 27 = true ∧ adopted .budget 17 27 = false := by decide

/-! ## Art. 21: information exchange -/

/-- Art. 21(5)(a): the listed offences. -/
inductive Art21Offence where
  | traffickingInHumanBeings | sexualAbuse | drugTrafficking | firearms | corruption
  | financialInterests | forgeryMoney | moneyLaundering | computerCrime
  deriving DecidableEq, Repr

/-- Art. 21(5)(a): the penalty threshold chosen by the Member State, five or six years. -/
inductive PenaltyThreshold where
  | five | six
  deriving DecidableEq, Repr

/-- Art. 21(5)(a): the threshold in years. -/
def PenaltyThreshold.years : PenaltyThreshold → Nat
  | .five => 5
  | .six => 6

/-- Art. 21(5): the facts of a case. -/
structure Art21Case where
  /-- Art. 21(5): the number of Member States affected. -/
  statesAffected : Nat
  /-- Art. 21(5): the number of Member States to which judicial cooperation requests or
      decisions were transmitted. -/
  statesRequested : Nat
  /-- Art. 21(5)(a): the listed offence, if any. -/
  offence : Option Art21Offence := none
  /-- Art. 21(5)(a): the maximum custodial sentence in the requesting or issuing State, years. -/
  maxPenaltyYears : Nat := 0
  /-- Art. 21(5)(a): the threshold decided by that Member State. -/
  threshold : PenaltyThreshold := .five
  /-- Art. 21(5)(b): factual indications that a criminal organisation is involved. -/
  criminalOrganisation : Bool := false
  /-- Art. 21(5)(c): serious cross-border dimension or Union repercussions. -/
  seriousCrossBorder : Bool := false

/-- Art. 21(5)(a): a listed offence punishable by at least the national threshold. -/
def Art21Case.pointA (c : Art21Case) : Bool :=
  c.offence.isSome && decide (c.threshold.years ≤ c.maxPenaltyYears)

/-- Art. 21(5): the national member must be informed without undue delay. -/
def Art21Case.triggers (c : Art21Case) : Bool :=
  decide (3 ≤ c.statesAffected) && decide (2 ≤ c.statesRequested) &&
    (c.pointA || c.criminalOrganisation || c.seriousCrossBorder)

/-- Art. 21(6): the other triggers. -/
structure Art21_6 where
  /-- Art. 21(6)(a): conflicts of jurisdiction have arisen or are likely to arise. -/
  conflictOfJurisdiction : Bool := false
  /-- Art. 21(6)(b): countries affected by a controlled delivery. -/
  deliveryCountries : Nat := 0
  /-- Art. 21(6)(b): of which Member States. -/
  deliveryMemberStates : Nat := 0
  /-- Art. 21(6)(c): repeated difficulties or refusals in judicial cooperation. -/
  repeatedDifficulties : Bool := false

/-- Art. 21(6): the national member must be informed. -/
def Art21_6.triggers (c : Art21_6) : Bool :=
  c.conflictOfJurisdiction ||
    (decide (3 ≤ c.deliveryCountries) && decide (2 ≤ c.deliveryMemberStates)) ||
    c.repeatedDifficulties

/-- Art. 21(4), (5), (6), with the exemptions of Art. 21(7) (essential national security,
    safety of individuals) and Art. 21(10) (already transmitted). -/
def mustInform (trigger securityOrSafety alreadyTransmitted : Bool) : Bool :=
  trigger && !securityOrSafety && !alreadyTransmitted

/-- Art. 21(2): a transmission is a request for assistance only if the authority says so. -/
def isRequestForAssistance (specified : Bool) : Bool := specified

/-- Art. 21(5): a case affecting only two Member States never triggers the duty. -/
theorem art21_5_needs_three (c : Art21Case) (h : c.statesAffected ≤ 2) : c.triggers = false := by
  simp [Art21Case.triggers]; omega

/-- Art. 21(5)(a): a Member State choosing five years reports every case one choosing six years
    would report. -/
theorem threshold_five_wider (c : Art21Case) (h : ({ c with threshold := .six }).pointA = true) :
    ({ c with threshold := .five }).pointA = true := by
  obtain ⟨sa, sr, off, m, th, co, sc⟩ := c
  have h' : (off.isSome && decide (6 ≤ m)) = true := h
  show (off.isSome && decide (5 ≤ m)) = true
  have h6 : 6 ≤ m := by
    cases hs : off.isSome <;> simp [hs] at h'
    exact h'
  have hs : off.isSome = true := by
    cases hs : off.isSome <;> simp [hs] at h' ⊢
  simp [hs]
  omega

/-! ## Art. 21a: terrorism cases -/

/-- Art. 21a(1), (2), (6): the facts of a terrorism case (offences of Directive 2017/541,
    Art. 21a(3)). -/
structure TerrorismCase where
  /-- Art. 21a(1): referred to the judicial authorities (or prosecuted, tried or decided). -/
  judicialStage : Bool
  /-- Art. 21a(1): the case, due to its specific circumstances, clearly affects only one Member
      State. -/
  clearlyOneMemberState : Bool := false
  /-- Art. 21a(2)(a): sharing would jeopardise an investigation or the safety of an individual. -/
  jeopardy : Bool := false
  /-- Art. 21a(2)(b): sharing would be contrary to essential security interests. -/
  securityInterests : Bool := false
  /-- Art. 21a(6): the information was already transmitted to Eurojust. -/
  alreadyTransmitted : Bool := false

/-- Art. 21a(1), (2), (6): the national member must be informed, whether or not a link with
    another Member State or a third country is known. -/
def TerrorismCase.mustInform (c : TerrorismCase) : Bool :=
  c.judicialStage && !c.clearlyOneMemberState && !c.jeopardy && !c.securityInterests &&
    !c.alreadyTransmitted

/-- Art. 21a(4) and Annex III: the points of data transmitted. -/
inductive AnnexIIIPoint where
  /-- Annex III(a): identification of the person. -/
  | identification
  /-- Annex III(b): the terrorist offence. -/
  | offence
  /-- Annex III(c): the national proceedings. -/
  | proceedings
  /-- Annex III(d): fingerprints and photographs. -/
  | biometric
  deriving DecidableEq, Repr

/-- Art. 21a(4): Annex III point (d) data are transmitted only if held by or communicable to the
    national authorities under national law and necessary to identify the data subject reliably
    under Art. 27(5). -/
def mayTransmit (p : AnnexIIIPoint) (heldUnderNationalLaw necessaryForIdentification : Bool) :
    Bool :=
  match p with
  | .biometric => heldUnderNationalLaw && necessaryForIdentification
  | _ => true

/-- Art. 21a(5): the target day (day number) for reporting a change, where possible: 10 working
    days after the change, counted under Reg 1182/71 with the holidays `hol`. -/
def updateTarget (hol : List Date) (changeDay : Nat) : Nat :=
  EuLaw.Institutions.AccessToDocuments.addWorkingDays hol changeDay 10

/-- Art. 21a(5): ten working days are at least ten calendar days. -/
theorem updateTarget_ge (hol : List Date) (n : Nat) : n + 10 ≤ updateTarget hol n :=
  EuLaw.Institutions.AccessToDocuments.le_addWorkingDays hol n 10

/-- Art. 21a(1): a case clearly affecting only one Member State is not reported. -/
theorem one_state_not_reported (c : TerrorismCase) (h : c.clearlyOneMemberState = true) :
    c.mustInform = false := by
  simp [TerrorismCase.mustInform, h]

/-! ## Art. 29: storage time limits -/

/-- Helper for Art. 29: the earlier of two optional day numbers. -/
def minOpt : Option Nat → Option Nat → Option Nat
  | some a, some b => some (min a b)
  | some a, none => some a
  | none, b => b

/-- Art. 29(1) and (1a): "the first applicable date" among optional day numbers. -/
def firstDate (l : List (Option Nat)) : Option Nat := l.foldr minOpt none

/-- Art. 29(1) and (1a): the first applicable date is no later than any applicable date. -/
theorem firstDate_le : ∀ (l : List (Option Nat)) (x : Nat), some x ∈ l →
    ∃ s, firstDate l = some s ∧ s ≤ x
  | [], x, h => by simp at h
  | o :: t, x, h => by
    simp only [List.mem_cons] at h
    show ∃ s, minOpt o (firstDate t) = some s ∧ s ≤ x
    rcases h with h | h
    · subst h
      cases firstDate t with
      | none => exact ⟨x, rfl, Nat.le_refl _⟩
      | some y => exact ⟨min x y, rfl, Nat.min_le_left _ _⟩
    · obtain ⟨s, hs, hsx⟩ := firstDate_le t x h
      rw [hs]
      cases o with
      | none => exact ⟨s, rfl, hsx⟩
      | some a => exact ⟨min a s, rfl, by omega⟩

/-- Art. 29(1)(c) and (e): three years. -/
def storageYears : Nat := 3

/-- Art. 29(1): the dates for operational personal data in general. -/
structure Storage where
  /-- Art. 29(1)(a): prosecution barred in all Member States concerned. -/
  limitationAll : Option Date := none
  /-- Art. 29(1)(b): Eurojust informed of a final acquittal. -/
  acquittalInformed : Option Date := none
  /-- Art. 29(1)(c): the judicial decision of the last Member State concerned became final. -/
  lastFinalDecision : Option Date := none
  /-- Art. 29(1)(d): coordination agreed to be no longer necessary. -/
  coordinationEnded : Option Date := none
  /-- Art. 29(1)(d): an Art. 21(5) or (6) duty to inform Eurojust exists. -/
  art21Duty : Bool := false
  /-- Art. 29(1)(e): data transmitted under Art. 21(5) or (6). -/
  transmittedUnder21 : Option Date := none

/-- Art. 29(1): the day number beyond which the data may not be stored. -/
def Storage.limit (s : Storage) : Option Nat :=
  firstDate
    [s.limitationAll.map Date.toDays,
     s.acquittalInformed.map Date.toDays,
     s.lastFinalDecision.map (fun d => (d.addMonths (12 * storageYears)).toDays),
     (if s.art21Duty then none else s.coordinationEnded.map Date.toDays),
     s.transmittedUnder21.map (fun d => (d.addMonths (12 * storageYears)).toDays)]

/-- Art. 29(1)(c): never stored beyond three years after the last final decision. -/
theorem limit_le_final (s : Storage) {d : Date} (hd : s.lastFinalDecision = some d) :
    ∃ t, s.limit = some t ∧ t ≤ (d.addMonths 36).toDays := by
  apply firstDate_le
  simp [hd, storageYears]

/-- Art. 29(1)(a): never stored beyond the limitation date. -/
theorem limit_le_limitation (s : Storage) {d : Date} (hd : s.limitationAll = some d) :
    ∃ t, s.limit = some t ∧ t ≤ d.toDays := by
  apply firstDate_le
  simp [hd]

/-- Art. 29(1a): the dates for data transmitted under Art. 21a. -/
structure TerrorismStorage where
  /-- Art. 29(1a)(a): prosecution barred in all Member States concerned. -/
  limitationAll : Option Date := none
  /-- Art. 29(1a)(b): the last judicial decision became final. -/
  lastFinalDecision : Option Date := none
  /-- Art. 29(1a)(b): that decision is an acquittal or a final decision not to prosecute. -/
  acquittalOrNoProsecution : Bool := false
  /-- Art. 29(1a)(c): Eurojust informed of an Art. 27(5) decision of the national authority. -/
  art27_5Decision : Option Date := none

/-- Art. 29(1a)(b): five years, or two after an acquittal or a final decision not to prosecute. -/
def TerrorismStorage.years (s : TerrorismStorage) : Nat :=
  if s.acquittalOrNoProsecution then 2 else 5

/-- Art. 29(1a): the day number beyond which Art. 21a data may not be stored. -/
def TerrorismStorage.limit (s : TerrorismStorage) : Option Nat :=
  firstDate
    [s.limitationAll.map Date.toDays,
     s.lastFinalDecision.map (fun d => (d.addMonths (12 * s.years)).toDays),
     s.art27_5Decision.map Date.toDays]

/-- Art. 29(1a)(b): an acquittal shortens storage compared with a conviction on the same day. -/
theorem acquittal_shorter {d : Date} (hd : d.Valid) :
    (d.addMonths (12 * ({ acquittalOrNoProsecution := true } : TerrorismStorage).years)).toDays ≤
      (d.addMonths (12 * ({ } : TerrorismStorage).years)).toDays :=
  addMonths_toDays_le_of_le hd (by decide)

/-- Art. 29(1a)(b): never stored beyond five years after the last final decision. -/
theorem terror_limit_le_five (s : TerrorismStorage) {d : Date} (hv : d.Valid)
    (hd : s.lastFinalDecision = some d) :
    ∃ t, s.limit = some t ∧ t ≤ (d.addMonths 60).toDays := by
  obtain ⟨t, ht, hle⟩ := firstDate_le
    [s.limitationAll.map Date.toDays,
     s.lastFinalDecision.map (fun d => (d.addMonths (12 * s.years)).toDays),
     s.art27_5Decision.map Date.toDays]
    ((d.addMonths (12 * s.years)).toDays) (by simp [hd])
  refine ⟨t, ht, Nat.le_trans hle (addMonths_toDays_le_of_le hv ?_)⟩
  unfold TerrorismStorage.years; split <;> decide

/-- Art. 29(2), second subparagraph, and 29(4): the `k`-th three-yearly review date. -/
def reviewDate (entered : Date) (k : Nat) : Date := entered.addMonths (36 * k)

/-- Art. 29(2): reviews follow one another. -/
theorem reviewDate_mono {e : Date} (he : e.Valid) (k : Nat) :
    (reviewDate e k).toDays ≤ (reviewDate e (k + 1)).toDays :=
  addMonths_toDays_le_of_le he (by omega)

/-- Art. 29(2), third subparagraph: the EDPS is informed when Art. 27(4) data are stored more
    than five years. -/
def edpsInformed (art27_4Data : Bool) (entered now : Date) : Bool :=
  art27_4Data && decide (entered.addMonths 60 < now)

/-- Art. 29(3): after a review before a deadline, data are kept until the next review only on a
    decision with recorded reasons; otherwise they are deleted automatically. -/
def keptAfterReview (decisionToContinue reasonsRecorded : Bool) : Bool :=
  decisionToContinue && reasonsRecorded

/-- Art. 29(7): exceptions to the destruction of the file under Art. 29(5). -/
structure DestructionExceptions where
  /-- Art. 29(7)(a): destruction would damage a data subject who requires protection. -/
  protectedSubject : Bool := false
  /-- Art. 29(7)(b): accuracy contested by the data subject (during verification). -/
  accuracyContested : Bool := false
  /-- Art. 29(7)(c): proof or legal claims. -/
  proofOrClaims : Bool := false
  /-- Art. 29(7)(d): the data subject asks for restriction instead of erasure. -/
  restrictionRequested : Bool := false
  /-- Art. 29(7)(e): archiving in the public interest or statistics. -/
  archivingOrStatistics : Bool := false

/-- Art. 29(5) and (7): the file is destroyed once the last automated item's deadline expired,
    unless an exception applies (original documents are returned, not destroyed). -/
def destroyFile (lastDeadlineExpired : Bool) (x : DestructionExceptions) : Bool :=
  lastDeadlineExpired && !(x.protectedSubject || x.accuracyContested || x.proofOrClaims ||
    x.restrictionRequested || x.archivingOrStatistics)

/-! ## Art. 31: right of access -/

/-- Art. 31(1): a national supervisory authority refers the request within one month. -/
def referralDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 1)

/-- Art. 31(2): Eurojust answers within three months of its receipt. -/
def answerDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 3)

/-- Art. 31(2): the answer is due no earlier than three calendar months after receipt. -/
theorem answer_after_three_months (hol : List Date) (r : Date) :
    (r.addMonths 3).toDays ≤ answerDeadline hol r :=
  lastDay_le_periodEnd hol r (.months 3)

/-- Art. 31(3): Eurojust complies with an objection of a Member State. -/
def grantAccess (proposedGrant memberStateObjects : Bool) : Bool :=
  proposedGrant && !memberStateObjects

/-! ## Art. 80: transitional arrangements -/

/-- Art. 80(9), as amended by Regulation 2025/2082: the last day of use of the old case
    management system. -/
def oldCmsCutoff : Date := ⟨2027, 12, 1⟩

/-- Art. 80(9): the old case management system may still be used on day `d`. -/
def oldCmsUsable (d : Date) (newSystemAndMigrationDone : Bool) : Bool :=
  decide (d ≤ oldCmsCutoff) && !newSystemAndMigrationDone

/-- Art. 80(10), (11): the first day of the month following two years after the entry into force
    of the Art. 22b implementing act, the end of the use of other channels (Art. 22a(1)) and of
    non-semi-automated transmission (Art. 22a(3)). -/
def channelTransitionEnd (implementingActInForce : Date) : Date :=
  EuLaw.Institutions.OfficialJournal.firstDayOfNthMonthFollowing
    (implementingActInForce.addMonths 24) 1

/-- Art. 80(10), (11): other channels may be used on day `d` if the decentralised IT system is
    not yet available between the parties. -/
def otherChannelsAllowed (implementingActInForce d : Date) (decentralisedAvailable : Bool) :
    Bool :=
  !decentralisedAvailable && decide (d ≤ channelTransitionEnd implementingActInForce)

/-! ## Art. 82: entry into force and application -/

/-- Art. 82(1): publication in OJ L 295 of 21 November 2018. -/
def published : Date := ⟨2018, 11, 21⟩

/-- Art. 82(1): entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 82(1): the Regulation entered into force on 11 December 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 12, 11⟩ := by decide

/-- Art. 82(2): applicable from 12 December 2019. -/
def appliesFrom : Date := ⟨2019, 12, 12⟩

/-- Art. 82: application followed entry into force. -/
theorem inForce_before_application : entryIntoForce < appliesFrom := by decide

end EuLaw.CriminalProcedure.Eurojust
