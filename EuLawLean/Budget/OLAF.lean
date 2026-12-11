import EuLawLean.Budget.FinancialInterests
import EuLawLean.Institutions.AccessToDocuments

/-!
# Regulation (EU, Euratom) No 883/2013: investigations conducted by OLAF

## Sources

* Regulation (EU, Euratom) No 883/2013 of the European Parliament and of the Council of
  11 September 2013 concerning investigations conducted by the European Anti-Fraud Office
  (OLAF) and repealing Regulation (EC) No 1073/1999 and Council Regulation (Euratom)
  No 1074/1999, OJ L 248, 18.9.2013, p. 1, CELEX 32013R0883, ELI
  <http://data.europa.eu/eli/reg/2013/883/oj>.
* Consolidated version 02013R0883-20210117, retrieved from CELLAR on 11 December 2026,
  <http://publications.europa.eu/resource/celex/02013R0883-20210117>. It includes the two
  amending acts: Regulation (EU, Euratom) 2016/2030 (OJ L 317, 23.11.2016, p. 1; data
  protection officer and Supervisory Committee secretariat) and Regulation (EU, Euratom)
  2020/2223 (OJ L 437, 28.12.2020, p. 49; cooperation with the EPPO, Controller of
  procedural guarantees). A CELLAR query of the acts amending 32013R0883 on 11 December 2026
  returned only those two.
* Regulation 2020/2223 entered into force on 17 January 2021, but under the second paragraph
  of its Art. 2, Arts. 12c to 12f apply from the date set under Art. 120(2) of Regulation
  2017/1939: 1 June 2021, by Art. 1 of Commission Implementing Decision (EU) 2021/856
  (OJ L 188, 28.5.2021, p. 100), read on CELLAR on 11 December 2026. The model describes the
  law applicable today and does not compute the earlier regime.
* Time limits use Regulation (EEC, Euratom) No 1182/71 (`EuLaw.Time.Reg1182_71`) and the
  working-day count `addWorkingDays` of `EuLaw.Institutions.AccessToDocuments`.
* Art. 2(2) and (3) refer to the irregularity of Art. 1(2) of Regulation 2988/95, modelled in
  `EuLaw.Budget.FinancialInterests`.

No judgment of the Court of Justice is cited.

## Modelled

* Arts. 1 and 2: mandate (fraud, corruption, other illegal activity including an
  irregularity), financial interests, the EPPO relationship of Art. 1(4a), members of an
  institution (Art. 2(8)).
* Art. 3: external investigations, on-the-spot checks on written authorisation, information
  of the operator at the latest at the start, assistance of national authorities when the
  operator resists, inspection of private devices.
* Art. 4: internal investigations, private devices, information of the institution (and its
  deferral).
* Art. 5: opening (sufficient suspicion, decision of the Director-General, EPPO bar of
  Art. 12d), two months to decide on a request with deemed refusal, no parallel investigation
  by the institution, transmission of information when no investigation is opened.
* Art. 7: written authorisation, the Director-General does not carry out investigative acts,
  combined investigations, reports to the Supervisory Committee after 12 months and every six
  months thereafter (Art. 7(8)).
* Art. 9: interview notice (10 working days for a person concerned, 24 hours for a witness,
  shortening by consent or urgency, on-the-spot statements excluded), content of the
  invitation, opportunity to comment before conclusions naming a person (at least 10 working
  days), witness who becomes a person concerned.
* Arts. 9a and 9b: Controller of procedural guarantees (five-year non-renewable term) and the
  complaints mechanism (one month to lodge, 10 working days to check admissibility, 15 working
  days for the Office, two months for a recommendation plus 15 days, deemed dismissal).
* Art. 10: access of the person concerned to the report (Art. 10(3b)), professional secrecy.
* Art. 11: content of the report, admissibility as evidence, transmission of criminal facts,
  closure without evidence and information within 10 working days.
* Arts. 12c to 12g: report to the EPPO without undue delay, manifestly unsubstantiated
  allegations, preliminary evaluation within two months, non-duplication, support at the
  request of the EPPO, complementary investigations and objections, default reply limits of
  the EPPO (10 and 20 working days).
* Art. 15: Supervisory Committee (five members, five-year non-renewable term, at least ten
  meetings a year, decisions by a majority of component members).
* Art. 17: Director-General (seven-year non-renewable term, call for applications at the
  latest six months before the end of the term).
* Arts. 20 and 21: repeal and entry into force on 1 October 2013.

Not modelled: Art. 6 (access to databases), Art. 8 (duty to inform the Office), Art. 12
(exchange of information), Arts. 12a and 12b (anti-fraud coordination services, coordination
activities), Arts. 13 and 14 (Eurojust, Europol, third countries), Art. 16 (exchange of
views), Art. 18 (financing), Art. 19 (evaluation).

## Assumptions

* Instants are counted in hours from day number 0 of `EuLaw.Time.Date`; the day of an instant
  `t` is `t / 24`.
* "At least 10 working days' notice" (Art. 9(2) and (4)): the interview, or the time limit
  for comments, falls on or after the tenth working day after the day of sending or receipt,
  that day not counted (Art. 3(1) of Reg 1182/71). Holidays are those of the Office.
* A shortening by express consent has no floor (Art. 9(2) sets one only for urgency); for a
  witness, both grounds remove the 24-hour minimum.
* Art. 7(8): an investigation "cannot be closed within 12 months" when it is still open at
  the end of the day on which the 12-month period expires (`Date.addMonths`); the k-th
  further report falls due at the end of month 12 + 6k, and is owed only if the investigation
  is then still open.
* Arts. 12d and 12e: support under Art. 12e(1)(c) at the request of the EPPO is the only
  other case, besides a complementary investigation under Art. 12f, in which the Office
  investigates facts the EPPO is investigating. An objection of the EPPO is "in force" from
  the moment it is made until the EPPO notifies that its grounds have ceased (Art. 12f(1)).
* Art. 9b(5): the optional extension of 15 calendar days runs from the end of the two-month
  period, and the result is moved to the next working day.
* Art. 9b(2): when the investigation is closed, both one-month limits apply, and the earlier
  one governs.
-/

namespace EuLaw.Budget.OLAF

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions.AccessToDocuments (addWorkingDays le_addWorkingDays addWorkingDays_mono)

/-! ## Arts. 20 and 21: dates -/

/-- Art. 21(1): published in OJ L 248 of 18 September 2013. -/
def published : Date := ⟨2013, 9, 18⟩

/-- Art. 21(1): entry into force on the first day of the month following publication. -/
def entryIntoForce : Date :=
  Institutions.OfficialJournal.firstDayOfNthMonthFollowing published 1

/-- Art. 21(1): the Regulation entered into force on 1 October 2013. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 10, 1⟩ := by decide

/-- Art. 20 and Annex I: the Regulations repealed. -/
inductive Repealed where
  /-- Regulation (EC) No 1073/1999 of the European Parliament and of the Council. -/
  | reg1073_1999
  /-- Council Regulation (Euratom) No 1074/1999. -/
  | reg1074_1999
  deriving DecidableEq, Repr

/-- Art. 20 with Art. 21(1): a repealed Regulation applies only before the entry into force of
    this Regulation; references to it are read as references to this Regulation (Annex II). -/
def Repealed.applies (_ : Repealed) (d : Date) : Bool := decide (d < entryIntoForce)

/-- Art. 20: on 1 October 2013 neither repealed Regulation applies any longer. -/
theorem repealed_from_entry (r : Repealed) : r.applies ⟨2013, 10, 1⟩ = false := by
  cases r <;> decide

/-- Arts. 12c to 12g as inserted by Regulation 2020/2223, published on 28 December 2020. -/
def amendment2020Published : Date := ⟨2020, 12, 28⟩

/-- Arts. 12c to 12g: Regulation 2020/2223 entered into force on the twentieth day after
    publication (first paragraph of its Art. 2). -/
def amendment2020InForce : Date :=
  Institutions.OfficialJournal.entryIntoForce amendment2020Published (some .twentiethDay)

/-- Arts. 12c to 12g: the amendments entered into force on 17 January 2021. -/
theorem amendment2020InForce_eq : amendment2020InForce = ⟨2021, 1, 17⟩ := by decide

/-- Arts. 12c to 12f: under the second paragraph of Art. 2 of Regulation 2020/2223 they apply
    from the date set under the second subparagraph of Art. 120(2) of Regulation 2017/1939,
    which Art. 1 of Commission Implementing Decision (EU) 2021/856 fixed at 1 June 2021
    (the day the EPPO assumed its investigative tasks). Art. 12g applies from 17 January 2021. -/
def eppoArticlesApply : Date := ⟨2021, 6, 1⟩

/-- Arts. 12c to 12f: they applied later than the rest of the amendments. -/
theorem eppoArticles_after_entry : amendment2020InForce < eppoArticlesApply := by decide

/-! ## Arts. 1 and 2: mandate and definitions -/

/-- Art. 2(3): the conduct the Office investigates. -/
inductive Conduct where
  /-- Fraud, in the meaning of the relevant Union acts. -/
  | fraud
  /-- Corruption, in the meaning of the relevant Union acts. -/
  | corruption
  /-- Any other illegal activity, in the meaning of the relevant Union acts. -/
  | otherIllegal
  /-- Art. 2(2) and (3): an irregularity under Art. 1(2) of Regulation 2988/95. -/
  | irregularity (c : FinancialInterests.Conduct)

/-- Art. 2(3): whether the conduct is within the mandate. A claimed irregularity must meet
    Art. 1(2) of Regulation 2988/95. -/
def Conduct.withinMandate : Conduct → Bool
  | .fraud | .corruption | .otherIllegal => true
  | .irregularity c => c.isIrregularity

/-- Art. 2(1): budgets whose revenue, expenditure and assets make up the financial interests
    of the Union. -/
inductive BudgetKind where
  /-- The budget of the European Union. -/
  | union
  /-- The budgets of the institutions, bodies, offices and agencies. -/
  | iboa
  /-- Budgets managed and monitored by them. -/
  | managedByIboa
  /-- Any other budget (national budgets, for instance). -/
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): which budgets are covered. -/
def BudgetKind.financialInterest : BudgetKind → Bool
  | .other => false
  | _ => true

/-- Arts. 1(1) and 2(1) and (3): a matter that may be investigated. -/
structure Matter where
  /-- The conduct suspected. -/
  conduct : Conduct
  /-- The budget affected. -/
  budget : BudgetKind

/-- Arts. 1(1) and 2: the matter is within the mandate of the Office. -/
def Matter.inMandate (m : Matter) : Bool :=
  m.conduct.withinMandate && m.budget.financialInterest

/-- Art. 2(1): a matter affecting only a national budget is outside the mandate. -/
theorem national_budget_outside (c : Conduct) :
    ({ conduct := c, budget := .other } : Matter).inMandate = false := by
  simp [Matter.inMandate, BudgetKind.financialInterest]

/-- Art. 2(3): conduct that is not an irregularity under Regulation 2988/95 is not "any other
    illegal activity" by that route. -/
theorem not_irregularity_outside (c : FinancialInterests.Conduct) (b : BudgetKind)
    (h : c.isIrregularity = false) :
    ({ conduct := .irregularity c, budget := b } : Matter).inMandate = false := by
  simp [Matter.inMandate, Conduct.withinMandate, h]

/-- Art. 2(8): members of an institution. -/
inductive InstitutionMember where
  /-- A member of the European Parliament. -/
  | parliament
  /-- A member of the European Council. -/
  | europeanCouncil
  /-- A representative of a Member State at ministerial level in the Council. -/
  | councilMinister
  /-- A member of the Commission. -/
  | commission
  /-- A member of the Court of Justice of the European Union. -/
  | cjeu
  /-- A member of the Governing Council of the European Central Bank. -/
  | ecbGoverningCouncil
  /-- A member of the Court of Auditors. -/
  | courtOfAuditors
  deriving DecidableEq, Repr

/-- Art. 2(8): the list has seven entries. -/
def InstitutionMember.all : List InstitutionMember :=
  [.parliament, .europeanCouncil, .councilMinister, .commission, .cjeu, .ecbGoverningCouncil,
   .courtOfAuditors]

/-- Art. 2(8): the list is complete. -/
theorem InstitutionMember.mem_all (m : InstitutionMember) : m ∈ InstitutionMember.all := by
  cases m <;> decide

/-! ## Arts. 3, 4 and 7(4): kinds of investigation -/

/-- Arts. 3, 4 and 7(4): external, internal or combined investigations. -/
inductive Kind where
  /-- Art. 3: in Member States, third countries and international organisations. -/
  | external
  /-- Art. 4: within the institutions, bodies, offices and agencies. -/
  | internal
  /-- Art. 7(4): an investigation with external and internal elements. -/
  | combined
  deriving DecidableEq, Repr

/-- Art. 7(4): Art. 3 applies to external elements. -/
def Kind.art3Applies : Kind → Bool
  | .internal => false
  | _ => true

/-- Art. 7(4): Art. 4 applies to internal elements. -/
def Kind.art4Applies : Kind → Bool
  | .external => false
  | _ => true

/-- Art. 7(4): a combined investigation applies both Arts. 3 and 4. -/
theorem combined_both : Kind.combined.art3Applies = true ∧ Kind.combined.art4Applies = true :=
  ⟨rfl, rfl⟩

/-- Arts. 3(7) and 7(2): an on-the-spot check and inspection. -/
structure OnTheSpotCheck where
  /-- Art. 7(2): written authorisation from the Director-General is produced. -/
  writtenAuthorisation : Bool
  /-- Art. 3(7): the operator is informed of the procedure, the safeguards and its duty to
      cooperate at the latest at the start. -/
  informedAtStart : Bool
  /-- Art. 3(6): the operator refuses access, conceals information or prevents the check. -/
  operatorResists : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(7) and 7(2): the check is conducted lawfully. -/
def OnTheSpotCheck.lawful (c : OnTheSpotCheck) : Bool :=
  c.writtenAuthorisation && c.informedAtStart

/-- Art. 3(6): when the operator resists, the competent national authorities, including law
    enforcement where appropriate, must assist. -/
def OnTheSpotCheck.nationalAssistanceDue (c : OnTheSpotCheck) : Bool := c.operatorResists

/-- Arts. 3(7) and 7(2): no check without a written authorisation. -/
theorem no_check_without_authorisation (c : OnTheSpotCheck)
    (h : c.writtenAuthorisation = false) : c.lawful = false := by
  simp [OnTheSpotCheck.lawful, h]

/-- Art. 3(8): the right of the operator to be assisted by a person of its choice does not
    prevent access to the premises; the start of the check may not be put off for it. -/
def adviserMayDelayAccess : Bool := false

/-- Arts. 3(5) and 4(2)(a): inspection of a privately owned device. -/
structure DeviceInspection where
  /-- The device is used for work purposes. -/
  usedForWork : Bool
  /-- Art. 3(5): national control authorities could inspect it under the same conditions;
      Art. 4(2)(a): the conditions of the decision of the institution are met. -/
  conditionsMet : Bool
  /-- The Office has reasonable grounds to suspect that its content is relevant. -/
  reasonableGrounds : Bool
  deriving DecidableEq, Repr

/-- Arts. 3(5) and 4(2)(a): the Office may inspect the device. -/
def DeviceInspection.permitted (d : DeviceInspection) : Bool :=
  d.usedForWork && d.conditionsMet && d.reasonableGrounds

/-- Arts. 3(5) and 4(2)(a): without reasonable grounds no private device is inspected. -/
theorem device_needs_grounds (d : DeviceInspection) (h : d.reasonableGrounds = false) :
    d.permitted = false := by
  simp [DeviceInspection.permitted, h]

/-- Art. 4(6): the institution must be informed that a member of its staff may be a person
    concerned, unless the Director-General defers this by a reasoned decision in an
    exceptional case. -/
def informInstitutionNow (deferredByReasonedDecision : Bool) : Bool := !deferredByReasonedDecision

/-- Art. 4(6), third subparagraph: a deferral decision goes to the Supervisory Committee after
    the investigation is closed. -/
def deferralSentToCommitteeAfterClosure (deferredByReasonedDecision : Bool) : Bool :=
  deferredByReasonedDecision

/-! ## Arts. 12d to 12f: the EPPO bar -/

/-- Arts. 12c(5), 12d(1), 12e and 12f: what the EPPO is doing on the same facts. -/
structure EPPOStatus where
  /-- Art. 12d(1): the EPPO is conducting an investigation into the same facts. -/
  investigatingSameFacts : Bool
  /-- Art. 12e(1)(c): the EPPO has requested the Office, under Art. 101(3) of Regulation
      2017/1939, to conduct an administrative investigation in support. -/
  supportRequested : Bool
  /-- Art. 12f(1), first subparagraph: the Director-General, in a duly justified case, has
      informed the EPPO in writing of a complementary investigation. -/
  complementaryNotified : Bool
  /-- Art. 12f(1), third subparagraph: the time limit for an objection has expired. -/
  objectionLimitExpired : Bool
  /-- Art. 12f(1): an objection of the EPPO is in force. -/
  objectionInForce : Bool
  deriving DecidableEq, Repr

/-- Art. 12f(1): a complementary investigation may run: notified, no objection within the time
    limit, and no later objection in force. -/
def EPPOStatus.complementaryCleared (s : EPPOStatus) : Bool :=
  s.complementaryNotified && s.objectionLimitExpired && !s.objectionInForce

/-- Arts. 12d(1), 12e and 12f: the EPPO situation allows the Office to investigate. -/
def EPPOStatus.permits (s : EPPOStatus) : Bool :=
  !s.investigatingSameFacts || s.supportRequested || s.complementaryCleared

/-- Art. 12d(1): an ongoing investigation must be discontinued (and Art. 12c(5): not
    continued) when the EPPO situation does not permit it. -/
def EPPOStatus.mustDiscontinue (s : EPPOStatus) : Bool := !s.permits

/-- Art. 5(1): the source of the suspicion. -/
inductive Source where
  /-- Information from a third party. -/
  | thirdParty
  /-- Anonymous information. -/
  | anonymous
  /-- The Office's own information. -/
  | own
  deriving DecidableEq, Repr

/-- Art. 5(2): who asks for the investigation. -/
inductive Initiator where
  /-- The Director-General on his or her own initiative. -/
  | ownInitiative
  /-- A request from an institution, body, office or agency. -/
  | iboaRequest
  /-- A request from a Member State. -/
  | memberStateRequest
  deriving DecidableEq, Repr

/-- Art. 5: a possible opening. -/
structure Opening where
  /-- Art. 5(1): the matter suspected. -/
  matter : Matter
  /-- Art. 5(1): there is a sufficient suspicion. -/
  sufficientSuspicion : Bool
  /-- Art. 5(1): where it comes from. -/
  source : Source
  /-- Art. 5(2): who initiated. -/
  initiator : Initiator
  /-- Art. 5(2): the decision is taken by the Director-General (or a delegate, Art. 17(6)). -/
  byDirectorGeneral : Bool
  /-- Arts. 12d to 12f: the EPPO situation. -/
  eppo : EPPOStatus

/-- Arts. 5(1), 5(2) and 12d(1): the Director-General may open the investigation. Opening is
    discretionary (resources, proportionality); this is the permission. -/
def Opening.mayOpen (o : Opening) : Bool :=
  o.matter.inMandate && o.sufficientSuspicion && o.byDirectorGeneral && o.eppo.permits

/-- Art. 5(6): when no investigation is opened despite a sufficient suspicion, the information
    must be sent without delay to the national authorities or the institution. -/
def Opening.mustForward (o : Opening) (opened : Bool) : Bool :=
  o.sufficientSuspicion && !opened

/-- Art. 5(1): anonymous information may ground the suspicion; the source does not matter. -/
theorem source_irrelevant (o : Opening) (s : Source) :
    ({ o with source := s } : Opening).mayOpen = o.mayOpen := rfl

/-- Art. 5(1): without a sufficient suspicion nothing is opened. -/
theorem no_open_without_suspicion (o : Opening) (h : o.sufficientSuspicion = false) :
    o.mayOpen = false := by
  simp [Opening.mayOpen, h]

/-- Art. 5(2): only the Director-General opens. -/
theorem only_director_general (o : Opening) (h : o.byDirectorGeneral = false) :
    o.mayOpen = false := by
  simp [Opening.mayOpen, h]

/-- Arts. 5(1), 12d(1), 12e and 12f: no investigation of the Office runs in parallel with an
    EPPO investigation into the same facts, unless it supports the EPPO at its request or is
    a complementary investigation to which the EPPO has not objected. -/
theorem no_parallel_with_eppo (o : Opening) (hi : o.eppo.investigatingSameFacts = true)
    (ho : o.mayOpen = true) :
    o.eppo.supportRequested = true ∨ o.eppo.complementaryCleared = true := by
  simp only [Opening.mayOpen, EPPOStatus.permits, hi, Bool.and_eq_true, Bool.or_eq_true,
    Bool.not_true, Bool.false_eq_true, false_or] at ho
  exact ho.2

/-- Art. 12d(1): the same bar applies to an ongoing investigation. -/
theorem discontinue_parallel (s : EPPOStatus) (hi : s.investigatingSameFacts = true)
    (hs : s.supportRequested = false) (hc : s.complementaryCleared = false) :
    s.mustDiscontinue = true := by
  simp [EPPOStatus.mustDiscontinue, EPPOStatus.permits, hi, hs, hc]

/-- Art. 12f(1), third subparagraph: a later objection of the EPPO stops a complementary
    investigation. -/
theorem objection_stops (s : EPPOStatus) (hi : s.investigatingSameFacts = true)
    (hs : s.supportRequested = false) (ho : s.objectionInForce = true) :
    s.mustDiscontinue = true := by
  simp [EPPOStatus.mustDiscontinue, EPPOStatus.permits, EPPOStatus.complementaryCleared, hi,
    hs, ho]

/-- Art. 12f(1): notification alone is not enough while the EPPO's time limit runs. -/
theorem notified_not_yet_cleared (s : EPPOStatus) (h : s.objectionLimitExpired = false) :
    s.complementaryCleared = false := by
  simp [EPPOStatus.complementaryCleared, h]

/-- Art. 5(3): while the Director-General considers a request or the Office investigates, the
    institution concerned does not open a parallel investigation unless agreed with the
    Office; the rule does not apply to investigations of the EPPO. -/
def iboaMayOpenParallel (agreedWithOffice byEPPO : Bool) : Bool := agreedWithOffice || byEPPO

/-- Art. 5(4): the decision on a request is due within two months of its receipt. -/
def requestDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Art. 5(4): with no decision by the deadline, the Office is deemed to have decided not to
    open an investigation. -/
def deemedNotOpened (hol : List Date) (receipt : Date) (decidedOn : Option Nat) : Bool :=
  match decidedOn with
  | none => true
  | some d => decide (requestDeadline hol receipt < d)

/-- Art. 5(4): a decision taken within the two months is not deemed a refusal. -/
theorem decided_in_time (hol : List Date) (receipt : Date) (d : Nat)
    (h : d ≤ requestDeadline hol receipt) : deemedNotOpened hol receipt (some d) = false := by
  simp [deemedNotOpened]; omega

/-! ## Art. 7: conduct and duration -/

/-- Art. 7(1): the Director-General does not personally carry out investigative acts. -/
def directorGeneralMayActPersonally : Bool := false

/-- Art. 7(8): the month, counted from the opening, at whose end the `k`-th report to the
    Supervisory Committee falls due (12 months, then every six months). -/
def reportMonth (k : Nat) : Nat := 12 + 6 * k

/-- Art. 7(8): the first report falls due at the end of the 12-month period. -/
theorem reportMonth_zero : reportMonth 0 = 12 := rfl

/-- Art. 7(8): reports follow each other every six months. -/
theorem reportMonth_succ (k : Nat) : reportMonth (k + 1) = reportMonth k + 6 := by
  simp only [reportMonth]; omega

/-- Art. 7(8): day number on which the `k`-th report falls due. -/
def reportDay (opened : Date) (k : Nat) : Nat := (opened.addMonths (reportMonth k)).toDays

/-- Art. 7(8): the `k`-th report is owed if the investigation is still open at the end of the
    day it falls due (`closedOn` is the day of closure, if any). -/
def reportOwed (opened : Date) (closedOn : Option Nat) (k : Nat) : Bool :=
  match closedOn with
  | none => true
  | some c => decide (reportDay opened k < c)

/-- Helper for Art. 7(8): adding more months never gives an earlier date. -/
theorem addMonths_le_addMonths {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd n) (Date.addMonths_valid hd m)
  obtain ⟨_, _, _, _, h5⟩ := hd
  have := daysInMonth_le d.year d.month
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_eq_of_le h with hlt | rfl
  · generalize hia : d.year * 12 + (d.month - 1) + n = ia
    generalize hib : d.year * 12 + (d.month - 1) + m = ib
    have hi : ia < ib := by omega
    have := Nat.min_le_left d.day (daysInMonth (ia / 12) (ia % 12 + 1))
    omega
  · exact Nat.le_refl _

/-- Art. 7(8): later reports fall due no earlier. -/
theorem reportDay_mono {opened : Date} (hv : opened.Valid) {j k : Nat} (h : j ≤ k) :
    reportDay opened j ≤ reportDay opened k :=
  addMonths_le_addMonths hv (by simp only [reportMonth]; omega)

/-- Art. 7(8): if a report is owed, every earlier one was owed too. -/
theorem reportOwed_of_le {opened : Date} (hv : opened.Valid) (c : Option Nat) {j k : Nat}
    (h : j ≤ k) (hk : reportOwed opened c k = true) : reportOwed opened c j = true := by
  cases c with
  | none => rfl
  | some c =>
    simp only [reportOwed, decide_eq_true_eq] at hk ⊢
    have := reportDay_mono hv h
    omega

/-- Art. 7(8): an investigation closed within 12 months owes no report. -/
theorem no_report_within_twelve_months {opened : Date} (hv : opened.Valid) (c k : Nat)
    (h : c ≤ reportDay opened 0) : reportOwed opened (some c) k = false := by
  have := reportDay_mono hv (Nat.zero_le k)
  simp only [reportOwed, decide_eq_false_iff_not]
  omega

/-- Art. 7(8): an investigation still open after 12 months owes at least the first report. -/
theorem first_report_owed (opened : Date) (c : Nat) (h : reportDay opened 0 < c) :
    reportOwed opened (some c) 0 = true := by
  simp [reportOwed, h]

/-! ## Art. 9: procedural guarantees -/

/-- Art. 9(2): who is invited to an interview. -/
inductive Interviewee where
  /-- A person concerned (Art. 2(5)). -/
  | personConcerned
  /-- A witness. -/
  | witness
  deriving DecidableEq, Repr

/-- Art. 9(2): whether the notice period is shortened. -/
inductive Shortening where
  /-- No shortening. -/
  | standard
  /-- Shortened with the express consent of the person. -/
  | expressConsent
  /-- Shortened on duly reasoned grounds of urgency of the investigation. -/
  | urgency
  deriving DecidableEq, Repr

/-- Art. 9(2), fourth subparagraph: a formal interview, or statements taken during an
    on-the-spot check and inspection. -/
inductive Setting where
  /-- An interview on invitation. -/
  | interview
  /-- Statements in the context of an on-the-spot check and inspection. -/
  | onTheSpot
  deriving DecidableEq, Repr

/-- Art. 9(2): a minimum notice period. -/
inductive Notice where
  /-- At least `n` working days. -/
  | workingDays (n : Nat)
  /-- At least `n` hours. -/
  | hours (n : Nat)
  /-- No minimum. -/
  | free
  deriving DecidableEq, Repr

/-- Art. 9(2): the minimum notice of an invitation to an interview. -/
def requiredNotice : Setting → Interviewee → Shortening → Notice
  | .onTheSpot, _, _ => .free
  | .interview, .personConcerned, .standard => .workingDays 10
  | .interview, .personConcerned, .expressConsent => .free
  | .interview, .personConcerned, .urgency => .hours 24
  | .interview, .witness, .standard => .hours 24
  | .interview, .witness, _ => .free

/-- Art. 9(2): the notice is respected when the invitation is sent at hour `sent` and the
    interview held at hour `held`. -/
def Notice.respected (hol : List Date) (sent held : Nat) : Notice → Bool
  | .workingDays n => decide (addWorkingDays hol (sent / 24) n ≤ held / 24)
  | .hours n => decide (sent + n ≤ held)
  | .free => true

/-- Art. 9(2): an invitation to an interview. -/
structure Invitation where
  /-- Who is invited. -/
  interviewee : Interviewee
  /-- The setting. -/
  setting : Setting
  /-- Any shortening of the notice. -/
  shortening : Shortening
  /-- Hour at which the invitation is sent. -/
  sent : Nat
  /-- Hour of the interview. -/
  held : Nat
  /-- Art. 9(2): the invitation lists the rights of the person concerned, in particular the
      right to be assisted by a person of his or her choice. -/
  listsRights : Bool
  deriving DecidableEq, Repr

/-- Art. 9(2): the invitation complies with the notice and content rules. -/
def Invitation.valid (hol : List Date) (i : Invitation) : Bool :=
  (requiredNotice i.setting i.interviewee i.shortening).respected hol i.sent i.held &&
    (i.setting != .interview || i.interviewee != .personConcerned || i.listsRights)

/-- Art. 9(2): a person concerned is invited with at least 10 working days' notice unless the
    period is shortened by express consent or for urgency, or the statement is taken during an
    on-the-spot check. -/
theorem notice_ten_working_days (s : Setting) (sh : Shortening)
    (h : requiredNotice s .personConcerned sh ≠ .workingDays 10) :
    s = .onTheSpot ∨ sh = .expressConsent ∨ sh = .urgency := by
  cases s <;> cases sh <;> simp_all [requiredNotice]

/-- Art. 9(2): without shortening, a valid invitation of a person concerned leaves at least
    10 working days, hence at least 10 calendar days. -/
theorem ten_working_days_bound (hol : List Date) (i : Invitation)
    (hp : i.interviewee = .personConcerned) (hs : i.setting = .interview)
    (hsh : i.shortening = .standard) (hv : i.valid hol = true) :
    addWorkingDays hol (i.sent / 24) 10 ≤ i.held / 24 ∧ i.sent / 24 + 10 ≤ i.held / 24 := by
  simp only [Invitation.valid, hp, hs, hsh, requiredNotice, Notice.respected,
    Bool.and_eq_true, decide_eq_true_eq] at hv
  have := le_addWorkingDays hol (i.sent / 24) 10
  exact ⟨hv.1, by omega⟩

/-- Art. 9(2): even for urgency, a person concerned has at least 24 hours. -/
theorem urgency_floor (hol : List Date) (i : Invitation) (hp : i.interviewee = .personConcerned)
    (hs : i.setting = .interview) (hsh : i.shortening = .urgency) (hv : i.valid hol = true) :
    i.sent + 24 ≤ i.held := by
  simp only [Invitation.valid, hp, hs, hsh, requiredNotice, Notice.respected,
    Bool.and_eq_true, decide_eq_true_eq] at hv
  exact hv.1

/-- Art. 9(2): ten working days' notice always exceeds 24 hours. -/
theorem ten_working_days_exceeds_24h (hol : List Date) (sent held : Nat)
    (h : (Notice.workingDays 10).respected hol sent held = true) : sent + 24 ≤ held := by
  simp only [Notice.respected, decide_eq_true_eq] at h
  have := le_addWorkingDays hol (sent / 24) 10
  omega

/-- Art. 9(2): the invitation of a person concerned must list the rights. -/
theorem rights_listed (hol : List Date) (i : Invitation) (hp : i.interviewee = .personConcerned)
    (hs : i.setting = .interview) (hv : i.valid hol = true) : i.listsRights = true := by
  simp only [Invitation.valid, hp, hs, Bool.and_eq_true] at hv
  simpa using hv.2

/-- Art. 9(2), fifth subparagraph: past statements of a witness who turns out to be a person
    concerned may be used against him or her only after an opportunity to comment on them. -/
def pastStatementsUsable (opportunityToComment : Bool) : Bool := opportunityToComment

/-- Art. 9(3): a member of staff who may be a person concerned is informed, unless that would
    prejudice the investigation or national judicial proceedings. -/
def informPersonConcerned (prejudice : Bool) : Bool := !prejudice

/-- Art. 9(4): the invitation to comment before conclusions naming a person concerned. -/
structure CommentInvitation where
  /-- The invitation to comment was sent (in writing or at an interview). -/
  invited : Bool
  /-- Day number of receipt of the invitation. -/
  receipt : Nat
  /-- Day number on which the time limit for comments ends. -/
  limit : Nat
  /-- Any shortening, by express consent or for urgency. -/
  shortening : Shortening
  deriving DecidableEq, Repr

/-- Art. 9(4), second subparagraph: the time limit is at least 10 working days from receipt
    unless shortened. -/
def CommentInvitation.limitOk (hol : List Date) (c : CommentInvitation) : Bool :=
  match c.shortening with
  | .standard => decide (addWorkingDays hol c.receipt 10 ≤ c.limit)
  | _ => true

/-- Art. 9(4): conclusions referring by name to the person concerned may be drawn up only after
    the opportunity to comment, with a lawful time limit. -/
def CommentInvitation.mayName (hol : List Date) (c : CommentInvitation) : Bool :=
  c.invited && c.limitOk hol

/-- Art. 9(4): no conclusions naming a person concerned who was not invited to comment. -/
theorem no_naming_without_comment (hol : List Date) (c : CommentInvitation)
    (h : c.invited = false) : c.mayName hol = false := by
  simp [CommentInvitation.mayName, h]

/-- Art. 9(4): the comment period, unshortened, is at least 10 calendar days. -/
theorem comment_period_bound (hol : List Date) (c : CommentInvitation)
    (hs : c.shortening = .standard) (h : c.mayName hol = true) : c.receipt + 10 ≤ c.limit := by
  simp only [CommentInvitation.mayName, CommentInvitation.limitOk, hs, Bool.and_eq_true,
    decide_eq_true_eq] at h
  have := le_addWorkingDays hol c.receipt 10
  omega

/-- Arts. 12c(7) and 12d(1): how the Office's investigation ends. -/
inductive Closure where
  /-- Completed with a report. -/
  | completed
  /-- Closed following a report to the EPPO (Art. 12c(7)). -/
  | afterEPPOReport
  /-- Discontinued because the EPPO investigates the same facts (Art. 12d(1)). -/
  | discontinuedForEPPO
  deriving DecidableEq, Repr

/-- Arts. 12c(7) and 12d(1): Art. 9(4) and Art. 11 do not apply when the investigation ends in
    favour of the EPPO. -/
def Closure.art9_4And11Apply : Closure → Bool
  | .completed => true
  | _ => false

/-! ## Arts. 9a and 9b: Controller of procedural guarantees and complaints -/

/-- Art. 9a(1): the Controller is appointed for five years. -/
def controllerTermYears : Nat := 5

/-- Art. 9a(1): the term is not renewable. -/
def controllerRenewable : Bool := false

/-- Art. 9b(1) and (2): a complaint to the Controller. -/
structure Complaint where
  /-- Day the complainant became aware of the facts. -/
  aware : Date
  /-- Day the investigation was closed, if it was. -/
  closed : Option Date
  /-- Day number on which the complaint is lodged. -/
  lodged : Nat
  /-- Art. 9b(2), second subparagraph: for a complaint about the notice period of Art. 9(2)
      or (4), the day number on which that notice period expires. -/
  noticeEnds : Option Nat
  deriving DecidableEq, Repr

/-- Art. 9b(2): the complaint is lodged in time. -/
def Complaint.inTime (hol : List Date) (c : Complaint) : Bool :=
  decide (c.lodged ≤ periodEnd hol c.aware (.months 1)) &&
  (match c.closed with
   | none => true
   | some d => decide (c.lodged ≤ periodEnd hol d (.months 1))) &&
  (match c.noticeEnds with
   | none => true
   | some e => decide (c.lodged < e))

/-- Art. 9b(2): a complaint lodged more than one month after closure is out of time,
    whenever the complainant became aware. -/
theorem late_after_closure (hol : List Date) (c : Complaint) (d : Date) (hc : c.closed = some d)
    (h : periodEnd hol d (.months 1) < c.lodged) : c.inTime hol = false := by
  simp only [Complaint.inTime, hc]
  have : decide (c.lodged ≤ periodEnd hol d (.months 1)) = false := by
    simp only [decide_eq_false_iff_not]; omega
  simp [this]

/-- Art. 9b(3): the Controller checks admissibility within 10 working days of receipt. -/
def admissibilityDeadline (hol : List Date) (receipt : Nat) : Nat := addWorkingDays hol receipt 10

/-- Art. 9b(3): the Office has 15 working days to act and inform the Controller. -/
def officeActionDeadline (hol : List Date) (invited : Nat) : Nat := addWorkingDays hol invited 15

/-- Art. 9b(5): the recommendation is due two months after the Office informs the Controller
    or, failing information, after the 15-working-day limit; in exceptional cases a further
    15 calendar days may be added. -/
def recommendationDeadline (hol : List Date) (base : Date) (extended : Bool) : Nat :=
  if extended then nextWorkingDay hol (periodEnd hol base (.months 2) + 15)
  else periodEnd hol base (.months 2)

/-- Art. 9b(5): the extension never shortens the period. -/
theorem extension_later (hol : List Date) (base : Date) :
    recommendationDeadline hol base false ≤ recommendationDeadline hol base true := by
  simp only [recommendationDeadline, Bool.false_eq_true, ↓reduceIte]
  have := le_nextWorkingDay hol (periodEnd hol base (.months 2) + 15)
  omega

/-- Art. 9b(5), last subparagraph: without a recommendation in time, the complaint is deemed
    dismissed without a recommendation. -/
def deemedDismissed (deadline : Nat) (recommendedOn : Option Nat) : Bool :=
  match recommendedOn with
  | none => true
  | some r => decide (deadline < r)

/-- Art. 9b(1): a complaint has no suspensive effect on the investigation. -/
def complaintSuspends : Bool := false

/-! ## Art. 10: confidentiality -/

/-- Art. 10(3b): a request of the person concerned for the report under Art. 11. -/
structure ReportAccess where
  /-- The Office recommended a judicial follow-up. -/
  judicialFollowUp : Bool
  /-- All recipients consented explicitly. -/
  allConsented : Bool
  /-- A recipient objected within 12 months of receipt of the request. -/
  objection : Bool
  /-- Twelve months have passed since the recipients received the request. -/
  twelveMonthsPassed : Bool
  /-- The competent authority authorised earlier access. -/
  earlyAuthorisation : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3b): the Office grants access to the report. -/
def ReportAccess.granted (r : ReportAccess) : Bool :=
  r.judicialFollowUp &&
    (r.allConsented || r.earlyAuthorisation || (r.twelveMonthsPassed && !r.objection))

/-- Art. 10(3b): silence for 12 months counts as consent. -/
theorem silence_consents (r : ReportAccess) (hj : r.judicialFollowUp = true)
    (ht : r.twelveMonthsPassed = true) (ho : r.objection = false) : r.granted = true := by
  simp [ReportAccess.granted, hj, ht, ho]

/-- Art. 10(5): staff of the Office and of the Supervisory Committee secretariat may disclose
    information received in their functions only if authorised or already lawfully public. -/
def mayDisclose (authorised alreadyPublic : Bool) : Bool := authorised || alreadyPublic

/-! ## Art. 11: report and follow-up -/

/-- Art. 11(1): contents of the investigation report. -/
structure Report where
  /-- The legal basis for the investigation. -/
  legalBasis : Bool
  /-- The procedural steps followed. -/
  proceduralSteps : Bool
  /-- The facts established and their preliminary classification in law. -/
  factsAndClassification : Bool
  /-- The estimated financial impact. -/
  financialImpact : Bool
  /-- The respect of the procedural guarantees of Art. 9. -/
  guaranteesRespected : Bool
  /-- The conclusions. -/
  conclusions : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): the report gives account of every required element. -/
def Report.complete (r : Report) : Bool :=
  r.legalBasis && r.proceduralSteps && r.factsAndClassification && r.financialImpact &&
    r.guaranteesRespected && r.conclusions

/-- Art. 11(2): proceedings in which the report is admissible evidence. -/
inductive Proceedings where
  /-- Point (a): non-criminal judicial proceedings before national courts. -/
  | nationalNonCriminal
  /-- Point (a): administrative proceedings in the Member States. -/
  | nationalAdministrative
  /-- Point (b): criminal proceedings of the Member State where needed. -/
  | nationalCriminal
  /-- Point (c): judicial proceedings before the CJEU. -/
  | cjeu
  /-- Point (c): administrative proceedings in the institutions. -/
  | iboaAdministrative
  /-- Any other proceedings. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 11(2): the report is admissible. -/
def Proceedings.admissible : Proceedings → Bool
  | .other => false
  | _ => true

/-- Art. 11(2)(b): in criminal proceedings the report has the same value as reports of national
    administrative inspectors, and is subject to the same evaluation rules. -/
def Proceedings.sameValueAsNationalInspectors : Proceedings → Bool
  | .nationalCriminal => true
  | _ => false

/-- Art. 11(5): an internal investigation revealing possible criminal facts is transmitted
    without delay to the national judicial authorities, without prejudice to Arts. 12c and 12d. -/
def transmitToJudiciary (k : Kind) (criminalFacts : Bool) : Bool :=
  k.art4Applies && criminalFacts

/-- Art. 11(7): when no evidence is found against a person concerned, the investigation is
    closed and the person informed within 10 working days. -/
def closureNoticeDeadline (hol : List Date) (closed : Nat) : Nat := addWorkingDays hol closed 10

/-! ## Arts. 12c and 12g: reporting to the EPPO -/

/-- Art. 12c: information on possible criminal conduct received by the Office. -/
structure CriminalInfo where
  /-- The EPPO could exercise its competence under Chapter IV of Regulation 2017/1939. -/
  eppoCompetent : Bool
  /-- Art. 12c(3): the allegation is manifestly unsubstantiated. -/
  manifestlyUnsubstantiated : Bool
  /-- Art. 12c(2): the information contains the minimum elements of a report. -/
  minimumElements : Bool
  /-- Art. 12c(4): an investigation of the Office is ongoing. -/
  officeInvestigationOngoing : Bool
  deriving DecidableEq, Repr

/-- Art. 12c(1) and (3): the Office must report to the EPPO without undue delay. -/
def CriminalInfo.mustReport (c : CriminalInfo) : Bool :=
  c.eppoCompetent && !c.manifestlyUnsubstantiated

/-- Art. 12c(4): the Office may first conduct a preliminary evaluation. -/
def CriminalInfo.mayEvaluate (c : CriminalInfo) : Bool :=
  !c.minimumElements && !c.officeInvestigationOngoing

/-- Art. 12c(4): the preliminary evaluation ends within two months of receipt. -/
def evaluationDeadline (hol : List Date) (receipt : Date) : Nat :=
  periodEnd hol receipt (.months 2)

/-- Art. 12c(3): manifestly unsubstantiated allegations need not be reported. -/
theorem unsubstantiated_not_reported (c : CriminalInfo) (h : c.manifestlyUnsubstantiated = true) :
    c.mustReport = false := by
  simp [CriminalInfo.mustReport, h]

/-- Art. 12g(1): the requests the EPPO must answer. -/
inductive EPPORequest where
  /-- Art. 12c(5): whether the EPPO is investigating. -/
  | art12c5
  /-- Art. 12d(1): whether the EPPO is investigating. -/
  | art12d1
  /-- Art. 12f(1): information on a complementary investigation. -/
  | art12f1
  deriving DecidableEq, Repr

/-- Art. 12g(1), third subparagraph: default reply limits, in working days, until the working
    arrangements set others. -/
def EPPORequest.defaultReplyDays : EPPORequest → Nat
  | .art12c5 | .art12d1 => 10
  | .art12f1 => 20

/-- Art. 12g(1): the default reply deadline. -/
def EPPORequest.replyDeadline (hol : List Date) (r : EPPORequest) (sent : Nat) : Nat :=
  addWorkingDays hol sent r.defaultReplyDays

/-- Art. 12g(1): the EPPO has no less time on a complementary investigation than on a
    verification request. -/
theorem complementary_longer (hol : List Date) (r : EPPORequest) (sent : Nat) :
    r.replyDeadline hol sent ≤ EPPORequest.art12f1.replyDeadline hol sent := by
  cases r
  · exact addWorkingDays_mono hol sent (show 10 ≤ 20 by decide)
  · exact addWorkingDays_mono hol sent (show 10 ≤ 20 by decide)
  · exact Nat.le_refl _

/-! ## Art. 15: Supervisory Committee; Art. 17: Director-General -/

/-- Art. 15(2): five members. -/
def committeeMembers : Nat := 5

/-- Art. 15(3): five-year term, not renewable. -/
def committeeTermYears : Nat := 5

/-- Art. 15(8): at least 10 meetings a year. -/
def committeeMinMeetings : Nat := 10

/-- Art. 15(8): decisions by a majority of the component members. -/
def committeeDecides (votesFor : Nat) : Bool := decide (committeeMembers < 2 * votesFor)

/-- Art. 15(8): three votes carry a decision, two do not, whatever the attendance. -/
theorem committee_three_votes : committeeDecides 3 = true ∧ committeeDecides 2 = false :=
  ⟨rfl, rfl⟩

/-- Art. 15(8): the Committee meets the yearly minimum. -/
def committeeMeetsMinimum (meetings : Nat) : Bool := decide (committeeMinMeetings ≤ meetings)

/-- Art. 17(1): the Director-General's term is seven years, not renewable. -/
def directorGeneralTermYears : Nat := 7

/-- Art. 17(2): the call for applications is published at the latest six months before the end
    of the term in office. -/
def callInTime (call termEnd : Date) : Bool := decide ((call.addMonths 6).toDays ≤ termEnd.toDays)

/-! ## Witnesses and counterexamples -/

/-- Arts. 5(1) and 12f(1): a fraud case the EPPO is investigating, where the Office notified a
    complementary investigation and the EPPO did not object in time. -/
def complementaryWitness : Opening :=
  { matter := { conduct := .fraud, budget := .union }, sufficientSuspicion := true,
    source := .thirdParty, initiator := .ownInitiative, byDirectorGeneral := true,
    eppo := { investigatingSameFacts := true, supportRequested := false,
              complementaryNotified := true, objectionLimitExpired := true,
              objectionInForce := false } }

/-- Arts. 5(1) and 12f(1): non-vacuity of `no_parallel_with_eppo`; an investigation alongside
    the EPPO's is possible. -/
theorem complementaryWitness_opens :
    complementaryWitness.eppo.investigatingSameFacts = true ∧
      complementaryWitness.mayOpen = true := by decide

/-- Arts. 12d(1) and 12f(1), counterexample: an EPPO investigation into the same facts does
    not by itself bar the Office in every case. -/
theorem eppo_not_absolute_bar :
    ¬ ∀ o : Opening, o.eppo.investigatingSameFacts = true → o.mayOpen = false :=
  fun h => absurd (h complementaryWitness rfl) (by decide)

/-- Art. 9(2): a witness invited at hour 0 of day 0 (a Monday) for 24 hours later. -/
def witnessNextDay : Invitation :=
  { interviewee := .witness, setting := .interview, shortening := .standard, sent := 0,
    held := 24, listsRights := true }

/-- Art. 9(2): the same timing for a person concerned. -/
def concernedNextDay : Invitation := { witnessNextDay with interviewee := .personConcerned }

/-- Art. 9(2): the same person concerned invited for the Monday two weeks later, the tenth
    working day. -/
def concernedTwoWeeks : Invitation := { concernedNextDay with held := 14 * 24 }

/-- Art. 9(2), counterexample: 24 hours suffice for a witness but not for a person
    concerned. -/
theorem witness_notice_not_enough :
    witnessNextDay.valid [] = true ∧ concernedNextDay.valid [] = false := by decide

/-- Art. 9(2): non-vacuity of `ten_working_days_bound`; two weeks give exactly ten working
    days, and the invitation is valid. -/
theorem concernedTwoWeeks_valid : concernedTwoWeeks.valid [] = true := by decide

/-- Art. 7(8), counterexample: "every six months" is not a fixed number of days; for
    investigations opened on 1 March and 31 August 2025 the second report follows the first by
    184 days (1 March to 1 September 2026) and 181 days (31 August 2026 to 28 February 2027). -/
theorem six_months_vary :
    reportDay ⟨2025, 3, 1⟩ 1 - reportDay ⟨2025, 3, 1⟩ 0 = 184 ∧
      reportDay ⟨2025, 8, 31⟩ 1 - reportDay ⟨2025, 8, 31⟩ 0 = 181 := by decide

end EuLaw.Budget.OLAF
