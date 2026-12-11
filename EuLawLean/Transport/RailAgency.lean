import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2016/796: European Union Agency for Railways

Source: Regulation (EU) 2016/796 of the European Parliament and of the Council of 11 May 2016
on the European Union Agency for Railways and repealing Regulation (EC) No 881/2004,
OJ L 138, 26.5.2016, p. 1, ELI <http://data.europa.eu/eli/reg/2016/796/oj>, CELEX 32016R0796.

Version used: the original text 32016R0796, retrieved from CELLAR. CELLAR records no amending act
and no corrigendum for this Regulation, so the original text is the text in force. Pending
proposals were not checked against their text; none is modelled. CELLAR links no judgment of
the Court of Justice to the Regulation and none is cited here.

No module on Directive (EU) 2016/797 (interoperability) or Directive (EU) 2016/798 (safety) is
on main; the provisions of those Directives to which this Regulation refers (Art. 19, 21(7) and
24 of Directive 2016/797, Arts. 10, 17 and 18 of Directive 2016/798) are not modelled, and the
tasks of the Agency under them appear here only as enumerations and Boolean inputs.

Time limits expressed in months or days are computed with Regulation 1182/71
(`EuLaw.Time.Reg1182_71.periodEnd`); entry into force uses `OfficialJournal.entryIntoForce`.
Amounts are in euro cents (Art. 80(2): fees are expressed and payable in euro), shares in basis
points.

The seat of the Agency is not stated in the Regulation: Art. 71 only requires a headquarters
agreement with the host Member State by 16 June 2017. No seat is modelled.

## Checked figures and rules

* Art. 1: subject-matter; Art. 2: the Agency is the Union authority issuing vehicle and vehicle
  type authorisations and single safety certificates where the Directives so provide.
* Art. 4: the nine kinds of acts and the articles under which each is adopted; decisions only
  under Arts. 14, 20, 21 and 22.
* Art. 6 and Art. 7: social partners, freight customers and passengers may react within 3 months.
* Art. 10(3): opinions within 2 months of receipt unless otherwise agreed; publication within
  1 month after issue.
* Art. 12(1)(a): single entry point; an applicant whose area of use or operation is limited to
  one Member State chooses the authority. Art. 12(3): one-stop shop operational by 16 June 2019.
  Art. 12(4)(b): no mutually acceptable solution within 1 month of the start of coordination,
  referral to the Board of Appeal for arbitration.
* Art. 14: the Agency issues, renews, suspends, amends, restricts and revokes single safety
  certificates. Arts. 20 and 21: it issues, renews, amends, suspends and revokes vehicle and
  vehicle type authorisations. Art. 19(1)(g) and Art. 22: decision for approval before any call
  for tenders for ERTMS trackside equipment.
* Arts. 25 and 26: examination within 2 months, extendable by up to 3 months with the consent of
  the Member State where translation is needed or the rule is long or complex, further only by
  mutual agreement in exceptional circumstances; silence lets the Member State proceed (Art.
  25(2)) or keeps the rule valid (Art. 26(2)); negative opinion within at most 1 month; Member
  State position within 2 months; Art. 26(5): urgent preventive measures, 2 months.
* Art. 30(2): ERTMS compatibility, no solution within 1 month, referral for arbitration.
* Arts. 33(5) to (7) and 34(5), (6): no answer within 3 months, Agency informs the Commission;
  Member State answer within 3 months; Commission action within 6 months; inspections of at most
  2 days.
* Art. 42: opinion on a rail project within an agreed period of at most 2 months.
* Art. 46: Management Board, Executive Board, Executive Director, Boards of Appeal.
* Art. 47: one representative per Member State and two of the Commission, all voting; six
  non-voting stakeholder representatives appointed from shortlists of four names; 4-year
  renewable term.
* Art. 48: chairperson from the Member State representatives, elected by two-thirds of the
  voting members; 4-year term renewable once, ending with membership.
* Art. 49(2): at least two meetings a year; meetings at the request of the Commission, of a
  majority of the members or of one third of the Member State representatives.
* Art. 50: absolute majority of the members entitled to vote, one vote each.
* Art. 51(1): two-thirds for the programming document (b), the budget (c), the Executive
  Director (k), the Executive Board (l) and the Boards of Appeal (o); annual report by 1 July (a).
* Art. 52: programming document by 30 November; Commission disagreement within 15 days; second
  reading within 2 months by two-thirds including all Commission representatives, or by
  unanimity of the Member State representatives.
* Art. 53: Executive Board of six (chairperson, four Member State representatives, one
  Commission representative), meeting at least once every 3 months.
* Art. 55: Boards of Appeal of a chairperson and two members, two more on request; permanent
  Board for at most 4 years. Art. 56(1): permanent members, 4 years renewable once.
* Art. 57: exclusion grounds; objections not based on nationality; timing of objections.
* Art. 58: appeals against decisions under Arts. 14, 20, 21 and 22 and failures to act, after
  interlocutory revision; no suspensory effect unless the Board of Appeal so decides on request.
* Art. 59: standing of addressees and of persons directly and individually concerned; appeal in
  writing with grounds within 2 months of notification or knowledge; failure to act, within
  2 months of the expiry of the time limit.
* Art. 60: rectification if admissible and well founded unless another party is affected;
  referral if not rectified within 1 month of receipt.
* Art. 61: arbitration on request of the national safety authority, deciding whether to uphold
  the Agency's position. Art. 62(1): decision on an appeal within 3 months of filing;
  Art. 62(3): founded appeals are remitted to the Agency.
* Art. 63(1): annulment actions against decisions under Arts. 14, 20 and 21 only after the
  appeal procedure is exhausted.
* Art. 64: revenue sources, balance, statement of estimates by 31 January, budget by two-thirds.
* Art. 65: accounts calendar (1 March, 31 March, 1 July, 30 September of year N + 1; discharge
  before 15 May of year N + 2).
* Art. 68: Executive Director chosen from at least three candidates; 5-year term, extendable once
  by at most 5 years; no new selection procedure after an extension; removal on request of the
  Commission or of one third of the members.
* Art. 74(1): unanimity at the request of a member for the language rules.
* Art. 76(2): apportionment of fees between the Agency and national safety authorities.
* Art. 77(1) and Art. 71(1): 16 June 2017; Art. 79(1): 16 December 2016.
* Art. 80: fees for issuing and renewing authorisations and certificates, services at actual
  cost and ERTMS trackside approvals; optional fees for appeals; full cost recovery and revision
  after a recurrent significant imbalance.
* Art. 82: evaluation by 16 June 2020 and every 5 years; dual system assessed by 16 June 2023;
  results assessed at every second evaluation.
* Art. 83: transitional provisions (15 June 2016; tasks from 16 June 2019 at the latest).
* Art. 84: repeal of Regulation (EC) No 881/2004. Art. 85: entry into force on 15 June 2016.

## Assumptions

* Periods run under Regulation 1182/71, with the day of the event excluded and an end falling on
  a weekend or holiday moved to the next working day; the holiday list is an input.
* Art. 12(1)(a): the applicant's choice of authority applies to the three procedures it names
  (type authorisation, vehicle authorisation, single safety certificate); approvals under
  Art. 22 always lie with the Agency.
* Art. 25(1) and 26(1): the "further" extension in exceptional circumstances may be of any length
  agreed; without a valid extension the period is 2 months.
* Arts. 25(3) and 26(3): the "maximum period of 1 month" runs from the end of the exchange of
  views with the Member State, supplied as an input.
* Arts. 33(6) and 34(5): the 6 months for Commission action run from an input date (the
  insufficient answer or the expiry of the 3 months), which the text does not fix.
* Art. 49(2) and Art. 68(7): "members" is an input count; the text does not say whether the six
  non-voting members are included.
* Majorities: absolute majority is more than half of the members entitled to vote; two-thirds is
  at least two thirds of them (3 x yes >= 2 x voting members); unanimity in Art. 74(1) is that
  of all members entitled to vote; unanimity of the Member State representatives in Art. 52(2)
  is all of them voting in favour.
* Art. 52(2): the 2 months for the second reading run from the Commission's disagreement.
* Art. 59(1) and Art. 63(1) list only Arts. 14, 20 and 21, while Art. 58(1) also lists Art. 22.
  An appeal against an Art. 22 decision is treated as admissible for its addressee or a person
  directly and individually concerned (Art. 58(1) and the reference to Board of Appeal requests
  in Art. 12(1)(c)); exhaustion before an action to the Court is required only for Arts. 14, 20
  and 21, as Art. 63(1) says.
* Art. 59: a failure to act is appealable under the same standing conditions.
* Art. 60(2) runs from "receipt" of the appeal and Art. 62(1) from its "filing"; the order of the
  two deadlines is proved for an appeal received on the day it is filed.
* Art. 82(4): "every second evaluation" is the second, fourth and so on, counting the first one
  (by 16 June 2020) as number 0.
* Art. 83(4): the date from which the Agency performs its tasks may be later for a Member State
  that used Art. 54(4) of Directive 2016/797 or Art. 31(3) of Directive 2016/798; that later date
  is an input, since those Directives are not modelled.
* Art. 84: the repeal takes effect on the entry into force of this Regulation.
-/

namespace EuLaw.Transport.RailAgency

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Arts. 82 to 85 and dated obligations -/

/-- Art. 85: published in OJ L 138 of 26 May 2016. -/
def published : Date := ⟨2016, 5, 26⟩

/-- Art. 85: entry into force on the twentieth day following publication. -/
def entryIntoForceDate : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 85: entry into force on 15 June 2016, the date also used in Arts. 27(3), 83(2) and
    83(3). -/
theorem entryIntoForce_eq : entryIntoForceDate = ⟨2016, 6, 15⟩ := by decide

/-- Art. 84: Regulation (EC) No 881/2004 is repealed, from the entry into force (assumption). -/
def repealOf881_2004 : Date := entryIntoForceDate

/-- Art. 79(1): accession to the OLAF Inter-institutional Agreement by 16 December 2016. -/
def olafAccessionDeadline : Date := ⟨2016, 12, 16⟩

/-- Art. 71(1) and Art. 77(1): headquarters agreement and measures implementing Regulation
    1049/2001 by 16 June 2017. -/
def headquartersAndTransparencyDeadline : Date := ⟨2017, 6, 16⟩

/-- Art. 12(3) and Art. 83(4): one-stop shop operational, and certification and authorisation
    tasks performed by the Agency, from 16 June 2019 at the latest. -/
def agencyTasksStart : Date := ⟨2019, 6, 16⟩

/-- Art. 83(4): the date from which the Agency performs the tasks of Arts. 14, 20, 21 and 22
    for a Member State; `derogationEnd` is the later date resulting from Art. 54(4) of Directive
    2016/797 or Art. 31(3) of Directive 2016/798, if any (assumption). -/
def agencyStart (derogationEnd : Option Date) : Date :=
  match derogationEnd with
  | none => agencyTasksStart
  | some e => if agencyTasksStart ≤ e then e else agencyTasksStart

/-- Art. 83(4): the Agency never starts before 16 June 2019. -/
theorem agencyTasksStart_le_agencyStart (o : Option Date) : agencyTasksStart ≤ agencyStart o := by
  cases o with
  | none => exact Nat.le_refl _
  | some e =>
    show agencyTasksStart.toDays ≤ (agencyStart (some e)).toDays
    simp only [agencyStart]
    split
    · assumption
    · exact Nat.le_refl _

/-- Art. 83(2): members of the Administrative Board appointed under Regulation 881/2004 before
    15 June 2016 stay in office until the end of their term. -/
def administrativeBoardMemberContinues (appointed : Date) : Bool :=
  decide (appointed < entryIntoForceDate)

/-- Art. 83(3): employment contracts in force on 15 June 2016 are honoured until expiry. -/
def contractHonoured (start expiry : Date) : Bool :=
  decide (start ≤ entryIntoForceDate) && decide (entryIntoForceDate ≤ expiry)

/-- Art. 82(1): the `k`-th evaluation (from 0) is due by 16 June 2020 plus 5 years per step. -/
def evaluationDue (k : Nat) : Date := ⟨2020 + 5 * k, 6, 16⟩

/-- Art. 82(4): every second evaluation also assesses the results of the Agency (assumption on
    the counting: the evaluations numbered 1, 3, 5, ... from 0). -/
def assessesResults (k : Nat) : Bool := k % 2 == 1

/-- Art. 82(2): assessment of the dual system, the one-stop shop and ERTMS by 16 June 2023. -/
def dualSystemAssessment : Date := ⟨2023, 6, 16⟩

/-! ## Periods under Regulation 1182/71 -/

/-- Helper for Arts. 10, 12, 25, 26, 33, 34 and 60: the period `p` from `event` has expired on
    `today` and the act `act` (if any) did not occur by its end. -/
def expiredWithout (hol : List Date) (event : Date) (p : Period) (act : Option Date)
    (today : Date) : Bool :=
  decide (periodEnd hol event p < today.toDays) &&
    (match act with
     | none => true
     | some a => decide (periodEnd hol event p < a.toDays))

/-- Helper for Arts. 12, 25, 26, 33 and 60: an act within the period prevents expiry. -/
theorem expiredWithout_of_act (hol : List Date) (event : Date) (p : Period) (a today : Date)
    (h : a.toDays ≤ periodEnd hol event p) : expiredWithout hol event p (some a) today = false := by
  simp only [expiredWithout, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  right; omega

/-- Helper for Arts. 12, 25, 26, 33 and 60: once expired, the period stays expired. -/
theorem expiredWithout_mono (hol : List Date) (event : Date) (p : Period) (act : Option Date)
    {t₁ t₂ : Date} (ht : t₁ ≤ t₂) (h : expiredWithout hol event p act t₁ = true) :
    expiredWithout hol event p act t₂ = true := by
  have ht' : t₁.toDays ≤ t₂.toDays := ht
  simp only [expiredWithout, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  exact ⟨by omega, h.2⟩

/-- Helper for Arts. 25, 26, 60 and 62: adding more months never gives an earlier day. -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {a b : Nat} (h : a ≤ b) :
    (d.addMonths a).toDays ≤ (d.addMonths b).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd a) (Date.addMonths_valid hd b)
  rcases Nat.lt_or_eq_of_le h with hlt | heq
  · have ha := daysInMonth_le ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1)
    have h1 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + a) / 12)
      ((d.year * 12 + (d.month - 1) + a) % 12 + 1))
    simp only [Date.addMonths, Date.key]
    omega
  · subst heq; exact Nat.le_refl _

/-- Helper for Arts. 25, 26, 60 and 62: a period of more months ends no earlier. -/
theorem periodEnd_months_mono (hol : List Date) {d : Date} (hd : d.Valid) {a b : Nat}
    (ha : 1 ≤ a) (h : a ≤ b) : periodEnd hol d (.months a) ≤ periodEnd hol d (.months b) := by
  have hm := nextWorkingDay_mono hol (addMonths_toDays_mono hd h)
  have e1 : (Period.months a).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  have e2 : (Period.months b).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore]; exact decide_eq_true (by omega)
  unfold periodEnd
  simp only [e1, e2, ↓reduceIte, Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans hm (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Helper for Arts. 10, 25, 59 and 62: a period of months ends on or after its starting
    event. -/
theorem event_le_periodEnd_months (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d.toDays ≤ periodEnd hol d (.months n) :=
  Nat.le_trans (Date.toDays_le_addMonths hd n) (lastDay_le_periodEnd hol d (.months n))

/-! ## Art. 4: types of acts -/

/-- Art. 4(a) to (i): the kinds of act the Agency may adopt. -/
inductive ActKind where
  /-- Art. 4(a). -/
  | recommendationToCommission
  /-- Art. 4(b). -/
  | recommendationToMemberStates
  /-- Art. 4(c). -/
  | opinion
  /-- Art. 4(d). -/
  | recommendationToNSA
  /-- Art. 4(e). -/
  | decision
  /-- Art. 4(f). -/
  | acceptableMeansOpinion
  /-- Art. 4(g). -/
  | technicalDocument
  /-- Art. 4(h). -/
  | auditReport
  /-- Art. 4(i). -/
  | guideline
  deriving DecidableEq, Repr

/-- Art. 4: the articles of this Regulation under which each kind of act is adopted. -/
def ActKind.bases : ActKind → List Nat
  | .recommendationToCommission => [13, 15, 17, 19, 35, 36, 37]
  | .recommendationToMemberStates => [34]
  | .opinion => [10, 25, 26, 42]
  | .recommendationToNSA => [33]
  | .decision => [14, 20, 21, 22]
  | .acceptableMeansOpinion => [19]
  | .technicalDocument => [19]
  | .auditReport => [33, 34]
  | .guideline => [13, 19, 28, 32, 33, 37]

/-! ## Arts. 2, 12, 14 and 19 to 22: authorisations, certificates and approvals -/

/-- Arts. 14, 20, 21 and 22: the procedures in which the Agency takes decisions. -/
inductive Task where
  /-- Art. 14: single safety certificates (Arts. 10, 11, 17 and 18 of Directive 2016/798). -/
  | singleSafetyCertificate
  /-- Art. 20: authorisation for placing a vehicle on the market (Art. 21 of Directive
      2016/797). -/
  | vehicleAuthorisation
  /-- Art. 21: authorisation for placing a vehicle type on the market (Art. 24 of Directive
      2016/797). -/
  | vehicleTypeAuthorisation
  /-- Art. 19(1)(g) and Art. 22: decision for approval before any call for tenders for ERTMS
      trackside equipment (Art. 19 of Directive 2016/797). -/
  | trackSideApproval
  deriving DecidableEq, Repr

/-- Arts. 14, 20, 21 and 22: the article of this Regulation for each procedure. -/
def Task.article : Task → Nat
  | .singleSafetyCertificate => 14
  | .vehicleAuthorisation => 20
  | .vehicleTypeAuthorisation => 21
  | .trackSideApproval => 22

/-- Arts. 14, 20, 21 and 22: the four procedures. -/
def Task.all : List Task :=
  [.singleSafetyCertificate, .vehicleAuthorisation, .vehicleTypeAuthorisation, .trackSideApproval]

/-- Art. 4(e): the Agency's decisions are exactly those of the four procedures. -/
theorem decision_bases_eq : ActKind.bases .decision = Task.all.map Task.article := rfl

/-- Arts. 14, 20 and 21: what the Agency may do with a certificate or authorisation. -/
inductive Power where
  | issue | renew | amend | suspend | restrict | revoke
  deriving DecidableEq, Repr

/-- Art. 14: all six powers for single safety certificates; Arts. 20 and 21: no power to
    restrict authorisations; Art. 22: only the decision for approval. -/
def Task.hasPower : Task → Power → Bool
  | .singleSafetyCertificate, _ => true
  | .vehicleAuthorisation, p => p != .restrict
  | .vehicleTypeAuthorisation, p => p != .restrict
  | .trackSideApproval, p => p == .issue

/-- Arts. 14, 20 and 21: only single safety certificates may be restricted. -/
theorem restrict_only_certificates (t : Task) (h : t.hasPower .restrict = true) :
    t = .singleSafetyCertificate := by
  cases t <;> simp_all [Task.hasPower]

/-- Arts. 14, 20, 21 and 22: the Agency issues in every procedure. -/
theorem issue_always (t : Task) : t.hasPower .issue = true := by
  cases t <;> rfl

/-- Art. 12(1)(a): the authority processing an application. -/
inductive Authority where
  | agency | nationalSafetyAuthority
  deriving DecidableEq, Repr

/-- Art. 12(1)(a): where the area of use or operation is limited to one Member State, the
    applicant chooses the authority for the whole procedure; otherwise the Agency (Art. 2). An
    ERTMS trackside approval (Art. 22) always lies with the Agency (assumption). -/
def competentAuthority (t : Task) (memberStatesInArea : Nat) (choice : Authority) : Authority :=
  match t with
  | .trackSideApproval => .agency
  | _ => if memberStatesInArea ≤ 1 then choice else .agency

/-- Art. 12(1)(a) and Art. 2: a cross-border area of use or operation goes to the Agency. -/
theorem crossBorder_agency (t : Task) (n : Nat) (c : Authority) (h : 2 ≤ n) :
    competentAuthority t n c = .agency := by
  cases t <;> simp [competentAuthority] <;> omega

/-- Art. 12(4)(b) and Art. 30(2): the matter goes to the Board of Appeal for arbitration if no
    mutually acceptable solution is found within 1 month of the start of coordination. -/
def referredForArbitration (hol : List Date) (coordinationStart : Date) (solution : Option Date)
    (today : Date) : Bool :=
  expiredWithout hol coordinationStart (.months 1) solution today

/-! ## Arts. 6, 7, 10 and 42: consultations and opinions -/

/-- Arts. 6 and 7: a reaction of the social partners or of freight customers and passengers
    counts if given within 3 months of the consultation. -/
def reactionTimely (hol : List Date) (consulted reacted : Date) : Bool :=
  decide (reacted.toDays ≤ periodEnd hol consulted (.months 3))

/-- Art. 10(3): last day for an opinion, 2 months from receipt of the request unless another
    period was agreed with the requesting party. -/
def opinionDeadline (hol : List Date) (received : Date) (agreed : Option Period) : Nat :=
  periodEnd hol received (agreed.getD (.months 2))

/-- Art. 10(3): last day to publish the opinion, 1 month after it is issued. -/
def opinionPublicationDeadline (hol : List Date) (issued : Date) : Nat :=
  periodEnd hol issued (.months 1)

/-- Art. 42: the period agreed with the Commission for an opinion on a rail project may not
    exceed 2 months. -/
def projectPeriodValid (request : Date) (p : Period) : Bool :=
  decide (p.lastDay request ≤ (Period.months 2).lastDay request)

/-! ## Arts. 25 and 26: examination of national rules -/

/-- Arts. 25(1) and 26(1): an extension of the 2-month examination period. -/
structure Extension where
  /-- Additional months. -/
  extraMonths : Nat
  /-- Translation is necessary, or the rule is long or complex. -/
  translationOrComplex : Bool
  /-- The Member State consents. -/
  memberStateConsent : Bool
  /-- Mutual agreement in exceptional circumstances. -/
  exceptionalAgreement : Bool
  deriving DecidableEq, Repr

/-- Arts. 25(1) and 26(1): no extension. -/
def Extension.none : Extension := ⟨0, false, false, false⟩

/-- Arts. 25(1) and 26(1): up to 3 additional months with the Member State's consent if
    translation is needed or the rule is long or complex; further by mutual agreement in
    exceptional circumstances. -/
def Extension.valid (e : Extension) : Bool :=
  e.extraMonths == 0 || e.exceptionalAgreement ||
    (decide (e.extraMonths ≤ 3) && e.translationOrComplex && e.memberStateConsent)

/-- Arts. 25(1) and 26(1): months of the examination period, 2 plus any valid extension. -/
def Extension.months (e : Extension) : Nat := if e.valid then 2 + e.extraMonths else 2

/-- Arts. 25(1) and 26(1): last day of the examination period. -/
def examinationEnd (hol : List Date) (received : Date) (e : Extension) : Nat :=
  periodEnd hol received (.months e.months)

/-- Arts. 25(1) and 26(1): an extension never shortens the examination period. -/
theorem examination_extension_mono (hol : List Date) {d : Date} (hd : d.Valid) (e : Extension) :
    examinationEnd hol d .none ≤ examinationEnd hol d e := by
  unfold examinationEnd
  apply periodEnd_months_mono hol hd (by decide)
  have h0 : Extension.none.months = 2 := by decide
  rw [h0]; unfold Extension.months; split <;> omega

/-- Art. 25(2): the Agency has not informed the Commission and the Member State of its
    assessment of a draft national rule within the period, so the Member State may proceed with
    the rule (without prejudice to Art. 26). -/
def draftRuleMayProceed (hol : List Date) (received : Date) (e : Extension)
    (informed : Option Date) (today : Date) : Bool :=
  expiredWithout hol received (.months e.months) informed today

/-- Art. 26(2): the Agency has not informed them within the period, so the existing national
    rule remains valid. -/
def existingRuleRemainsValid (hol : List Date) (received : Date) (e : Extension)
    (informed : Option Date) (today : Date) : Bool :=
  expiredWithout hol received (.months e.months) informed today

/-- Arts. 25(3) and 26(3): last day for the opinion after a maintained negative assessment, at
    most 1 month after the exchange of views (assumption on the starting point). -/
def negativeOpinionDeadline (hol : List Date) (exchangeEnded : Date) : Nat :=
  periodEnd hol exchangeEnded (.months 1)

/-- Arts. 25(4) and 26(4): last day for the Member State's position on the opinion, 2 months. -/
def memberStatePositionDeadline (hol : List Date) (opinion : Date) : Nat :=
  periodEnd hol opinion (.months 2)

/-- Art. 25(4): the Commission may require modification or repeal where the reasons are
    insufficient or missing and the Member State adopts the rule without sufficient heed to the
    opinion. `reasonsSufficient` is `none` when no position was given. -/
def commissionMayActDraft (reasonsSufficient : Option Bool) (adoptedWithoutHeed : Bool) : Bool :=
  (reasonsSufficient != some true) && adoptedWithoutHeed

/-- Art. 26(4): for an existing rule, insufficient or missing reasons suffice. -/
def commissionMayActExisting (reasonsSufficient : Option Bool) : Bool :=
  reasonsSufficient != some true

/-- Art. 26(5): urgent preventive measures; the Commission may act if the rule is not amended or
    repealed within 2 months of receipt of the Agency's opinion. -/
def urgentCommissionMayAct (hol : List Date) (opinionReceived : Date) (amended : Option Date)
    (today : Date) : Bool :=
  expiredWithout hol opinionReceived (.months 2) amended today

/-! ## Arts. 33 and 34: monitoring of authorities and notified bodies -/

/-- Arts. 33(7) and 34(6): an inspection lasts at most 2 days. -/
def inspectionLengthOk (days : Nat) : Bool := decide (days ≤ 2)

/-- Arts. 33(5) and 34(5): the Agency informs the Commission on disagreement, on failure to take
    the steps, or when no answer was given within 3 months of receipt of the recommendation. -/
def agencyInformsCommission (hol : List Date) (received : Date) (disagrees noSteps : Bool)
    (answer : Option Date) (today : Date) : Bool :=
  disagrees || noSteps || expiredWithout hol received (.months 3) answer today

/-- Arts. 33(6) and 34(5): last day for the Member State's answer to the Commission, 3 months. -/
def memberStateAnswerDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Arts. 33(6) and 34(5): end of the 6 months within which the Commission may act, counted
    from `trigger` (assumption). -/
def commissionActionWindowEnd (hol : List Date) (trigger : Date) : Nat :=
  periodEnd hol trigger (.months 6)

/-! ## Arts. 46 to 53: Management Board and Executive Board -/

/-- Art. 46: the administrative and management structure. -/
inductive Body where
  | managementBoard | executiveBoard | executiveDirector | boardOfAppeal
  deriving DecidableEq, Repr

/-- Art. 46(a) to (d): the articles setting out the functions of each body. -/
def Body.functions : Body → List Nat
  | .managementBoard => [51]
  | .executiveBoard => [53]
  | .executiveDirector => [54]
  | .boardOfAppeal => [58, 59, 60, 61, 62]

/-- Art. 47(1): the six stakeholders represented without a right to vote. -/
inductive Stakeholder where
  | railwayUndertakings | infrastructureManagers | railwayIndustry | tradeUnions
  | passengers | freightCustomers
  deriving DecidableEq, Repr

/-- Art. 47(1): list of the stakeholders. -/
def Stakeholder.all : List Stakeholder :=
  [.railwayUndertakings, .infrastructureManagers, .railwayIndustry, .tradeUnions, .passengers,
   .freightCustomers]

/-- Art. 47(1): the Commission appoints each stakeholder representative from a shortlist of
    four names. -/
def shortlistSize : Nat := 4

/-- Art. 47(1): voting members, one per Member State and two of the Commission. -/
def votingMembers (memberStates : Nat) : Nat := memberStates + 2

/-- Art. 47(1): all members, voting and non-voting. -/
def boardMembers (memberStates : Nat) : Nat := votingMembers memberStates + Stakeholder.all.length

/-- Art. 47(4): members serve 4 years, renewable. -/
def memberTermYears : Nat := 4

/-- A vote in the Management Board (Art. 50: one vote per voting member). -/
structure Ballot where
  /-- Number of Member States, hence of Member State representatives (Art. 47(1)). -/
  memberStates : Nat
  /-- Member State representatives in favour. -/
  msYes : Nat
  /-- Commission representatives in favour (at most two). -/
  commissionYes : Nat
  deriving DecidableEq, Repr

/-- Art. 47(1): a ballot is possible only within the composition of the Board. -/
def Ballot.WellFormed (b : Ballot) : Prop := b.msYes ≤ b.memberStates ∧ b.commissionYes ≤ 2

/-- Art. 50: votes in favour. -/
def Ballot.yes (b : Ballot) : Nat := b.msYes + b.commissionYes

/-- Art. 50: absolute majority of the members entitled to vote. -/
def Ballot.absoluteMajority (b : Ballot) : Bool := decide (votingMembers b.memberStates < 2 * b.yes)

/-- Arts. 48(1), 51(1) and 64(9): two-thirds of the members entitled to vote. -/
def Ballot.twoThirds (b : Ballot) : Bool :=
  decide (2 * votingMembers b.memberStates ≤ 3 * b.yes)

/-- Art. 74(1): unanimity of the members entitled to vote. -/
def Ballot.unanimous (b : Ballot) : Bool := b.yes == votingMembers b.memberStates

/-- Art. 52(2): second reading, two-thirds including all Commission representatives, or
    unanimity of the Member State representatives. -/
def Ballot.secondReading (b : Ballot) : Bool :=
  (b.twoThirds && b.commissionYes == 2) || b.msYes == b.memberStates

/-- Arts. 50, 52(2), 64(9) and 74(1): the voting rules. -/
inductive Rule where
  | absoluteMajority | twoThirds | secondReading | unanimity
  deriving DecidableEq, Repr

/-- Arts. 50, 52(2), 64(9) and 74(1): whether a ballot meets a rule. -/
def Rule.passes : Rule → Ballot → Bool
  | .absoluteMajority, b => b.absoluteMajority
  | .twoThirds, b => b.twoThirds
  | .secondReading, b => b.secondReading
  | .unanimity, b => b.unanimous

/-- Arts. 48 to 52, 64 and 74: decisions of the Management Board by voting rule. -/
inductive Decision where
  /-- Art. 48(1): election of the chairperson and deputy chairperson. -/
  | electChair
  /-- Art. 51(1)(b): programming document. -/
  | programmingDocument
  /-- Art. 51(1)(c) and Art. 64(9): budget. -/
  | budget
  /-- Art. 51(1)(k): appointment, extension or removal of the Executive Director. -/
  | executiveDirector
  /-- Art. 51(1)(l): members of the Executive Board. -/
  | executiveBoardMembers
  /-- Art. 51(1)(o): appointment and removal of members of the Boards of Appeal. -/
  | boardOfAppealMembers
  /-- Art. 52(2): adoption in second reading after the Commission's disagreement. -/
  | programmingSecondReading
  /-- Art. 51(1)(y) and Art. 74(1): language rules, with or without a member's request for
      unanimity. -/
  | languageRules (unanimityRequested : Bool)
  /-- Art. 50: any other decision. -/
  | ordinary
  deriving DecidableEq, Repr

/-- Arts. 48(1), 50, 51(1), 52(2), 64(9) and 74(1): the rule applicable to each decision. -/
def Decision.rule : Decision → Rule
  | .electChair | .programmingDocument | .budget | .executiveDirector
  | .executiveBoardMembers | .boardOfAppealMembers => .twoThirds
  | .programmingSecondReading => .secondReading
  | .languageRules true => .unanimity
  | .languageRules false | .ordinary => .absoluteMajority

/-- Arts. 48 to 52, 64 and 74: whether the Management Board adopts the decision. -/
def Decision.passes (d : Decision) (b : Ballot) : Bool := d.rule.passes b

/-- Arts. 50 and 51: a two-thirds majority is always an absolute majority. -/
theorem twoThirds_absolute (b : Ballot) (h : b.twoThirds = true) : b.absoluteMajority = true := by
  have h' := of_decide_eq_true h
  apply decide_eq_true
  simp only [Ballot.yes, votingMembers] at h' ⊢
  omega

/-- Art. 74(1): unanimity implies two-thirds. -/
theorem unanimous_twoThirds (b : Ballot) (h : b.unanimous = true) : b.twoThirds = true := by
  have h' : b.yes = votingMembers b.memberStates := beq_iff_eq.mp h
  apply decide_eq_true
  omega

/-- Art. 47(1) and Art. 51: with at least four Member States, their representatives alone reach
    two-thirds. -/
theorem memberStates_alone_twoThirds (n : Nat) (h : 4 ≤ n) : (Ballot.mk n n 0).twoThirds = true := by
  apply decide_eq_true
  simp only [Ballot.yes, votingMembers]
  omega

/-- Art. 52(2), counterexample: two-thirds without the Commission's votes and without unanimity
    of the Member States does not carry a second reading. -/
theorem secondReading_needs_commission :
    (Ballot.mk 27 26 0).twoThirds = true ∧ (Ballot.mk 27 26 0).secondReading = false := by
  decide

/-- Helper for Arts. 48, 51 and 64: more votes in favour keep a two-thirds majority. -/
theorem twoThirds_mono {b b' : Ballot} (hm : b.memberStates = b'.memberStates)
    (hy : b.yes ≤ b'.yes) (h : b.twoThirds = true) : b'.twoThirds = true := by
  have h' := of_decide_eq_true h
  apply decide_eq_true
  rw [← hm]
  omega

/-- Arts. 50 to 52 and 74: additional votes in favour never defeat a decision. -/
theorem passes_mono (r : Rule) {b b' : Ballot} (hm : b.memberStates = b'.memberStates)
    (h1 : b.msYes ≤ b'.msYes) (h2 : b.commissionYes ≤ b'.commissionYes) (hw : b'.WellFormed)
    (hp : r.passes b = true) : r.passes b' = true := by
  obtain ⟨w1, w2⟩ := hw
  have hy : b.yes ≤ b'.yes := by simp only [Ballot.yes]; omega
  cases r with
  | absoluteMajority =>
    have h' := of_decide_eq_true hp
    apply decide_eq_true
    rw [← hm]
    omega
  | twoThirds => exact twoThirds_mono hm hy hp
  | unanimity =>
    have h' : b.yes = votingMembers b.memberStates := beq_iff_eq.mp hp
    apply beq_iff_eq.mpr
    simp only [Ballot.yes, votingMembers] at h' ⊢
    omega
  | secondReading =>
    simp only [Rule.passes, Ballot.secondReading, Bool.or_eq_true, Bool.and_eq_true,
      beq_iff_eq] at hp ⊢
    rcases hp with ⟨h3, h4⟩ | h5
    · exact Or.inl ⟨twoThirds_mono hm hy h3, by omega⟩
    · exact Or.inr (by omega)

/-- Art. 48(1): the chairperson is elected from the Member State representatives. -/
def chairEligible (isMemberStateRepresentative : Bool) : Bool := isMemberStateRepresentative

/-- Art. 48(2): 4-year term of the chairperson and deputy, renewable once. -/
def chairTermsOk (terms : Nat) : Bool := decide (1 ≤ terms ∧ terms ≤ 2)

/-- Art. 48(2): the term ends after 4 years or earlier with membership of the Board. -/
def chairTermEnd (start : Date) (membershipEnds : Option Date) : Date :=
  let full := start.addMonths 48
  match membershipEnds with
  | none => full
  | some m => if m ≤ full then m else full

/-- Art. 49(2): at least two meetings a year. -/
def meetingsPerYearOk (n : Nat) : Bool := decide (2 ≤ n)

/-- Art. 49(2): a meeting is held on the chairperson's initiative or at the request of the
    Commission, of a majority of the members, or of one third of the Member State
    representatives. -/
def meetingRequired (chairInitiative commissionRequest : Bool)
    (requestingMembers members requestingMS memberStates : Nat) : Bool :=
  chairInitiative || commissionRequest || decide (members < 2 * requestingMembers) ||
    decide (memberStates ≤ 3 * requestingMS)

/-- Art. 51(1)(a): the annual report on year `y - 1` is sent by 1 July of year `y`. -/
def annualReportDeadline (y : Nat) : Date := ⟨y, 7, 1⟩

/-- Art. 52(1): programming document adopted by 30 November of year `y`. -/
def programmingDeadline (y : Nat) : Date := ⟨y, 11, 30⟩

/-- Art. 52(2): the Commission's disagreement counts if expressed within 15 days of adoption. -/
def commissionDisagreementTimely (hol : List Date) (adopted expressed : Date) : Bool :=
  decide (expressed.toDays ≤ periodEnd hol adopted (.days 15))

/-- Art. 52(2): last day of the second reading, 2 months (from the disagreement, assumption). -/
def secondReadingDeadline (hol : List Date) (disagreement : Date) : Nat :=
  periodEnd hol disagreement (.months 2)

/-- Art. 53(3): the Executive Board, the chairperson of the Management Board, four other
    Member State representatives and one Commission representative. -/
def executiveBoardSize : Nat := 1 + 4 + 1

/-- Art. 53(4): term of Executive Board members, that of the Management Board unless it decides
    on a shorter one. -/
def executiveBoardTermYears (shorter : Option Nat) : Nat :=
  match shorter with
  | none => memberTermYears
  | some k => min k memberTermYears

/-- Art. 53(5): two consecutive Executive Board meetings are at most 3 months apart. -/
def executiveBoardGapOk (previous next : Date) : Bool := decide (next ≤ previous.addMonths 3)

/-! ## Arts. 64, 65, 76 and 80: budget, fees and charges -/

/-- Art. 64(2): the sources of revenue. -/
inductive Revenue where
  /-- Art. 64(2)(a). -/
  | unionContribution
  /-- Art. 64(2)(b). -/
  | thirdCountryContribution
  /-- Art. 64(2)(c): fees for certificates and authorisations under Arts. 14, 20 and 21. -/
  | fees
  /-- Art. 64(2)(d). -/
  | charges
  /-- Art. 64(2)(e): only if transparent, identified in the budget and not compromising
      independence. -/
  | voluntaryContribution (transparent identified independent : Bool)
  deriving DecidableEq, Repr

/-- Art. 64(2): whether a source of revenue is admissible. -/
def Revenue.admissible : Revenue → Bool
  | .voluntaryContribution t i n => t && i && n
  | _ => true

/-- Art. 64(4): revenue and expenditure in balance (cents). -/
def budgetBalanced (revenue expenditure : Nat) : Bool := revenue == expenditure

/-- Art. 64(5): statement of estimates for year `y + 1` forwarded by 31 January of year `y`
    (read as the year in which it is produced). -/
def estimatesDeadline (y : Nat) : Date := ⟨y, 1, 31⟩

/-- Art. 65(2), (3), (6), (8) and (10): the accounts calendar for financial year `n`: provisional
    accounts by 1 March and 31 March, final accounts by 1 July, reply to the Court of Auditors by
    30 September of year `n + 1`, discharge before 15 May of year `n + 2`. -/
def accountsCalendar (n : Nat) : List Date :=
  [⟨n + 1, 3, 1⟩, ⟨n + 1, 3, 31⟩, ⟨n + 1, 7, 1⟩, ⟨n + 1, 9, 30⟩, ⟨n + 2, 5, 15⟩]

/-- Art. 80(2): what is charged. -/
inductive Chargeable where
  /-- Art. 80(2)(a): issuing a vehicle or vehicle type authorisation. -/
  | issueAuthorisation
  /-- Art. 80(2)(a): renewing it. -/
  | renewAuthorisation
  /-- Art. 80(2)(b): issuing a single safety certificate. -/
  | issueCertificate
  /-- Art. 80(2)(b): renewing it. -/
  | renewCertificate
  /-- Art. 80(2)(c): provision of services. -/
  | service
  /-- Art. 80(2)(d): decision for approval under Art. 19 of Directive 2016/797. -/
  | trackSideApproval
  /-- Art. 80(2), second subparagraph: processing of appeals. -/
  | appeal
  /-- Any other act (amendment, suspension, revocation), not listed in Art. 80(2). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 80(2): how fees apply. -/
inductive FeeRule where
  | levied | mayBeLevied | notListed
  deriving DecidableEq, Repr

/-- Art. 80(2): fees "shall be levied" for points (a) to (d) and "may be levied" for appeals. -/
def Chargeable.rule : Chargeable → FeeRule
  | .appeal => .mayBeLevied
  | .other => .notListed
  | _ => .levied

/-- Art. 80(2)(c): fees for services reflect the actual cost of each provision. -/
def serviceFee (actualCostCents : Nat) : Nat := actualCostCents

/-- Art. 80(3): revenue from fees and charges covers the full cost of the services, including
    the costs of national safety authorities under Art. 76(2) and (3). -/
def feeLevelSufficient (revenueCents fullCostCents : Nat) : Bool := decide (fullCostCents ≤ revenueCents)

/-- Art. 80(3): the level is revised after a significant imbalance that becomes recurrent. -/
def feeRevisionRequired (significant recurrent : Bool) : Bool := significant && recurrent

/-- Art. 76(2): share of a fee apportioned to the national safety authority, at the rate (basis
    points) fixed in the cooperation agreement. -/
def nsaShare (feeCents rateBp : Nat) : Nat := feeCents * rateBp / 10000

/-- Art. 76(2): share of a fee kept by the Agency. -/
def agencyShare (feeCents rateBp : Nat) : Nat := feeCents - nsaShare feeCents rateBp

/-- Art. 76(2): the apportionment distributes exactly the fee paid. -/
theorem shares_sum (fee bp : Nat) (h : bp ≤ 10000) : nsaShare fee bp + agencyShare fee bp = fee := by
  have hle : nsaShare fee bp ≤ fee := by
    unfold nsaShare
    apply Nat.div_le_of_le_mul
    rw [Nat.mul_comm 10000 fee]
    exact Nat.mul_le_mul_left fee h
  unfold agencyShare
  omega

/-! ## Art. 68: Executive Director -/

/-- Art. 68(2): the Commission proposes at least three candidates. -/
def candidateListOk (candidates : Nat) : Bool := decide (3 ≤ candidates)

/-- Art. 68(3) and (4): a mandate of 5 years with at most one extension. -/
structure Mandate where
  /-- Start of the term. -/
  start : Date
  /-- Length in years of the single extension, if any. -/
  extension : Option Nat
  deriving DecidableEq, Repr

/-- Art. 68(4): the extension is for no more than 5 years. -/
def Mandate.lawful (m : Mandate) : Bool := m.extension.all (· ≤ 5)

/-- Art. 68(3) and (4): total years of office. -/
def Mandate.years (m : Mandate) : Nat := 5 + m.extension.getD 0

/-- Art. 68(3) and (4): end of the term. -/
def Mandate.endDate (m : Mandate) : Date := m.start.addMonths (12 * m.years)

/-- Art. 68(3) and (4): an Executive Director serves at most 10 years under one appointment. -/
theorem mandate_years_le (m : Mandate) (h : m.lawful = true) : m.years ≤ 10 := by
  rcases m with ⟨s, _ | k⟩
  · simp [Mandate.years]
  · simp only [Mandate.lawful, Option.all, decide_eq_true_eq] at h
    simp only [Mandate.years, Option.getD]
    omega

/-- Art. 68(6): after an extension, no new selection procedure for the same post. -/
def mayEnterSelection (extended : Bool) : Bool := !extended

/-- Art. 68(7) and Art. 51(1)(k): removal on a request of the Commission or of one third of the
    members, decided by two-thirds of the voting members. -/
def removalValid (commissionRequest : Bool) (requesting members : Nat) (b : Ballot) : Bool :=
  (commissionRequest || decide (members ≤ 3 * requesting)) && Decision.executiveDirector.passes b

/-! ## Arts. 55 to 57: Boards of Appeal -/

/-- Art. 55(2) and (4): a chairperson and two members, plus two more at the Board's request. -/
def boardOfAppealSize (additional : Bool) : Nat := if additional then 5 else 3

/-- Art. 55(3): a permanent Board of Appeal exists for at most 4 years. -/
def permanentBoardYearsOk (years : Nat) : Bool := decide (years ≤ 4)

/-- Art. 56(1): members of a permanent Board serve 4 years, renewable once; otherwise for the
    duration of the case. -/
def appealMemberTermsOk (permanent : Bool) (terms : Nat) : Bool := !permanent || decide (terms ≤ 2)

/-- Arts. 57(1) and (3): grounds raised against a member. -/
inductive Ground where
  /-- Art. 57(1): personal interest. -/
  | personalInterest
  /-- Art. 57(1): previously a representative of a party. -/
  | formerRepresentative
  /-- Art. 57(1): took part in the contested decision. -/
  | tookPartInDecision
  /-- Art. 57(3): suspected partiality. -/
  | suspectedPartiality
  /-- Art. 57(3): nationality. -/
  | nationality
  deriving DecidableEq, Repr

/-- Art. 57(1): grounds that bar a member from taking part. -/
def Ground.bars : Ground → Bool
  | .personalInterest | .formerRepresentative | .tookPartInDecision => true
  | _ => false

/-- Art. 57(3): grounds on which a party may object; never nationality. -/
def Ground.objectionBasis : Ground → Bool
  | .nationality => false
  | _ => true

/-- Art. 57(4): an objection is admissible if made before the proceedings start or, when the
    grounds become known later, within the deadline of the rules of procedure. -/
def objectionTimely (beforeStart groundsKnownLater withinRulesDeadline : Bool) : Bool :=
  beforeStart || (groundsKnownLater && withinRulesDeadline)

/-! ## Arts. 58 to 63: appeals, arbitration and actions before the Court -/

/-- Art. 58(1): the object of an appeal. -/
inductive Contested where
  /-- A decision under Arts. 14, 20, 21 or 22. -/
  | decision (t : Task)
  /-- A failure to act within the applicable time limits. -/
  | failureToAct (t : Task)
  deriving DecidableEq, Repr

/-- Art. 58(1): the procedure concerned. -/
def Contested.task : Contested → Task
  | .decision t | .failureToAct t => t

/-- Art. 58(1): articles whose decisions are appealable. -/
def appealableArticles : List Nat := [14, 20, 21, 22]

/-- Art. 59(1): articles expressly listed for standing. -/
def standingArticles : List Nat := [14, 20, 21]

/-- Art. 63(1): articles for which the appeal must be exhausted before going to the Court. -/
def exhaustionArticles : List Nat := [14, 20, 21]

/-- Art. 4(e) and Art. 58(1): every Agency decision is appealable. -/
theorem decisions_appealable : ActKind.bases .decision = appealableArticles := rfl

/-- Arts. 58(1), 59(1) and 63(1): the textual gap, Art. 22 is appealable but not listed in
    Art. 59(1) or Art. 63(1). -/
theorem art22_gap : 22 ∈ appealableArticles ∧ 22 ∉ standingArticles ∧ 22 ∉ exhaustionArticles := by
  decide

/-- Art. 59(1): the appellant. -/
structure Appellant where
  /-- The decision is addressed to the person. -/
  addressee : Bool
  /-- The decision is of direct and individual concern to the person. -/
  directAndIndividualConcern : Bool
  deriving DecidableEq, Repr

/-- Art. 59(1): standing (for Art. 22, assumption). -/
def Appellant.hasStanding (a : Appellant) : Bool := a.addressee || a.directAndIndividualConcern

/-- Art. 59(2): the event from which the 2 months run, notification, or knowledge if the person
    was not notified, or for a failure to act the expiry of the time limit. -/
def appealStart (c : Contested) (notified : Option Date) (knowledge timeLimitExpiry : Date) : Date :=
  match c with
  | .decision _ => notified.getD knowledge
  | .failureToAct _ => timeLimitExpiry

/-- Art. 59(2): last day for filing an appeal, 2 months. -/
def appealDeadline (hol : List Date) (start : Date) : Nat := periodEnd hol start (.months 2)

/-- Art. 59(2): an appeal. -/
structure Appeal where
  /-- What is contested. -/
  contested : Contested
  /-- The appellant. -/
  appellant : Appellant
  /-- Filed in writing. -/
  inWriting : Bool
  /-- With a statement of grounds. -/
  withGrounds : Bool
  /-- Date of filing. -/
  filed : Date
  deriving DecidableEq, Repr

/-- Arts. 58(1) and 59: an appeal is admissible if the appellant has standing and it is filed in
    writing, with grounds, within 2 months of `start`. -/
def Appeal.admissible (hol : List Date) (a : Appeal) (start : Date) : Bool :=
  decide (a.contested.task.article ∈ appealableArticles) && a.appellant.hasStanding &&
    a.inWriting && a.withGrounds && decide (a.filed.toDays ≤ appealDeadline hol start)

/-- Art. 59(2): the appeal deadline does not fall before its starting event. -/
theorem start_le_appealDeadline (hol : List Date) {d : Date} (hd : d.Valid) :
    d.toDays ≤ appealDeadline hol d :=
  event_le_periodEnd_months hol hd 2

/-- Art. 59(2): a later notification gives a deadline no earlier. -/
theorem appealDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : appealDeadline hol a ≤ appealDeadline hol b :=
  periodEnd_mono ha hb h hol _

/-- Art. 58(2): suspensory effect only on request and by decision of the Board of Appeal. -/
def suspensoryEffect (requested boardDecides : Bool) : Bool := requested && boardDecides

/-- Art. 58(2): by default an appeal has no suspensory effect. -/
theorem no_suspension_by_default (d : Bool) : suspensoryEffect false d = false := rfl

/-- Art. 60(1): the Agency rectifies an admissible and well-founded appeal, unless the decision
    affects another party to the proceedings. -/
def mustRectify (admissible wellFounded affectsOtherParty : Bool) : Bool :=
  admissible && wellFounded && !affectsOtherParty

/-- Art. 60(2): last day for rectification, 1 month after receipt of the appeal. -/
def rectificationDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 1)

/-- Art. 60(2): not rectified within 1 month, the Agency decides on suspension and refers the
    appeal to a Board of Appeal. -/
def mustRefer (hol : List Date) (received : Date) (rectified : Option Date) (today : Date) : Bool :=
  expiredWithout hol received (.months 1) rectified today

/-- Art. 62(1): last day for the Board of Appeal's decision on an appeal, 3 months after filing. -/
def boardDecisionDeadline (hol : List Date) (filed : Date) : Nat :=
  periodEnd hol filed (.months 3)

/-- Arts. 60(2) and 62(1): for an appeal received when filed, the referral deadline comes no
    later than the deadline for the Board of Appeal's decision. -/
theorem rectification_before_decision (hol : List Date) {d : Date} (hd : d.Valid) :
    rectificationDeadline hol d ≤ boardDecisionDeadline hol d :=
  periodEnd_months_mono hol hd (by decide) (by decide)

/-- Arts. 59(2) and 62(1): the Board's deadline falls no earlier than the filing deadline
    counted from the same day. -/
theorem appeal_before_decision (hol : List Date) {d : Date} (hd : d.Valid) :
    appealDeadline hol d ≤ boardDecisionDeadline hol d :=
  periodEnd_months_mono hol hd (by decide) (by decide)

/-- Art. 62(3): outcome of an appeal. -/
inductive Outcome where
  /-- Founded: remitted to the Agency, which decides in compliance with the findings. -/
  | remitted
  /-- Refused. -/
  | refused
  deriving DecidableEq, Repr

/-- Art. 62(1) and (3): a founded appeal is granted and remitted to the Agency. -/
def appealOutcome (founded : Bool) : Outcome := if founded then .remitted else .refused

/-- Art. 61: the provisions of the Directives under which a disagreement goes to arbitration. -/
inductive DisagreementBasis where
  /-- Art. 21(7) of Directive 2016/797 (vehicle authorisation). -/
  | dir797Art21_7
  /-- Art. 24 of Directive 2016/797 (vehicle type authorisation). -/
  | dir797Art24
  /-- Art. 10(7) of Directive 2016/798 (single safety certificate). -/
  | dir798Art10_7
  /-- Art. 17(5) and (6) of Directive 2016/798 (supervision). -/
  | dir798Art17
  deriving DecidableEq, Repr

/-- Arts. 12(4)(b), 30(2) and 61: how a matter reaches arbitration. -/
inductive ArbitrationRoute where
  /-- Art. 61: request of the national safety authority concerned. -/
  | nsaRequest (basis : DisagreementBasis)
  /-- Art. 12(4)(b): coordination on similar applications failed within 1 month. -/
  | similarApplications
  /-- Art. 30(2): ERTMS compatibility coordination failed within 1 month. -/
  | ertmsCompatibility
  deriving DecidableEq, Repr

/-- Art. 61: the Board of Appeal decides whether to uphold the Agency's position; Art. 62(2):
    the Agency then takes its final decision under the Directives. -/
inductive ArbitrationResult where
  | upholdsAgency | doesNotUphold
  deriving DecidableEq, Repr

/-- Art. 61: arbitration on a disagreement requires a request of the national safety
    authority; Arts. 12(4)(b) and 30(2): referral follows from the failed coordination. -/
def arbitrationOpens (r : ArbitrationRoute) (nsaRequested coordinationFailed : Bool) : Bool :=
  match r with
  | .nsaRequest _ => nsaRequested
  | .similarApplications | .ertmsCompatibility => coordinationFailed

/-- Art. 63(1): an action to the Court is not premature if the appeal procedure was exhausted,
    where Art. 63(1) requires it. -/
def courtActionNotPremature (c : Contested) (appealExhausted : Bool) : Bool :=
  !decide (c.task.article ∈ exhaustionArticles) || appealExhausted

/-- Art. 63(1): no direct action against a single safety certificate decision. -/
theorem certificate_needs_exhaustion :
    courtActionNotPremature (.decision .singleSafetyCertificate) false = false := by decide

end EuLaw.Transport.RailAgency
