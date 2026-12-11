import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Banking.EBA
import EuLawLean.Energy.Governance

/-!
# ACER: Regulation (EU) 2019/942

Regulation (EU) 2019/942 of the European Parliament and of the Council of 5 June 2019 establishing
a European Union Agency for the Cooperation of Energy Regulators (recast), OJ L 158, 14.6.2019,
p. 22, ELI `http://data.europa.eu/eli/reg/2019/942/oj` (CELEX 32019R0942).

## Version used and legal status on 11 December 2026

Consolidated version `02019R0942-20250205` (CELLAR). It incorporates every amending act recorded
in CELLAR (M1 to M5), none of which is later than that version. The amendment markers of the
consolidated text show, among others:

* M1, Regulation (EU) 2022/869 (TEN-E): Art. 11(c) and (d) (TEN-E obligations, investment requests
  and cross-border cost allocation under Art. 16(7) of 2022/869).
* M2, Regulation (EU) 2024/1106 (REMIT reform): Art. 12(c) to (e) (investigations, authorisation
  of inside information platforms and registered reporting mechanisms, periodic penalty payments),
  Art. 32(1) (fees), deletion of Art. 6(8).
* M3, Regulation (EU) 2024/1747 (electricity market design): Art. 2(aa), the list of individual
  decisions in Art. 2(d), the last subparagraph of Art. 3(2), Arts. 4(9), 5(8) second
  subparagraph, 5(9), 6(9), 15(4) second subparagraph and 15(5).
* M4, Regulation (EU) 2024/1787 (methane): Art. 15(8) (unit investment cost indicators every 3
  years).
* M5, Regulation (EU) 2024/1789 (hydrogen and decarbonised gas markets): the ENNOH and hydrogen
  operators in Arts. 2 to 4, Art. 6(9a) to (9d), Art. 15(1) second subparagraph, 15(6), 15(7).

The Regulation entered into force on 4 July 2019 (Art. 47) and repealed Regulation (EC)
No 713/2009 (Art. 46). The consolidated text still refers in places to Regulation 715/2009 and
Directive 2009/73 (among others Arts. 1(2), 2(e), 4(5), 5(8), 6(1), 6(7), 10, 13, 14(2),
21(1)(a)); Art. 6(12)(a) reads
"Article (59)(1)"; Arts. 4(6) and 4(8) cite points (e) and (f) of Art. 78(1) of Directive
2024/1788 respectively. These are described, not corrected. No CJEU case is cited: none was read
on CELLAR for this module.

## Checked figures and rules

* Art. 2: types of act; the list of individual decisions in point (d).
* Art. 3(2): information decisions state purpose, legal basis and a time limit.
* Art. 4(7): regulators decide unanimously within four months of receipt of ACER's reasoned
  opinion, otherwise referral under Art. 6(10). Art. 4(8): three months to remedy.
* Art. 5(2): all-regulator terms and conditions or methodologies (points (a) to (c)) go to ACER.
  Art. 5(3): regional ones need unanimity, are notified to ACER within one week, and go to ACER
  under Art. 6(10) failing unanimity, on joint referral, or at the Director's or the Board of
  Regulators' request. Art. 5(4): delegated acts after 4 July 2019: ACER where the regulators fail
  to agree. Art. 5(6): ACER's period is set by the network code, starting the day after referral.
  Art. 5(5): Commission report by 31 October 2023 and every three years.
* Art. 6(6): four months to comply with ACER's opinion; Art. 6(7): ACER's opinion within three
  months. Art. 6(3): Commission report by 5 July 2022 and every four years.
* Art. 6(10): ACER decides where the regulators fail to agree within six months of referral to the
  last of them (four months in Art. 4(7) and the listed Directive cases), extendable on joint
  request by up to six months (not in the four-month cases), or on joint request; for electricity
  network codes and guidelines adopted as delegated acts after 4 July 2019 only on request of at
  least 60 % of the competent regulators (either one where there are two).
* Art. 6(12)(a): ACER decides within six months of referral (four months in the same cases).
* Art. 11(d): investment requests and cost allocation (TEN-E Art. 16(7), reused from
  `EuLaw.Energy.Governance`).
* Art. 14(4), (6) to (8): publication of agendas; right to be heard, reasons, remedies.
* Art. 16(4): seat in Ljubljana. Art. 17: four bodies.
* Art. 18: nine members (2 Commission, 2 Parliament, 5 Council), four-year term renewable once,
  Chair two years renewable once, meeting at the request of a third of members, decisions by two
  thirds of members present.
* Art. 19(1)(e): programming document by two thirds of the members; Art. 19(1)(k): annual report
  by 1 July.
* Art. 20(1): draft programming document by 31 January, programming document by 31 December.
* Art. 21: one voting member per Member State, Commission non-voting; Chair two and a half years,
  renewable without limit.
* Art. 22(1): two thirds of members present, one vote each. Art. 22(5)(b): no guidance on REMIT
  tasks. Art. 22(6): agenda to Parliament two weeks before, minutes within two weeks after.
* Art. 23: term five years; assessment in the nine months before it ends; one extension of no
  more than five years; no new candidacy after an extension; in office until a successor if not
  extended; appointment from at least three candidates; removal by two thirds of the members of the
  Administrative Board after a favourable opinion of the Board of Regulators.
* Art. 24(2): acts under Arts. 3(1), 4 to 8, 9(1), 9(3), 10, 11(c), 13, 15(4), 30 and 43 need a
  favourable opinion of the Board of Regulators.
* Art. 25: six members and six alternates; decisions by at least four of six; Commission opinion
  on draft rules within three months. Art. 26(1): five years renewable once.
* Art. 27: grounds for exclusion; inadmissible objections.
* Art. 28: appeal within two months of notification (or publication); Board decides within four
  months of lodging; no suspensory effect; confirm or remit.
* Art. 29: actions before the Court only after exhaustion of the appeal procedure.
* Art. 31: four revenue sources, balance, financial year = calendar year.
* Art. 32: fees paid by registered reporting mechanisms and inside information platforms, sufficient
  to cover the costs.
* Art. 33(4): estimate to the Commission by 31 January; Art. 33(11): two weeks for the budgetary
  authority.
* Art. 35: provisional accounts 1 March N+1, report 31 March N+1, final accounts 1 July N+1,
  publication 15 November N+1, reply to the Court of Auditors 30 September N+1, discharge before
  15 May N+2.
* Art. 45: evaluation by 5 July 2024 and every five years; report by 31 October 2025 and at least
  every five years.
* Art. 47: entry into force on the twentieth day after publication (4 July 2019).

## Assumptions

* Periods in months, weeks and days run under Regulation 1182/71 Art. 3 (`periodEnd`), from the
  event named in the text; ACER, the regulators and the Board of Appeal may apply other rules in
  their rules of procedure.
* "Two-thirds majority of the members present" counts abstentions against; votes are only
  modelled with at least one member present (quorum rules of Arts. 18(6) and 22(2) not modelled).
  Art. 18(3) ("by a two-thirds majority") is read as two thirds of the members present (Art. 18(5)).
* "Joint request from the competent regulatory authorities" (Art. 6(10)(b)) means all of them.
* Art. 5(4) gives ACER competence for terms and conditions under delegated acts adopted after
  4 July 2019 where the regulators fail to agree; this is read as unaffected by the 60 % rule of
  the fourth subparagraph of Art. 6(10), which concerns individual decisions on cross-border
  issues under electricity network codes and guidelines.
* An extension requested under Art. 6(10) beyond six months counts as six months.
* Art. 5(4) does not mention a joint referral; for terms and conditions under delegated acts the
  model also lets the regulators refer jointly to ACER, by analogy with Art. 6(10)(b) to which
  Art. 5(4) refers.
* The fallback needs the period to have expired: before its last day, without agreement or a
  joint request, the regulators keep the competence (`deadlocked`).
* Art. 23(6) (staying in office until a successor) is applied only to a term that was not
  extended, as the text says.
* Art. 28(5): a well-founded admissible appeal leads to remittal, an unfounded one to confirmation.
* Art. 29 is read as requiring exhaustion only for decisions open to appeal under Art. 28;
  admissibility under Art. 263 TFEU is not modelled.
* Art. 32(2) "proportionate" and "non-discriminatory" are Boolean inputs; "sufficient to cover"
  means fees at least equal to the costs.
* The Board of Regulators has 27 voting members (one per Member State); participation of third
  countries under Art. 43 is not modelled.

Not modelled: the content of opinions, REMIT and monitoring tasks (Arts. 1, 7 to 10, 12, 13, 15), staff,
liability, privileges, security and language rules (Arts. 36 to 44), the correlation table.
-/

namespace EuLaw.Energy.ACER

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Art. 47: entry into force -/

/-- Art. 47: publication in the Official Journal (OJ L 158, 14.6.2019). -/
def publication : Date := ⟨2019, 6, 14⟩

/-- Art. 47: entry into force on the twentieth day following publication. This is also the
"4 July 2019" of Arts. 5(2) to (5) and 6(10). -/
def entryIntoForce : Date := ⟨2019, 7, 4⟩

/-- Art. 47: 4 July 2019 is the twentieth day after publication (default rule of the Official
Journal module). -/
theorem entryIntoForce_eq :
    EuLaw.Institutions.OfficialJournal.entryIntoForce publication none = entryIntoForce := by
  decide

/-! ## Art. 2 and Arts. 3 to 15: acts of ACER by legal basis -/

/-- Arts. 3 to 15: the provision under which ACER acts. -/
inductive Basis where
  /-- Art. 3(1): opinion or recommendation to the Parliament, the Council or the Commission. -/
  | art3_1
  /-- Art. 3(2): decision requesting information. -/
  | art3_2
  /-- Art. 4(1), (3), (5) to (8): opinions and recommendations on the ENTSOs, the ENNOH, the EU
  DSO entity and regional coordination centres. -/
  | art4Opinion
  /-- Art. 4(4): approval of the methodology on the use of congestion income. -/
  | art4_4
  /-- Art. 5(1): framework guidelines, revised network codes, opinions, monitoring. -/
  | art5_1
  /-- Art. 5(2) to (4): approval of terms and conditions or methodologies. -/
  | art5_2to4
  /-- Art. 5(7): bidding zone review. -/
  | art5_7
  /-- Art. 5(9): flexibility needs proposal. -/
  | art5_9
  /-- Art. 6(1): individual decisions on technical issues. -/
  | art6_1
  /-- Art. 6(2), (4), (5), (7), (9) to (9d): recommendations and opinions to regulators. -/
  | art6Opinion
  /-- Art. 6(10): individual decisions on cross-border regulatory issues. -/
  | art6_10
  /-- Art. 7(2)(a): configuration of system operation regions and approvals. -/
  | art7_2a
  /-- Art. 7(2)(b): information requests to regional coordination centres. -/
  | art7_2b
  /-- Art. 7(2)(c), (d): opinions and recommendations. -/
  | art7Opinion
  /-- Art. 8(a), (b): monitoring and recommendations on nominated market operators. -/
  | art8Opinion
  /-- Art. 8(c): information requests to nominated market operators. -/
  | art8c
  /-- Art. 9(1): resource adequacy methodologies and capacity mechanism specifications. -/
  | art9_1
  /-- Art. 9(2): opinion on national resource adequacy assessments. -/
  | art9_2
  /-- Art. 9(3): crisis scenario and seasonal adequacy methodologies. -/
  | art9_3
  /-- Art. 10: exemptions. -/
  | art10
  /-- Art. 11(c): TEN-E obligations under Regulation 2022/869. -/
  | art11c
  /-- Art. 11(d): investment requests and cross-border cost allocation. -/
  | art11d
  /-- Art. 12: wholesale market integrity and transparency (REMIT). -/
  | art12
  /-- Art. 13: tasks commissioned by network codes and guidelines. -/
  | art13
  /-- Art. 15(1) to (3), (5) to (8): monitoring reports and opinions. -/
  | art15Monitoring
  /-- Art. 15(4): best practice and peak-shaving reports. -/
  | art15_4
  deriving DecidableEq, Repr

/-- Art. 2(d): the individual decisions of ACER. -/
def Basis.isIndividualDecision : Basis → Bool
  | .art3_2 | .art4_4 | .art5_2to4 | .art5_7 | .art5_9 | .art6_1 | .art6_10 | .art7_2a
  | .art7_2b | .art8c | .art9_1 | .art9_3 | .art10 | .art11d | .art12 => true
  | _ => false

/-- Art. 24(2) first subparagraph and Art. 22(5)(a): acts that need a favourable opinion of the
Board of Regulators. -/
def Basis.needsFavourableOpinion : Basis → Bool
  | .art3_2 | .art9_2 | .art11d | .art12 | .art15Monitoring => false
  | _ => true

/-- Art. 22(5)(b): the Board of Regulators gives no guidance on ACER's REMIT tasks. -/
def Basis.borGuidance : Basis → Bool
  | .art12 => false
  | _ => true

/-- Art. 24(2): the Director may adopt the act only with the favourable opinion where needed. -/
def directorMayAdopt (b : Basis) (favourableOpinion : Bool) : Bool :=
  !b.needsFavourableOpinion || favourableOpinion

/-- Art. 24(2): without a favourable opinion, a covered act cannot be adopted. -/
theorem no_opinion_no_act (b : Basis) (h : b.needsFavourableOpinion = true) :
    directorMayAdopt b false = false := by
  simp [directorMayAdopt, h]

/-- Arts. 12 and 24(2): REMIT decisions are individual decisions adopted without the Board of
Regulators' favourable opinion. -/
theorem remit_no_opinion :
    Basis.art12.isIndividualDecision = true ∧ Basis.art12.needsFavourableOpinion = false ∧
      Basis.art12.borGuidance = false := ⟨rfl, rfl, rfl⟩

/-- Arts. 11(d) and 24(2): cost allocation decisions under TEN-E Art. 16(7) are individual
decisions that do not need the Board of Regulators' favourable opinion (Art. 11(d) is not listed). -/
theorem costAllocation_no_opinion :
    Basis.art11d.isIndividualDecision = true ∧ Basis.art11d.needsFavourableOpinion = false :=
  ⟨rfl, rfl⟩

/-- Art. 11(d): ACER's deadline for a cross-border cost allocation decision, as modelled for
Art. 16(7) of Regulation 2022/869. -/
def costAllocationDeadline (referral : Date) (extended : Bool) : Date :=
  EuLaw.Energy.Governance.acerDecisionDeadline referral extended

/-! ## Art. 3(2): information decisions -/

/-- Art. 3(2): an ACER decision requesting information. -/
structure InfoDecision where
  /-- States the purpose of the request. -/
  statesPurpose : Bool
  /-- Refers to the legal basis. -/
  statesLegalBasis : Bool
  /-- Sets a time limit (to be proportionate to the request). -/
  setsTimeLimit : Bool
  /-- ACER has already requested and received the information. -/
  alreadyReceived : Bool
  deriving DecidableEq, Repr

/-- Art. 3(2): the addressee must provide the information. -/
def InfoDecision.binding (d : InfoDecision) : Bool :=
  d.statesPurpose && d.statesLegalBasis && d.setsTimeLimit && !d.alreadyReceived

/-! ## Art. 4: compliance of the ENTSOs, ENNOH, EU DSO entity and RCCs -/

/-- Art. 4(7): last day for the regulators' unanimous coordinated decisions, four months from
receipt of ACER's reasoned opinion. -/
def art4_7Deadline (hol : List Date) (opinionReceived : Date) : Nat :=
  periodEnd hol opinionReceived (.months 4)

/-- Art. 4(8): last day to remedy non-compliance, three months from its identification. -/
def art4_8Deadline (hol : List Date) (identified : Date) : Nat :=
  periodEnd hol identified (.months 3)

/-- Art. 4(8): ACER recommends action to the regulator of the seat where the non-compliance is not
remedied in time, or that regulator has not acted. -/
def art4_8Recommendation (hol : List Date) (identified : Date) (remedied : Option Date)
    (seatRegulatorActed : Bool) : Bool :=
  !seatRegulatorActed ||
    match remedied with
    | none => true
    | some r => decide (art4_8Deadline hol identified < r.toDays)

/-! ## Art. 6(10): who decides cross-border issues; the six-month fallback -/

/-- Art. 6(10) second subparagraph (a) and third subparagraph: months available to the
regulators; four months in Art. 4(7) cases and in the cases under Arts. 59(1)(c), 62(1)(f) of
Directive 2019/944 and 78(1)(f) of Directive 2024/1788, otherwise six months plus any extension
(at most six months, never in the four-month cases). -/
def agreementMonths (fourMonthCase : Bool) (extension : Nat) : Nat :=
  if fourMonthCase then 4 else 6 + min extension 6

/-- Art. 6(10) second subparagraph (a): last day for the regulators to agree, counted from referral
of the case to the last of them. -/
def agreementDeadline (hol : List Date) (lastReferral : Date) (fourMonthCase : Bool)
    (extension : Nat) : Nat :=
  periodEnd hol lastReferral (.months (agreementMonths fourMonthCase extension))

/-- Art. 6(10) second subparagraph (a): on `asOf`, the period has expired without the regulators
agreeing within it (an agreement after the last day does not count). -/
def deadlocked (hol : List Date) (lastReferral : Date) (fourMonthCase : Bool) (extension : Nat)
    (agreement : Option Date) (asOf : Date) : Bool :=
  match agreement with
  | none => decide (agreementDeadline hol lastReferral fourMonthCase extension < asOf.toDays)
  | some d => decide (agreementDeadline hol lastReferral fourMonthCase extension < d.toDays)

/-- Art. 6(10) first and fourth subparagraphs: the act conferring the joint competence on the
regulators. -/
inductive Conferral where
  /-- Point (a): a legislative act adopted under the ordinary legislative procedure. -/
  | legislativeAct
  /-- Point (b): electricity network codes and guidelines adopted before 4 July 2019, and their
  revisions. -/
  | before2019
  /-- Point (c): electricity network codes and guidelines adopted as implementing acts. -/
  | implementingAct
  /-- Point (d): guidelines in Annex I to Regulation 2024/1789. -/
  | gasAnnexI
  /-- Point (e): network codes and guidelines under Arts. 71 to 74 of Regulation 2024/1789. -/
  | gasNetworkCodes
  /-- Fourth subparagraph: new electricity network codes or guidelines adopted as delegated acts
  after 4 July 2019. -/
  | electricityDelegated
  deriving DecidableEq, Repr

/-- Art. 6(10) fourth subparagraph: ACER is competent only on a voluntary basis. -/
def Conferral.voluntaryOnly : Conferral → Bool
  | .electricityDelegated => true
  | _ => false

/-- Art. 6(10): a cross-border regulatory issue requiring a joint decision. -/
structure CrossBorderCase where
  /-- The act conferring the competence. -/
  conferral : Conferral
  /-- Number of competent regulatory authorities. -/
  competent : Nat
  /-- Number of them requesting ACER to decide. -/
  requesting : Nat
  /-- The period of Art. 6(10)(a) expired without agreement (`deadlocked`). -/
  deadlocked : Bool
  deriving DecidableEq, Repr

/-- Art. 6(10) fourth subparagraph: at least 60 % of the competent regulators request, or either
one where only two are involved. -/
def voluntaryRequest (competent requesting : Nat) : Bool :=
  (competent == 2 && decide (1 ≤ requesting)) || decide (60 * competent ≤ 100 * requesting)

/-- Art. 6(10): ACER is competent to adopt the individual decision. -/
def CrossBorderCase.acerCompetent (c : CrossBorderCase) : Bool :=
  decide (2 ≤ c.competent) &&
    (if c.conferral.voluntaryOnly then voluntaryRequest c.competent c.requesting
     else c.deadlocked || decide (c.competent ≤ c.requesting))

/-- Art. 6(10) second subparagraph (a): where the regulators fail to agree in time, ACER decides
(the six-month fallback). -/
theorem six_month_fallback (c : CrossBorderCase) (hv : c.conferral.voluntaryOnly = false)
    (h2 : 2 ≤ c.competent) (ha : c.deadlocked = true) : c.acerCompetent = true := by
  simp [CrossBorderCase.acerCompetent, hv, ha, h2]

/-- Art. 6(10): the fallback in terms of dates: no agreement by the last day of the period means
ACER is competent. -/
theorem fallback_after_deadline (hol : List Date) (r d : Date) (four : Bool) (ext : Nat)
    (c : Conferral) (n k : Nat) (hv : c.voluntaryOnly = false) (h2 : 2 ≤ n)
    (hlate : agreementDeadline hol r four ext < d.toDays) (asOf : Date) :
    (CrossBorderCase.mk c n k (deadlocked hol r four ext (some d) asOf)).acerCompetent = true := by
  apply six_month_fallback _ hv h2
  exact decide_eq_true hlate

/-- Art. 6(10): without a deadlock and without a request from all of them, the regulators keep the
competence (outside the voluntary regime). -/
theorem regulators_keep_competence (c : CrossBorderCase) (hv : c.conferral.voluntaryOnly = false)
    (ha : c.deadlocked = false) (hr : c.requesting < c.competent) : c.acerCompetent = false := by
  have : ¬ c.competent ≤ c.requesting := by omega
  simp [CrossBorderCase.acerCompetent, hv, ha, this]

/-- Art. 6(10) second subparagraph (a): before the period has run, a pending case without
agreement does not yet go to ACER. -/
theorem pending_not_acer (hol : List Date) (r asOf : Date) (four : Bool) (ext : Nat)
    (c : Conferral) (n k : Nat) (hv : c.voluntaryOnly = false) (hk : k < n)
    (hpend : asOf.toDays ≤ agreementDeadline hol r four ext) :
    (CrossBorderCase.mk c n k (deadlocked hol r four ext none asOf)).acerCompetent = false := by
  have h1 : deadlocked hol r four ext none asOf = false := decide_eq_false (by omega)
  exact regulators_keep_competence _ hv h1 hk

/-- Art. 6(10) fourth subparagraph, counterexample: for an electricity network code adopted as a
delegated act after 4 July 2019, a deadlock does not make ACER competent without enough requests. -/
theorem delegated_deadlock_counterexample :
    ∃ c : CrossBorderCase, c.deadlocked = true ∧ c.acerCompetent = false :=
  ⟨⟨.electricityDelegated, 5, 2, true⟩, rfl, by decide⟩

/-- Art. 6(10) fourth subparagraph: one of two regulators does not reach 60 %, so the two-regulator
rule is needed for it to refer the case. -/
theorem two_regulator_rule_needed :
    decide (60 * 2 ≤ 100 * 1) = false ∧ voluntaryRequest 2 1 = true := by decide

/-- Art. 6(10) third subparagraph: no extension in the four-month cases. -/
theorem no_extension_in_four_month_cases (e : Nat) : agreementMonths true e = 4 := rfl

/-- Art. 6(10) third subparagraph: the period is at most twelve months. -/
theorem agreementMonths_le (f : Bool) (e : Nat) : agreementMonths f e ≤ 12 := by
  unfold agreementMonths; split <;> omega

/-- Art. 6(10): an extension never shortens the regulators' period. -/
theorem extension_later (hol : List Date) {r : Date} (hr : r.Valid) {e₁ e₂ : Nat} (h : e₁ ≤ e₂) :
    agreementDeadline hol r false e₁ ≤ agreementDeadline hol r false e₂ := by
  unfold agreementDeadline agreementMonths
  simp only [Bool.false_eq_true, ↓reduceIte]
  apply EuLaw.Banking.EBA.periodEnd_months_mono hol hr (by omega)
  omega

/-- Art. 6(12)(a): last day for ACER's decision, six months from referral to ACER (four months in
the same cases as Art. 6(10)(a)). -/
def acerDeadline (hol : List Date) (referralToAcer : Date) (fourMonthCase : Bool) : Nat :=
  periodEnd hol referralToAcer (.months (if fourMonthCase then 4 else 6))

/-- Art. 6(12)(a): the four-month cases never end later than the ordinary ones. -/
theorem acerDeadline_four_le_six (hol : List Date) {r : Date} (hr : r.Valid) :
    acerDeadline hol r true ≤ acerDeadline hol r false := by
  unfold acerDeadline
  exact EuLaw.Banking.EBA.periodEnd_months_mono hol hr (by decide) (by decide)

/-- Art. 6(6): last day for a regulator to comply with ACER's opinion, four months from receipt. -/
def art6_6Deadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 4)

/-- Art. 6(7): last day for ACER's opinion, three months from receipt of the request. -/
def art6_7Deadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-! ## Art. 5: terms and conditions or methodologies -/

/-- Art. 5(2) to (4): the legal act providing for the terms and conditions or methodologies. -/
inductive TcmSource where
  /-- Art. 5(2)(a) to (c) and 5(3)(a) to (c): legislative acts, network codes and guidelines
  adopted before 4 July 2019 (and revisions), or adopted as implementing acts. -/
  | listed
  /-- Art. 5(4): new network codes and guidelines adopted after 4 July 2019 as delegated acts. -/
  | delegatedAfter2019
  deriving DecidableEq, Repr

/-- Art. 5(2), (3): whose approval the proposal requires. -/
inductive TcmScope where
  /-- All regulatory authorities (Art. 5(2)). -/
  | allRegulators
  /-- All regulatory authorities of the region concerned (Art. 5(3)). -/
  | region
  deriving DecidableEq, Repr

/-- Art. 5(2) to (4): a proposal for terms and conditions or methodologies. -/
structure TcmCase where
  source : TcmSource
  scope : TcmScope
  /-- The Art. 6(10) period expired without unanimous agreement (`deadlocked`). -/
  deadlocked : Bool
  /-- Art. 5(3) second subparagraph: joint referral to ACER under Art. 6(10)(b). -/
  jointReferral : Bool
  /-- Art. 5(3) third subparagraph: the Director or the Board of Regulators requires referral
  (tangible impact beyond the region). -/
  requiredByAcer : Bool
  deriving DecidableEq, Repr

/-- Arts. 5(2) to (4): who approves. -/
inductive Approver where
  | acer
  | regulators
  deriving DecidableEq, Repr

/-- Art. 5(2) to (4): the approving authority. -/
def TcmCase.approver (c : TcmCase) : Approver :=
  match c.source, c.scope with
  | .listed, .allRegulators => .acer
  | .listed, .region =>
      if c.deadlocked || c.jointReferral || c.requiredByAcer then .acer else .regulators
  | .delegatedAfter2019, _ => if c.deadlocked || c.jointReferral then .acer else .regulators

/-- Art. 5(2): all-regulator proposals always go to ACER. -/
theorem art5_2_acer (c : TcmCase) (hs : c.source = .listed) (hc : c.scope = .allRegulators) :
    c.approver = .acer := by
  simp [TcmCase.approver, hs, hc]

/-- Arts. 5(3), 5(4) and 6(10)(a): without agreement in time, ACER approves. -/
theorem tcm_fallback (c : TcmCase) (h : c.deadlocked = true) : c.approver = .acer := by
  obtain ⟨s, sc, a, j, r⟩ := c
  subst h
  cases s <;> cases sc <;> simp [TcmCase.approver]

/-- Arts. 5(3) and 5(4): the regulators approve only without deadlock and without referral. -/
theorem regulators_only_if_agreed (c : TcmCase) (h : c.approver = .regulators) :
    c.deadlocked = false ∧ c.jointReferral = false := by
  obtain ⟨s, sc, a, j, r⟩ := c
  cases s <;> cases sc <;> cases a <;> cases j <;> cases r <;> simp_all [TcmCase.approver]

/-- Art. 5(3) second subparagraph: last day to notify ACER of a regional proposal, one week after
its submission to the regulators. -/
def art5_3NotificationDeadline (hol : List Date) (submitted : Date) : Nat :=
  periodEnd hol submitted (.weeks 1)

/-- Art. 5(6): ACER's approval period is set by the network code or guideline and begins on the
day following referral; last day for a period of `months` months. -/
def art5_6Deadline (hol : List Date) (referred : Date) (months : Nat) : Nat :=
  periodEnd hol referred (.months months)

/-! ## Arts. 16 and 17: legal status and bodies -/

/-- Art. 16(4): the seat of ACER. -/
def seat : String := "Ljubljana, Slovenia"

/-- Art. 17: the bodies of ACER. -/
inductive Body where
  | administrativeBoard
  | boardOfRegulators
  | director
  | boardOfAppeal
  deriving DecidableEq, Repr

/-- Art. 17: the Article setting out the tasks of each body. -/
def Body.tasksArticle : Body → Nat
  | .administrativeBoard => 19
  | .boardOfRegulators => 22
  | .director => 24
  | .boardOfAppeal => 28

/-- Art. 16(3): ACER is represented by its Director. -/
def representative : Body := .director

/-! ## Arts. 18 and 22: votes -/

/-- Arts. 18(5), 19(1)(e), 22(1), 23(7): at least two thirds of `base`. -/
def twoThirds (inFavour base : Nat) : Bool := decide (2 * base ≤ 3 * inFavour)

/-- Arts. 18(5) and 22(1): a vote among the members present. -/
structure Vote where
  /-- Voting members present. -/
  present : Nat
  /-- Members voting in favour (abstentions count against). -/
  inFavour : Nat
  deriving DecidableEq, Repr

/-- Arts. 18(5) and 22(1): a vote with at least one member present, no more in favour than present
and no more present than `members`. -/
def Vote.wellFormed (v : Vote) (members : Nat) : Bool :=
  decide (0 < v.present) && decide (v.inFavour ≤ v.present) && decide (v.present ≤ members)

/-- Art. 21(1)(a): voting members of the Board of Regulators, one per Member State (the
Commission's representative does not vote, Art. 21(1)(b)). -/
def borVotingMembers : Nat := 27

/-- Art. 22(1): the Board of Regulators acts by two thirds of the members present. -/
def borAdopts (v : Vote) : Bool := v.wellFormed borVotingMembers && twoThirds v.inFavour v.present

/-- Art. 18(1): the appointing institutions and the number of members of the Administrative
Board each appoints. -/
def abAppointments : List (String × Nat) := [("Commission", 2), ("Parliament", 2), ("Council", 5)]

/-- Art. 18(1): the Administrative Board has nine members. -/
def abMembers : Nat := 9

/-- Art. 18(1): the appointments add up to nine. -/
theorem abAppointments_sum : (abAppointments.map Prod.snd).sum = abMembers := by decide

/-- Art. 18(5): the Administrative Board decides by two thirds of the members present. -/
def abAdopts (v : Vote) : Bool := v.wellFormed abMembers && twoThirds v.inFavour v.present

/-- Arts. 19(1)(e) and 23(7): two thirds of the members of the Administrative Board (programming
document, removal of the Director). -/
def abAdoptsOfMembers (inFavour : Nat) : Bool := decide (inFavour ≤ abMembers) &&
  twoThirds inFavour abMembers

/-- Art. 18(4): an extraordinary meeting at the request of at least a third of the members. -/
def abMeetingRequested (requesting : Nat) : Bool := decide (abMembers ≤ 3 * requesting)

/-- Helper for Arts. 18(5) and 22(1): more votes in favour never defeat a two-thirds majority. -/
theorem twoThirds_mono {f g b : Nat} (h : f ≤ g) (hf : twoThirds f b = true) :
    twoThirds g b = true := by
  simp only [twoThirds, decide_eq_true_eq] at *
  omega

/-- Arts. 18(5) and 22(1): a two-thirds majority is a strict majority of those counted. -/
theorem twoThirds_majority {f b : Nat} (hb : 0 < b) (h : twoThirds f b = true) : b < 2 * f := by
  simp only [twoThirds, decide_eq_true_eq] at h
  omega

/-- Art. 22(1): with all 27 voting members present, 18 votes are needed. -/
theorem bor_full_house (f : Nat) (hf : f ≤ 27) : borAdopts ⟨27, f⟩ = true ↔ 18 ≤ f := by
  simp [borAdopts, Vote.wellFormed, twoThirds, borVotingMembers]
  omega

/-- Arts. 19(1)(e) and 23(7): two thirds of the members means six of nine. -/
theorem abAdoptsOfMembers_iff (f : Nat) : abAdoptsOfMembers f = true ↔ 6 ≤ f ∧ f ≤ 9 := by
  unfold abAdoptsOfMembers twoThirds abMembers
  by_cases h1 : f ≤ 9 <;> by_cases h2 : 2 * 9 ≤ 3 * f <;> simp [h1, h2] <;> omega

/-- Arts. 18(5), 19(1)(e): a two-thirds majority of all members is also one of those present. -/
theorem ofMembers_implies_present (v : Vote) (hw : v.wellFormed abMembers = true)
    (h : abAdoptsOfMembers v.inFavour = true) : abAdopts v = true := by
  simp only [abAdopts, hw, Bool.true_and]
  simp only [Vote.wellFormed, Bool.and_eq_true] at hw
  simp only [abAdoptsOfMembers, twoThirds, Bool.and_eq_true] at h
  have h1 := of_decide_eq_true hw.1.2
  have h2 := of_decide_eq_true hw.2
  have h3 := of_decide_eq_true h.2
  simp only [abMembers] at h2 h3
  exact decide_eq_true (by omega)

/-- Arts. 18(5) and 19(1)(e), counterexample: four of six members present carry an ordinary
decision but not the programming document. -/
theorem present_not_members : abAdopts ⟨6, 4⟩ = true ∧ abAdoptsOfMembers 4 = false := by decide

/-! ## Terms of office (Arts. 18, 21, 23, 26) -/

/-- Arts. 18(2), 18(3), 21(2), 23(3), 23(4), 26(1): a term of office in months and the number of
renewals allowed (`none`: renewable without limit). -/
structure Term where
  months : Nat
  renewals : Option Nat
  deriving DecidableEq, Repr

/-- Arts. 18(2), 18(3), 21(2), 23(4), 26(1): the longest total time in office, if bounded. -/
def Term.maxMonths (t : Term) : Option Nat := t.renewals.map fun r => t.months * (r + 1)

/-- Art. 18(2): Administrative Board members, four years renewable once (six years for half of
them in the first mandate, not modelled). -/
def abMemberTerm : Term := ⟨48, some 1⟩

/-- Art. 18(3): Chair and Vice-Chair of the Administrative Board, two years renewable once. -/
def abChairTerm : Term := ⟨24, some 1⟩

/-- Art. 21(2): Chair and Vice-Chair of the Board of Regulators, two and a half years, renewable. -/
def borChairTerm : Term := ⟨30, none⟩

/-- Art. 26(1): members of the Board of Appeal, five years renewable once. -/
def boaMemberTerm : Term := ⟨60, some 1⟩

/-- Arts. 18(2), 21(2), 26(1): bounds; the Board of Regulators' Chair has none. -/
theorem term_bounds : abMemberTerm.maxMonths = some 96 ∧ abChairTerm.maxMonths = some 48 ∧
    boaMemberTerm.maxMonths = some 120 ∧ borChairTerm.maxMonths = none := by decide

/-! ## Art. 23: the Director -/

/-- Art. 23(3): the Director's term, in years. -/
def directorTermYears : Nat := 5

/-- Art. 23(4): the longest extension, in years (once only). -/
def maxExtensionYears : Nat := 5

/-- Art. 23(3), (4): a mandate of the Director. -/
structure Mandate where
  start : Date
  /-- Years of the single extension (0: not extended). -/
  extensionYears : Nat
  deriving DecidableEq, Repr

/-- Art. 23(4): the extension is of no more than five years. -/
def Mandate.valid (m : Mandate) : Bool := decide (m.extensionYears ≤ maxExtensionYears)

/-- Art. 23(4): whether the term was extended. -/
def Mandate.extended (m : Mandate) : Bool := decide (0 < m.extensionYears)

/-- Art. 23(3): end of the initial five-year term. -/
def Mandate.initialEnd (m : Mandate) : Date := m.start.addMonths (12 * directorTermYears)

/-- Art. 23(3), (4): end of the term, including any extension. -/
def Mandate.endDate (m : Mandate) : Date :=
  m.start.addMonths (12 * (directorTermYears + m.extensionYears))

/-- Art. 23(3): the Commission's assessment falls in the nine months preceding the end of the
initial term. -/
def Mandate.assessmentInWindow (m : Mandate) (d : Date) : Bool :=
  decide (d < m.initialEnd) && decide (m.initialEnd ≤ d.addMonths 9)

/-- Art. 23(4): a Director whose term was extended may not run again for the post. -/
def Mandate.mayRunAgain (m : Mandate) : Bool := !m.extended

/-- Art. 23(3), (6): the Director is in office on `d`; if the term was not extended, until a
successor is appointed. -/
def Mandate.inOffice (m : Mandate) (successor : Option Date) (d : Date) : Bool :=
  decide (m.start ≤ d) &&
    (decide (d < m.endDate) ||
      (!m.extended && match successor with
        | none => true
        | some s => decide (d < s)))

/-- Art. 23(3), (4): the Director serves at most ten years by term (five plus five). -/
theorem mandate_at_most_ten_years (m : Mandate) (hs : m.start.Valid) (hv : m.valid = true) :
    m.endDate.toDays ≤ (m.start.addMonths 120).toDays := by
  unfold Mandate.endDate
  apply EuLaw.Banking.EBA.addMonths_le_addMonths hs
  have h := of_decide_eq_true hv
  simp only [maxExtensionYears] at h
  simp only [directorTermYears]
  omega

/-- Art. 23(4): an extension never brings the end forward. -/
theorem extension_not_earlier (m : Mandate) (hs : m.start.Valid) :
    m.initialEnd.toDays ≤ m.endDate.toDays := by
  unfold Mandate.initialEnd Mandate.endDate
  apply EuLaw.Banking.EBA.addMonths_le_addMonths hs
  omega

/-- Art. 23(2): a valid appointment: at least three candidates proposed by the Commission, a
favourable opinion of the Board of Regulators and a statement before Parliament's committee. -/
def appointmentValid (candidates : Nat) (borFavourable statementMade : Bool) : Bool :=
  decide (3 ≤ candidates) && borFavourable && statementMade

/-- Art. 23(7): removal needs two thirds of the members of the Administrative Board and a
favourable opinion of the Board of Regulators. -/
def mayRemoveDirector (abInFavour : Nat) (borFavourable : Bool) : Bool :=
  abAdoptsOfMembers abInFavour && borFavourable

/-- Art. 23(7): five members of the Administrative Board cannot remove the Director. -/
theorem removal_needs_six (b : Bool) : mayRemoveDirector 5 b = false := by
  cases b <;> decide

/-! ## Art. 22(6): information of the European Parliament -/

/-- Art. 22(6): the draft agenda reaches Parliament at least two weeks before the meeting. -/
def agendaInTime (informed meeting : Date) : Bool := decide (informed.toDays + 14 ≤ meeting.toDays)

/-- Art. 22(6): the draft minutes are sent within two weeks of the meeting. -/
def minutesInTime (meeting sent : Date) : Bool := decide (sent.toDays ≤ meeting.toDays + 14)

/-! ## Arts. 25 to 29: Board of Appeal and Court of Justice -/

/-- Art. 25(2): members of the Board of Appeal (and as many alternates). -/
def boaMembers : Nat := 6

/-- Art. 25(4): a decision needs at least four of the six members, whoever is present. -/
def boaAdopts (inFavour : Nat) : Bool := decide (4 ≤ inFavour) && decide (inFavour ≤ boaMembers)

/-- Art. 25(4): four of six is a two-thirds majority of the full Board. -/
theorem boa_two_thirds (f : Nat) : boaAdopts f = true ↔ twoThirds f boaMembers = true ∧ f ≤ 6 := by
  unfold boaAdopts twoThirds boaMembers
  by_cases h1 : 4 ≤ f <;> by_cases h2 : f ≤ 6 <;> by_cases h3 : 2 * 6 ≤ 3 * f <;> simp [h1, h2, h3] <;>
    omega

/-- Art. 25(3): last day for the Commission's opinion on the Board of Appeal's draft rules, three
months from receipt of the notification. -/
def rulesOpinionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.months 3)

/-- Art. 27(1): a member's situation in an appeal. -/
structure MemberSituation where
  personalInterest : Bool
  formerRepresentativeOfParty : Bool
  participatedInDecision : Bool
  deriving DecidableEq, Repr

/-- Art. 27(1): the member does not take part. -/
def MemberSituation.excluded (s : MemberSituation) : Bool :=
  s.personalInterest || s.formerRepresentativeOfParty || s.participatedInDecision

/-- Art. 27(2): an objection by a party. -/
structure Objection where
  /-- Based on a ground of Art. 27(1). -/
  listedGround : Bool
  suspectedBias : Bool
  basedOnNationality : Bool
  /-- The party, aware of the reason, took another procedural step first. -/
  priorStepWhileAware : Bool
  deriving DecidableEq, Repr

/-- Art. 27(2): an admissible objection. -/
def Objection.admissible (o : Objection) : Bool :=
  (o.listedGround || o.suspectedBias) && !o.basedOnNationality && !o.priorStepWhileAware

/-- Art. 28(1): an appeal lies against an individual decision of Art. 2(d), by its addressee or a
person directly and individually concerned. -/
def appealable (b : Basis) (addresseeOrConcerned : Bool) : Bool :=
  b.isIndividualDecision && addresseeOrConcerned

/-- Art. 28(2): the appeal period runs from notification or, absent notification, from
publication. -/
def appealStart (notified : Option Date) (published : Date) : Date := notified.getD published

/-- Art. 28(2): last day for filing an appeal, two months. -/
def appealDeadline (hol : List Date) (notified : Option Date) (published : Date) : Nat :=
  periodEnd hol (appealStart notified published) (.months 2)

/-- Art. 28(2): an appeal filed in time. -/
def appealTimely (hol : List Date) (notified : Option Date) (published filed : Date) : Bool :=
  decide (filed.toDays ≤ appealDeadline hol notified published)

/-- Art. 28(2): last day for the Board of Appeal's decision, four months from lodging. -/
def boardDeadline (hol : List Date) (lodged : Date) : Nat :=
  periodEnd hol lodged (.months 4)

/-- Art. 28(3): the contested decision applies unless the Board of Appeal suspends it. -/
def contestedDecisionApplies (boardSuspends : Bool) : Bool := !boardSuspends

/-- Art. 28: an appeal. -/
structure Appeal where
  basis : Basis
  addresseeOrConcerned : Bool
  /-- Art. 28(2): in writing with a statement of grounds. -/
  writtenWithGrounds : Bool
  notified : Option Date
  published : Date
  lodged : Date
  deriving DecidableEq, Repr

/-- Art. 28(1), (2), (4): the appeal is admissible. -/
def Appeal.admissible (hol : List Date) (a : Appeal) : Bool :=
  appealable a.basis a.addresseeOrConcerned && a.writtenWithGrounds &&
    appealTimely hol a.notified a.published a.lodged

/-- Art. 28(4), (5): outcomes of an appeal. -/
inductive Outcome where
  | inadmissible
  | confirmed
  | remitted
  deriving DecidableEq, Repr

/-- Art. 28(4), (5): the Board examines the merits of an admissible appeal and confirms or remits. -/
def Appeal.outcome (hol : List Date) (a : Appeal) (wellFounded : Bool) : Outcome :=
  if !a.admissible hol then .inadmissible else if wellFounded then .remitted else .confirmed

/-- Art. 29: an action for annulment, or for failure to act, is available only after exhausting the
appeal procedure (for decisions open to appeal under Art. 28). -/
def courtActionAvailable (b : Basis) (appealExhausted : Bool) : Bool :=
  !b.isIndividualDecision || appealExhausted

/-- Art. 28(1): only individual decisions can be appealed. -/
theorem appealable_individual (b : Basis) (c : Bool) (h : appealable b c = true) :
    b.isIndividualDecision = true := by
  simp only [appealable, Bool.and_eq_true] at h
  exact h.1

/-- Art. 28(2): an appeal filed within two calendar months of notification is timely. -/
theorem appeal_within_two_months (hol : List Date) (n p f : Date)
    (h : f.toDays ≤ (n.addMonths 2).toDays) : appealTimely hol (some n) p f = true := by
  have := lastDay_le_periodEnd hol n (.months 2)
  simp only [Period.lastDay] at this
  exact decide_eq_true (Nat.le_trans h this)

/-- Art. 28(2): deadlines in order: for an appeal lodged on or after the start of the appeal
period, the Board's decision deadline is never before the appeal deadline. -/
theorem appeal_deadlines_ordered (hol : List Date) (n : Option Date) (p l : Date)
    (hs : (appealStart n p).Valid) (hl : l.Valid) (h : appealStart n p ≤ l) :
    appealDeadline hol n p ≤ boardDeadline hol l := by
  unfold appealDeadline boardDeadline
  exact Nat.le_trans (EuLaw.Banking.EBA.periodEnd_months_mono hol hs (by decide) (by decide))
    (periodEnd_mono hs hl h hol (.months 4))

/-- Art. 28(5): an admissible appeal ends with confirmation or remittal. -/
theorem admissible_decided (hol : List Date) (a : Appeal) (w : Bool)
    (h : a.admissible hol = true) : a.outcome hol w ≠ .inadmissible := by
  cases w <;> simp [Appeal.outcome, h]

/-- Art. 29: a non-appealed individual decision cannot yet be challenged before the Court. -/
theorem court_after_appeal (b : Basis) (h : b.isIndividualDecision = true) :
    courtActionAvailable b false = false := by
  simp [courtActionAvailable, h]

/-! ## Art. 14: procedural safeguards -/

/-- Art. 14(6) to (8): the procedure before an individual decision. -/
structure Procedure where
  /-- Art. 14(6): parties informed of the intended decision. -/
  partiesInformed : Bool
  /-- Art. 14(6): a time limit set for their views. -/
  timeLimitForViews : Bool
  /-- Art. 14(7): reasons stated. -/
  reasonsStated : Bool
  /-- Art. 14(8): remedies indicated. -/
  remediesIndicated : Bool
  deriving DecidableEq, Repr

/-- Art. 14(6) to (8): the safeguards are respected. -/
def Procedure.compliant (p : Procedure) : Bool :=
  p.partiesInformed && p.timeLimitForViews && p.reasonsStated && p.remediesIndicated

/-- Art. 14(4): documents ACER publishes for the meetings of its boards. -/
inductive MeetingDocument where
  | agenda
  | backgroundDocuments
  /-- Published "where appropriate". -/
  | minutes
  deriving DecidableEq, Repr

/-- Art. 14(4): publication is mandatory (minutes only where appropriate). -/
def MeetingDocument.mustPublish (d : MeetingDocument) (appropriate : Bool) : Bool :=
  match d with
  | .minutes => appropriate
  | _ => true

/-! ## Arts. 31 to 33 and 35: budget, fees, accounts -/

/-- Art. 31(1): revenue sources (without prejudice to other resources). -/
inductive Revenue where
  /-- Point (a). -/
  | unionContribution
  /-- Point (b), Art. 32. -/
  | fees
  /-- Point (c): from Member States or regulators, under Art. 19(1)(g). -/
  | voluntaryContribution
  /-- Point (d): under Art. 19(1)(g). -/
  | legacyDonationOrGrant
  deriving DecidableEq, Repr

/-- Art. 19(1)(g): acceptance needs the Commission's agreement (not for the Union contribution
or fees). -/
def Revenue.needsCommissionAgreement : Revenue → Bool
  | .voluntaryContribution | .legacyDonationOrGrant => true
  | _ => false

/-- Art. 31(3), (4): a budget for a financial year (calendar year), amounts in cents. -/
structure Budget where
  year : Nat
  revenue : Nat
  expenditure : Nat
  deriving DecidableEq, Repr

/-- Art. 31(3): revenue and expenditure in balance. -/
def Budget.balanced (b : Budget) : Bool := b.revenue == b.expenditure

/-- Art. 31(4): the financial year coincides with the calendar year. -/
def Budget.covers (b : Budget) (d : Date) : Bool := d.year == b.year

/-- Art. 32(1): who pays fees to ACER. -/
inductive FeePayer where
  | registeredReportingMechanism
  | insideInformationPlatform
  | marketParticipant
  | regulator
  deriving DecidableEq, Repr

/-- Art. 32(1): fees are paid by registered reporting mechanisms and inside information
platforms. -/
def FeePayer.pays : FeePayer → Bool
  | .registeredReportingMechanism | .insideInformationPlatform => true
  | _ => false

/-- Art. 32(2): fees set by the Commission are sufficient to cover the costs, proportionate and
non-discriminatory (the last two as inputs). Amounts in cents. -/
def feesCompliant (fees costs : Nat) (proportionate nonDiscriminatory : Bool) : Bool :=
  decide (costs ≤ fees) && proportionate && nonDiscriminatory

/-- Arts. 20(1), 24(1)(f), 33(4): draft programming document, draft work programme and provisional
draft estimate due by 31 January of year `n`. -/
def januaryDeadline (n : Nat) : Date := ⟨n, 1, 31⟩

/-- Art. 20(1): the programming document is submitted by 31 December of year `n`. -/
def programmingDocumentDue (n : Nat) : Date := ⟨n, 12, 31⟩

/-- Art. 19(1)(k): annual activity report by 1 July of year `n`. -/
def annualReportDue (n : Nat) : Date := ⟨n, 7, 1⟩

/-- Art. 33(11): last day for a branch of the budgetary authority to announce an opinion on a
project, two weeks from receipt of the information. -/
def projectOpinionDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.weeks 2)

/-- Art. 35(1): provisional accounts for year `n` by 1 March of `n + 1`. -/
def provisionalAccountsDue (n : Nat) : Date := ⟨n + 1, 3, 1⟩

/-- Art. 35(2): report on budgetary and financial management by 31 March of `n + 1`. -/
def managementReportDue (n : Nat) : Date := ⟨n + 1, 3, 31⟩

/-- Art. 35(5): final accounts by 1 July of `n + 1`. -/
def finalAccountsDue (n : Nat) : Date := ⟨n + 1, 7, 1⟩

/-- Art. 35(7): the Director's reply to the Court of Auditors by 30 September of `n + 1`. -/
def replyToAuditorsDue (n : Nat) : Date := ⟨n + 1, 9, 30⟩

/-- Art. 35(6): publication of the final accounts by 15 November of `n + 1`. -/
def finalAccountsPublished (n : Nat) : Date := ⟨n + 1, 11, 15⟩

/-- Art. 35(9): discharge before 15 May of `n + 2` (the last day is 14 May). -/
def dischargeLastDay (n : Nat) : Date := ⟨n + 2, 5, 14⟩

/-- Art. 35: the accounts calendar is in chronological order for every year (by `Date.key`, which
orders valid dates like the calendar). -/
theorem accounts_calendar_ordered (n : Nat) :
    (provisionalAccountsDue n).key < (managementReportDue n).key ∧
    (managementReportDue n).key < (finalAccountsDue n).key ∧
    (finalAccountsDue n).key < (replyToAuditorsDue n).key ∧
    (replyToAuditorsDue n).key < (finalAccountsPublished n).key ∧
    (finalAccountsPublished n).key < (dischargeLastDay n).key := by
  simp only [provisionalAccountsDue, managementReportDue, finalAccountsDue, replyToAuditorsDue,
    finalAccountsPublished, dischargeLastDay, Date.key]
  omega

/-! ## Review clauses (Arts. 5(5), 6(3), 6(10), 45) -/

/-- Arts. 5(5) and 6(10) fifth subparagraph: Commission reports by 31 October 2023 and every three
years thereafter (`k`-th report after the first). -/
def threeYearReport (k : Nat) : Date := ⟨2023 + 3 * k, 10, 31⟩

/-- Art. 6(3): report on the independence of regulators by 5 July 2022 and every four years. -/
def independenceReport (k : Nat) : Date := ⟨2022 + 4 * k, 7, 5⟩

/-- Art. 45(1): evaluation of ACER by 5 July 2024 and every five years. -/
def evaluation (k : Nat) : Date := ⟨2024 + 5 * k, 7, 5⟩

/-- Art. 45(4): report on the Regulation by 31 October 2025 and at least every five years (latest
dates). -/
def regulationReport (k : Nat) : Date := ⟨2025 + 5 * k, 10, 31⟩

/-! ## Non-vacuity -/

/-- Arts. 6(10), 22(1), 25(4), 28(1): a deadlocked case goes to ACER, whose decision (adopted
with 18 of 27 votes in the Board of Regulators) can be appealed and decided by four members. -/
theorem nonvacuous :
    ∃ c : CrossBorderCase, c.deadlocked = true ∧ c.acerCompetent = true ∧
      borAdopts ⟨27, 18⟩ = true ∧ appealable .art6_10 true = true ∧ boaAdopts 4 = true :=
  ⟨⟨.legislativeAct, 2, 0, true⟩, rfl, by decide, by decide, by decide, by decide⟩

end EuLaw.Energy.ACER
