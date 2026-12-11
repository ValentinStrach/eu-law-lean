import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Directive 2001/18/EC: deliberate release into the environment of GMOs

Source: Directive 2001/18/EC of the European Parliament and of the Council of 12 March 2001 on
the deliberate release into the environment of genetically modified organisms and repealing
Council Directive 90/220/EEC, OJ L 106, 17.4.2001, p. 1, ELI
<http://data.europa.eu/eli/dir/2001/18/oj>. Version used: the CELLAR consolidated version
02001L0018-20210327, which includes Regulations 1829/2003 and 1830/2003, Directive 2008/27/EC,
Directive (EU) 2015/412 (cultivation opt-out, Arts. 26a(1a), 26b and 26c), Commission Directive
(EU) 2018/350 (Annex II), Regulation (EU) 2019/1243 (delegated acts, Art. 29a) and Regulation
(EU) 2019/1381 (transparency: Arts. 6(2a), 13(2a), 25 and 28(4)). CELLAR records no later
amending act (checked 11 December 2026).

Regulation (EU) 2026/1388 on plants obtained by certain new genomic techniques (NGT), OJ L,
2026/1388, 26.6.2026, ELI <http://data.europa.eu/eli/reg/2026/1388/oj>, entered into force on
16 July 2026 but applies from 17 July 2028 (its Art. 38, Arts. 29 to 31 apart). Its Art. 5(1)
disapplies the Union GMO rules to category 1 NGT plants that meet its Art. 4(a). Only that
exclusion and its date are modelled here (`ngtCategory1Excluded`); on 11 December 2026 it has
no effect.

## Checked figures and rules
* Art. 2(2): a GMO is an organism, other than a human being, whose genetic material has been
  altered in a way that does not occur naturally; Annex I A Part 1 techniques (inter alia)
  result in genetic modification, Annex I A Part 2 techniques do not, provided no recombinant
  nucleic acid molecules or GMOs are used. C-528/16 (Confédération paysanne, 25 July 2018),
  point 1 of the operative part: organisms obtained by mutagenesis are GMOs.
* Art. 3(1), Annex I B: the Directive does not apply to organisms obtained by (1) mutagenesis or
  (2) fusion of plant cells of organisms that can exchange genetic material through traditional
  breeding, without recombinant nucleic acid molecules or other GMOs. C-528/16, point 1: only
  mutagenesis techniques conventionally used in a number of applications with a long safety
  record are excluded. C-688/21 (7 February 2023): a technique based on the same processes of
  modification by the mutagenic agent as such a conventional technique, but differing in other
  characteristics, is excluded from the exemption only where those characteristics are shown to
  lead to modifications differing by nature or rate; the effects inherent in in vitro culture do
  not as such justify the exclusion. Art. 3(2): carriage is outside the Directive.
* Art. 6(5): the competent authority responds in writing within 90 days of receipt. Art. 6(6):
  periods awaiting information requested from the notifier, and of a public inquiry or
  consultation under Art. 9, are not counted, the consultation prolonging the period by at most
  30 days. Art. 6(8): release only with written consent. Art. 11(1) and (2): summary to the
  Commission within 30 days of receipt; Commission forwards within 30 days; observations of
  other Member States within 30 days.
* Art. 13(2)(d): proposed consent period not over ten years. Art. 14(2) and (4): assessment
  report within 90 days of receipt, periods awaiting information not counted; an unfavourable
  report goes to the Commission no earlier than 15 days after it is sent to the notifier and no
  later than 105 days after receipt.
* Art. 15(1): requests, comments and reasoned objections within 60 days of circulation of the
  assessment report; agreement within 105 days of circulation; waiting for information is not
  counted in the final 45 days. Art. 15(2): unfavourable report means rejection. Art. 15(3):
  consent where no reasoned objection within 60 days or issues resolved within 105 days,
  transmitted and notified within 30 days. Art. 15(4): consent for at most ten years from issue;
  for seeds only, the first consent ends at the latest ten years after the first inclusion of a
  variety in a national catalogue; for forest reproductive material, ten years after the first
  inclusion of basic material in a national register.
* Art. 17: renewal notification at the latest nine months before expiry (17(2)); objections
  within 60 days (17(4)); agreement within 75 days (17(7)); validity as a general rule at most
  ten years, limited or extended for specific reasons (17(6)); marketing may continue until the
  final decision (17(9)).
* Art. 18(1): decision within 120 days under Art. 30(2); periods awaiting information or the
  Scientific Committee opinion (at most 90 days) and the Council's time not counted.
* Art. 20(3): after consent, assessment report on new information within 60 days, objections
  within 60 days of circulation, agreement within 75 days.
* Art. 21(3): no labelling for products intended for direct processing with adventitious or
  technically unavoidable traces of authorised GMOs not above 0.9 % (or a lower threshold).
  Regulation (EC) No 1829/2003 is cited by the Directive (Arts. 12a and 26b) only; its own food
  and feed labelling threshold is not modelled.
* Art. 22: free circulation, without prejudice to Art. 23. Art. 23(1): a Member State with
  detailed grounds based on new or additional information or a reassessment may provisionally
  restrict or prohibit a GMO that has received consent; Art. 23(2): decision within 60 days,
  periods awaiting information or the Scientific Committee opinion (at most 60 days) and the
  Council's time not counted.
* Art. 24(1): public comments to the Commission within 30 days.
* Art. 26b(1): a demand to adjust the geographical scope reaches the Commission at the latest 45
  days from circulation of the assessment report; Art. 26b(2): the notifier adjusts or confirms
  within 30 days, failing confirmation the adjustment applies; a late demand extends the Art. 15
  timelines by a single 15-day period whatever the number of demands. Art. 26b(3): otherwise a
  Member State may restrict or prohibit cultivation on compelling grounds such as (a) to (g),
  (g) public policy never alone, in conformity with Union law, reasoned, proportional,
  non-discriminatory and never in conflict with the risk assessment. Art. 26b(4): 75-day
  standstill after communication of the draft. Art. 26b(8): no effect on free circulation.
* Arts. 34, 36 and 37: transposition and repeal of Directive 90/220/EEC on 17 October 2002;
  entry into force on publication, 17 April 2001.

## Assumptions
* Day periods are computed under Regulation 1182/71 (`Reg1182_71.periodEnd`), the holiday list
  being an input; the days not counted are added to the period. The clock-stop inputs are
  disjoint periods given in days.
* Art. 6(6)(b) is read as a cap on the extension (consultation days beyond 30 count), not as a
  duty to finish the consultation within 30 days.
* Art. 15(1): the waiting days entered are those falling in the final 45 days (days 61 to 105);
  waiting during the first 60 days does not stop the clock.
* Art. 15(4) second and third subparagraphs are read as replacing the start of the ten years for
  seeds and forest reproductive material (the consent precedes the catalogue entry). The other
  reading, an additional cap, is `firstConsentLatestEndCumulative`; under it no first consent
  lasts more than ten years from issue (`cumulative_le_tenYears`).
* Art. 26b(2) fourth subparagraph: the 15-day extension is applied to the 30-day period of
  Art. 15(3) for issuing the written consent.
* Art. 26b(3): the list of grounds is open ("such as"), hence `otherCompelling`; the qualitative
  conditions (reasoned, proportional and so on) are Boolean inputs.
* Art. 26b(4): measures may be adopted on the day after the 75-day period ends under
  Regulation 1182/71.
* Mutagenesis status after C-528/16 and C-688/21 is described by three Boolean inputs; whether a
  technique has "a long safety record" is a question of fact.
* Art. 15(3): the 30 days for the written consent run from the end of the 60-day period without
  objection or from the resolution of the outstanding issues (input `trigger`).
* Art. 15(4) and 17(6): ten years "starting from" a date end on the same calendar date ten years
  later (Regulation 1182/71, Art. 3(2)(c)); no working-day extension, as the end of validity is
  not a time limit for an act.
-/

namespace EuLaw.Environment.GMO

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-! ## Arts. 2 and 3, Annexes I A and I B: scope -/

/-- Annex I B(1), Art. 3(1), C-528/16 and C-688/21: facts about a mutagenesis technique. -/
structure Mutagenesis where
  /-- C-528/16, point 1: conventionally used in a number of applications, long safety record. -/
  conventionalLongSafetyRecord : Bool
  /-- C-688/21: based on the same processes of modification by the mutagenic agent as such a
      conventional technique (for example its in vitro application). -/
  sameProcessAsConventional : Bool := false
  /-- C-688/21: it is established that its other characteristics lead to modifications differing
      by nature or rate (effects inherent in in vitro culture do not count). -/
  differentModificationsEstablished : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1) with Annex I B(1), as interpreted in C-528/16 (point 1) and C-688/21: whether
    organisms obtained by the mutagenesis technique benefit from the exclusion. -/
def Mutagenesis.exempt (m : Mutagenesis) : Bool :=
  m.conventionalLongSafetyRecord ||
    (m.sameProcessAsConventional && !m.differentModificationsEstablished)

/-- Art. 2(2) with Annex I A Parts 1 and 2 and Annex I B: techniques. -/
inductive Technique where
  /-- Annex I A Part 1(1): recombinant nucleic acid techniques. -/
  | recombinantNucleicAcid
  /-- Annex I A Part 1(2): direct introduction of heritable material prepared outside. -/
  | directIntroduction
  /-- Annex I A Part 1(3): cell fusion or hybridisation by methods not occurring naturally. -/
  | cellFusionUnnatural
  /-- Annex I A Part 1 ("inter alia"): another alteration not occurring naturally. -/
  | otherUnnatural
  /-- Annex I A Part 2(1): in vitro fertilisation. -/
  | inVitroFertilisation
  /-- Annex I A Part 2(2): conjugation, transduction, transformation. -/
  | naturalProcess
  /-- Annex I A Part 2(3): polyploidy induction. -/
  | polyploidyInduction
  /-- Annex I B(1): mutagenesis. -/
  | mutagenesis (m : Mutagenesis)
  /-- Annex I B(2): fusion of plant cells of organisms that can exchange genetic material
      through traditional breeding. -/
  | plantCellFusionCrossable
  deriving DecidableEq, Repr

/-- Art. 2(2)(a), Annex I A Part 1 and Annex I B: the technique is genetic modification
    (C-528/16, point 1, for mutagenesis). -/
def Technique.isGeneticModification : Technique → Bool
  | .recombinantNucleicAcid | .directIntroduction | .cellFusionUnnatural | .otherUnnatural => true
  | .mutagenesis _ | .plantCellFusionCrossable => true
  | .inVitroFertilisation | .naturalProcess | .polyploidyInduction => false

/-- Art. 2(2)(b), Annex I A Part 2: techniques not considered to result in genetic
    modification. -/
def Technique.isPartTwo : Technique → Bool
  | .inVitroFertilisation | .naturalProcess | .polyploidyInduction => true
  | _ => false

/-- Art. 3(1), Annex I B: the technique yields organisms excluded from the Directive. -/
def Technique.annexIBExempt : Technique → Bool
  | .mutagenesis m => m.exempt
  | .plantCellFusionCrossable => true
  | _ => false

/-- Art. 2(1) and (2): an organism and how it was obtained. -/
structure Organism where
  /-- Art. 2(2): human beings are never GMOs. -/
  human : Bool := false
  /-- Techniques applied in its development. -/
  techniques : List Technique
  /-- Annex I A Part 2 and Annex I B proviso: use of recombinant nucleic acid molecules or of
      GMOs other than those obtained by Annex I B techniques. -/
  usesRecombinantOrOtherGMO : Bool := false
  deriving Repr

/-- Art. 2(2): genetically modified organism. -/
def Organism.isGMO (o : Organism) : Bool :=
  !o.human && (o.techniques.any Technique.isGeneticModification || o.usesRecombinantOrOtherGMO)

/-- Art. 3(1), Annex I B: the organism is excluded from the Directive. At least one Annex I B
    technique, every technique exempt or of Annex I A Part 2, and no recombinant molecules or
    other GMOs. -/
def Organism.annexIBExcluded (o : Organism) : Bool :=
  o.techniques.any Technique.annexIBExempt &&
    o.techniques.all (fun t => t.annexIBExempt || t.isPartTwo) && !o.usesRecombinantOrOtherGMO

/-- Arts. 2(2) and 3(1): the organism is a GMO within the Directive. -/
def Organism.inScope (o : Organism) : Bool := o.isGMO && !o.annexIBExcluded

/-- Arts. 1 and 3(2): the operations concerned. -/
inductive Operation where
  /-- Part B, Art. 2(3): deliberate release for any other purpose than placing on the market. -/
  | release
  /-- Part C, Art. 2(4): placing on the market. -/
  | placingOnMarket
  /-- Art. 3(2): carriage by rail, road, inland waterway, sea or air. -/
  | carriage
  deriving DecidableEq, Repr

/-- Art. 3(1) and (2): the Directive applies to the operation on the organism. -/
def applies (o : Organism) (op : Operation) : Bool := op != .carriage && o.inScope

/-! ## Regulation (EU) 2026/1388: category 1 NGT plants -/

/-- Art. 38 of Regulation (EU) 2026/1388 (cited, not an amendment of Directive 2001/18/EC):
    date of application, 17 July 2028. -/
def ngtApplicationDate : Date := ⟨2028, 7, 17⟩

/-- Arts. 3(13), 4(a) and 5(1) of Regulation (EU) 2026/1388: an NGT plant's status. -/
structure NGTStatus where
  /-- Art. 3(13): category 1 NGT plant. -/
  category1 : Bool
  /-- Art. 4(a): declaration under Art. 6 or 7, or progeny of such a plant. -/
  declaredOrProgeny : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1) of Regulation (EU) 2026/1388 with its Art. 38: from 17 July 2028 the Union GMO
    rules, Directive 2001/18/EC included, do not apply to declared category 1 NGT plants. -/
def ngtCategory1Excluded (d : Date) (s : NGTStatus) : Bool :=
  decide (ngtApplicationDate ≤ d) && s.category1 && s.declaredOrProgeny

/-- Art. 3(1) of the Directive and Art. 5(1) of Regulation (EU) 2026/1388: the Directive
    governs the organism on date `d`. -/
def governedOn (d : Date) (o : Organism) (s : NGTStatus) : Bool :=
  o.inScope && !ngtCategory1Excluded d s

/-! ## Helper on Regulation 1182/71 -/

/-- Helper for Arts. 6, 11, 14 and 15: a longer day period never ends earlier. -/
theorem periodEnd_days_le (hol : List Date) (e : Date) {a b : Nat} (ha : 2 ≤ a) (hab : a ≤ b) :
    periodEnd hol e (.days a) ≤ periodEnd hol e (.days b) := by
  have hb : 2 ≤ b := Nat.le_trans ha hab
  have hm := nextWorkingDay_mono hol (show e.toDays + a ≤ e.toDays + b by omega)
  unfold periodEnd
  simp [Period.twoDaysOrMore, Period.lastDay, ha, hb] <;> omega

/-! ## Part B: Arts. 6 and 11 -/

/-- Art. 6(5) and (6): a Part B notification. -/
structure PartBFile where
  /-- Art. 6(5): date of receipt. -/
  receipt : Date
  /-- Art. 6(6)(a): days awaiting further information requested from the notifier. -/
  awaitingInfoDays : Nat := 0
  /-- Art. 6(6)(b): days of a public inquiry or consultation under Art. 9. -/
  consultationDays : Nat := 0
  deriving Repr

/-- Art. 6(6): days not counted in the 90-day period; the consultation counts for at most 30. -/
def PartBFile.stoppedDays (f : PartBFile) : Nat := f.awaitingInfoDays + min f.consultationDays 30

/-- Art. 6(5) and (6): last day for the written response of the competent authority. -/
def PartBFile.responseDeadline (hol : List Date) (f : PartBFile) : Nat :=
  periodEnd hol f.receipt (.days (90 + f.stoppedDays))

/-- Art. 11(1): last day for sending the summary of the notification to the Commission. -/
def PartBFile.summaryDeadline (hol : List Date) (f : PartBFile) : Nat :=
  periodEnd hol f.receipt (.days 30)

/-- Art. 11(2): last day for the Commission to forward a summary received on `received`, and for
    the other Member States to observe on a summary forwarded on that date. -/
def thirtyDaysFrom (hol : List Date) (received : Date) : Nat := periodEnd hol received (.days 30)

/-- Art. 6(5)(a) and (b): the two possible responses. -/
inductive PartBResponse where
  /-- Art. 6(5)(a): compliant, the release may proceed. -/
  | releaseMayProceed
  /-- Art. 6(5)(b): the notification is rejected. -/
  | rejected
  deriving DecidableEq, Repr

/-- Art. 6(8): the notifier may release only with written consent and within its conditions. -/
def mayRelease (response : Option PartBResponse) (conditionsMet : Bool) : Bool :=
  response == some .releaseMayProceed && conditionsMet

/-- Art. 6(6)(b): the consultation prolongs the period by at most 30 days. -/
theorem consultation_extension_le_30 (f : PartBFile) :
    f.stoppedDays ≤ ({ f with consultationDays := 0 } : PartBFile).stoppedDays + 30 := by
  simp only [PartBFile.stoppedDays]
  omega

/-- Art. 6(5): the response deadline is never earlier than 90 days after receipt. -/
theorem response_after_90 (hol : List Date) (f : PartBFile) :
    f.receipt.toDays + 90 ≤ f.responseDeadline hol := by
  have := days_le_periodEnd hol f.receipt (90 + f.stoppedDays)
  unfold PartBFile.responseDeadline
  omega

/-- Arts. 6(6) and 6(5): waiting for information only postpones the response deadline. -/
theorem response_mono_awaiting (hol : List Date) (f : PartBFile) (k : Nat) :
    f.responseDeadline hol ≤
      ({ f with awaitingInfoDays := f.awaitingInfoDays + k } : PartBFile).responseDeadline hol := by
  unfold PartBFile.responseDeadline
  apply periodEnd_days_le hol f.receipt (by omega)
  simp only [PartBFile.stoppedDays]
  omega

/-- Arts. 11(1) and 6(5): the summary to the Commission is due no later than the response. -/
theorem summary_before_response (hol : List Date) (f : PartBFile) :
    f.summaryDeadline hol ≤ f.responseDeadline hol :=
  periodEnd_days_le hol f.receipt (by omega) (by omega)

/-- Art. 6(8): a rejected notification never allows the release. -/
theorem rejected_no_release (c : Bool) : mayRelease (some .rejected) c = false := by
  cases c <;> rfl

/-! ## Part C: Arts. 13 to 18 -/

/-- Art. 13(2)(d): the proposed consent period, in months, does not exceed ten years. -/
def proposedPeriodOk (months : Nat) : Bool := months ≤ 120

/-- Art. 14(2) and (4): last day for the assessment report. -/
def assessmentReportDeadline (hol : List Date) (receipt : Date) (awaitingInfo : Nat) : Nat :=
  periodEnd hol receipt (.days (90 + awaitingInfo))

/-- Art. 14(2) second subparagraph: an unfavourable report is sent to the Commission no earlier
    than 15 days after it is sent to the notifier and no later than 105 days after receipt. -/
def unfavourableReportTimely (hol : List Date) (receipt toNotifier toCommission : Date) : Bool :=
  decide (toNotifier.toDays + 15 ≤ toCommission.toDays) &&
    decide (toCommission.toDays ≤ periodEnd hol receipt (.days 105))

/-- Art. 15(1): last day for requests, comments and reasoned objections. -/
def objectionDeadline (hol : List Date) (circulated : Date) : Nat :=
  periodEnd hol circulated (.days 60)

/-- Art. 15(1): last day for agreement, the waiting days in the final 45 days not counted. -/
def agreementDeadline (hol : List Date) (circulated : Date) (awaitingInFinal45 : Nat) : Nat :=
  periodEnd hol circulated (.days (105 + awaitingInFinal45))

/-- Art. 15(3) with Art. 26b(2) fourth subparagraph: last day for the written consent, counted
    from the trigger (end of the 60-day period or resolution), extended once by 15 days if any
    Member State made a late geographical demand. -/
def consentIssueDeadline (hol : List Date) (trigger : Date) (lateDemands : Nat) : Nat :=
  periodEnd hol trigger (.days (30 + if lateDemands = 0 then 0 else 15))

/-- Arts. 14(3), 15 and 18: the facts deciding a Part C notification. -/
structure PartCCase where
  /-- Art. 14(3)(a): the assessment report favours placing on the market. -/
  reportFavourable : Bool
  /-- Art. 15(1) and (3): a reasoned objection was made within 60 days. -/
  objection : Bool := false
  /-- Art. 15(1) and (3): outstanding issues resolved within 105 days. -/
  resolved : Bool := false
  deriving DecidableEq, Repr

/-- Arts. 15 and 18: the outcomes of the Part C procedure. -/
inductive PartCOutcome where
  /-- Art. 15(2): rejection. -/
  | rejected
  /-- Art. 15(3): written consent by the competent authority. -/
  | consent
  /-- Art. 18(1): Union decision under the committee procedure of Art. 30(2). -/
  | committee
  deriving DecidableEq, Repr

/-- Arts. 15(2), 15(3) and 18(1): the next step of the Part C procedure. -/
def PartCCase.outcome (c : PartCCase) : PartCOutcome :=
  if !c.reportFavourable then .rejected
  else if !c.objection || c.resolved then .consent
  else .committee

/-- Art. 18(1): last day for the committee decision; periods awaiting information, the
    Scientific Committee opinion (at most 90 days) and the Council not counted. -/
def committeeDeadline (hol : List Date) (start : Date) (awaitingInfo sciCommittee council : Nat) :
    Nat :=
  periodEnd hol start (.days (120 + awaitingInfo + min sciCommittee 90 + council))

/-- Art. 15(1) and (3): the objection period ends before the agreement period. -/
theorem objection_before_agreement (hol : List Date) (c : Date) (w : Nat) :
    objectionDeadline hol c ≤ agreementDeadline hol c w :=
  periodEnd_days_le hol c (by omega) (by omega)

/-- Art. 15(1): the agreement period is never shorter than 105 days. -/
theorem agreement_after_105 (hol : List Date) (c : Date) (w : Nat) :
    c.toDays + 105 ≤ agreementDeadline hol c w := by
  have := days_le_periodEnd hol c (105 + w)
  unfold agreementDeadline
  omega

/-- Art. 26b(2) fourth subparagraph: a single 15-day extension regardless of the number of
    late demands. -/
theorem late_demands_single_extension (hol : List Date) (t : Date) {n : Nat} (h : 0 < n) :
    consentIssueDeadline hol t n = consentIssueDeadline hol t 1 := by
  unfold consentIssueDeadline
  have : n ≠ 0 := by omega
  simp [this]

/-- Art. 15(2): an unfavourable report always means rejection. -/
theorem unfavourable_rejected (c : PartCCase) (h : c.reportFavourable = false) :
    c.outcome = .rejected := by
  simp [PartCCase.outcome, h]

/-- Arts. 15(3) and 18: the committee is seized only on a maintained, unresolved objection. -/
theorem committee_iff (c : PartCCase) :
    c.outcome = .committee ↔
      (c.reportFavourable = true ∧ c.objection = true ∧ c.resolved = false) := by
  cases c with
  | mk r o s => cases r <;> cases o <;> cases s <;> decide

/-- Art. 18(1): the Scientific Committee extends the 120 days by at most 90. -/
theorem committee_sci_cap (hol : List Date) (s : Date) (a k c : Nat) :
    committeeDeadline hol s a k c ≤ committeeDeadline hol s a 90 c := by
  unfold committeeDeadline
  apply periodEnd_days_le hol s (by omega)
  omega

/-! ## Art. 15(4): duration of the first consent -/

/-- Art. 15(4): the last day of ten years starting on `d` (Regulation 1182/71, Art. 3(2)(c)). -/
def tenYears (d : Date) : Nat := (Period.years 10).lastDay d

/-- Art. 15(4): the kind of first consent. -/
inductive ConsentKind where
  /-- Art. 15(4) first subparagraph: general case. -/
  | general
  /-- Art. 15(4) second subparagraph: seeds only; first inclusion of a variety in an official
      national catalogue under Directives 70/457/EEC and 70/458/EEC. -/
  | seedsOnly (firstCatalogueInclusion : Date)
  /-- Art. 15(4) third subparagraph: forest reproductive material; first inclusion of basic
      material in an official national register under Directive 1999/105/EC. -/
  | forestMaterial (firstRegisterInclusion : Date)
  deriving DecidableEq, Repr

/-- Art. 15(4): latest end of a first consent issued on `issued` (reading of the Assumptions:
    the special subparagraphs replace the start of the ten years). -/
def firstConsentLatestEnd (issued : Date) : ConsentKind → Nat
  | .general => tenYears issued
  | .seedsOnly d => tenYears d
  | .forestMaterial d => tenYears d

/-- Art. 15(4), other reading: the special subparagraphs add a cap to the ten years from issue. -/
def firstConsentLatestEndCumulative (issued : Date) : ConsentKind → Nat
  | .general => tenYears issued
  | .seedsOnly d => min (tenYears issued) (tenYears d)
  | .forestMaterial d => min (tenYears issued) (tenYears d)

/-- Art. 15(4): a first consent issued on `issued` and expiring on `expiry` is lawful. -/
def firstConsentValid (issued : Date) (k : ConsentKind) (expiry : Date) : Bool :=
  decide (issued ≤ expiry) && decide (expiry.toDays ≤ firstConsentLatestEnd issued k)

/-- Art. 15(4) first subparagraph: a general first consent never exceeds ten years from issue. -/
theorem general_consent_le_ten_years (issued expiry : Date)
    (h : firstConsentValid issued .general expiry = true) : expiry.toDays ≤ tenYears issued := by
  simp only [firstConsentValid, firstConsentLatestEnd, Bool.and_eq_true, decide_eq_true_eq] at h
  exact of_decide_eq_true h.2

/-- Art. 15(4) second and third subparagraphs: a first consent never exceeds ten years from its
    reference date (issue, catalogue or register inclusion). -/
theorem first_consent_le_ten_years_reference (issued expiry : Date) (k : ConsentKind)
    (h : firstConsentValid issued k expiry = true) :
    expiry.toDays ≤ tenYears (match k with
      | .general => issued | .seedsOnly d => d | .forestMaterial d => d) := by
  simp only [firstConsentValid, Bool.and_eq_true, decide_eq_true_eq] at h
  cases k <;> exact h.2

/-- Art. 15(4), other reading: no first consent exceeds ten years from issue. -/
theorem cumulative_le_tenYears (issued : Date) (k : ConsentKind) :
    firstConsentLatestEndCumulative issued k ≤ tenYears issued := by
  cases k <;> simp [firstConsentLatestEndCumulative] <;> omega

/-! ## Art. 17: renewal -/

/-- Art. 17(2): the renewal notification is submitted at the latest nine months before expiry. -/
def renewalNotificationTimely (submitted expiry : Date) : Bool :=
  decide (submitted.addMonths 9 ≤ expiry)

/-- Art. 17(6): validity of a renewed consent; at most ten years as a general rule, unless
    specific reasons justify an extension. -/
def renewalValidityOk (renewed expiry : Date) (specificReasons : Bool) : Bool :=
  decide (renewed ≤ expiry) && (specificReasons || decide (expiry.toDays ≤ tenYears renewed))

/-- Art. 17(7): last day for agreement, 75 days from circulation of the assessment report (the
    60-day objection period of Art. 17(4) is `objectionDeadline`). -/
def renewalAgreementDeadline (hol : List Date) (circulated : Date) : Nat :=
  periodEnd hol circulated (.days 75)

/-- Art. 17(9): after a renewal notification, marketing continues until the final decision. -/
def mayContinueMarketing (renewalNotified finalDecisionTaken : Bool) : Bool :=
  renewalNotified && !finalDecisionTaken

/-- Arts. 17(4) and 17(7): objections close before the 75-day agreement period. -/
theorem renewal_objection_before_agreement (hol : List Date) (c : Date) :
    objectionDeadline hol c ≤ renewalAgreementDeadline hol c :=
  periodEnd_days_le hol c (by omega) (by omega)

/-! ## Art. 20: monitoring and new information -/

/-- Art. 20(3) second subparagraph: last day for the assessment report on new information
    received after consent. -/
def newInfoReportDeadline (hol : List Date) (received : Date) : Nat :=
  periodEnd hol received (.days 60)

/-- Art. 20(3) fourth subparagraph: last day for agreement on the new information. -/
def newInfoAgreementDeadline (hol : List Date) (circulated : Date) : Nat :=
  periodEnd hol circulated (.days 75)

/-- Arts. 19(3)(f) and 20(1): monitoring and reporting comply with the consent. -/
def monitoringCompliant (reportsSubmitted asInConsent : Bool) : Bool :=
  reportsSubmitted && asInConsent

/-! ## Art. 21: labelling -/

/-- Art. 21(3): the 0.9 % threshold, in basis points. -/
def traceThresholdBp : Nat := 90

/-- Art. 21(3): labelling under Art. 21(1) not required for products intended for direct
    processing with adventitious or technically unavoidable traces of authorised GMOs not above
    the threshold (`thresholdBp`, at most 0.9 %). -/
def labellingExempt (directProcessing adventitious : Bool) (traceBp thresholdBp : Nat) : Bool :=
  directProcessing && adventitious && decide (thresholdBp ≤ traceThresholdBp) &&
    decide (traceBp ≤ thresholdBp)

/-- Art. 21(3): traces above 0.9 % always require labelling. -/
theorem above_threshold_labelled (d a : Bool) (t thr : Nat) (h : traceThresholdBp < t) :
    labellingExempt d a t thr = false := by
  unfold labellingExempt traceThresholdBp at *
  cases d <;> cases a <;> simp <;> omega

/-! ## Arts. 22 and 23: free circulation and safeguard clause -/

/-- Art. 23(1): conditions for a provisional restriction or prohibition. -/
structure SafeguardGrounds where
  /-- Art. 23(1): new or additional information since the consent, or reassessment on the
      basis of new or additional scientific knowledge. -/
  newInfoOrReassessment : Bool
  /-- Art. 23(1): detailed grounds for considering that the GMO is a risk. -/
  detailedGrounds : Bool
  /-- Art. 23(1): the GMO was properly notified and received written consent. -/
  consented : Bool
  deriving DecidableEq, Repr

/-- Art. 23(1): the Member State may provisionally restrict or prohibit use or sale. -/
def SafeguardGrounds.mayInvoke (g : SafeguardGrounds) : Bool :=
  g.newInfoOrReassessment && g.detailedGrounds && g.consented

/-- Art. 23(2): last day for the decision on the national measure; periods awaiting information
    or the Scientific Committee opinion (at most 60 days) and the Council not counted. -/
def safeguardDecisionDeadline (hol : List Date) (received : Date)
    (awaitingInfo sciCommittee council : Nat) : Nat :=
  periodEnd hol received (.days (60 + awaitingInfo + min sciCommittee 60 + council))

/-- Arts. 22, 23 and 26b(8): kinds of national restriction. -/
inductive Restriction where
  /-- Art. 22: restriction of placing on the market, use or sale. -/
  | marketing
  /-- Art. 26b(3): restriction of cultivation. -/
  | cultivation
  deriving DecidableEq, Repr

/-- Arts. 22, 23 and 26b(8): a national restriction of a compliant GMO is allowed only under the
    safeguard clause or, for cultivation, a valid opt-out measure. -/
def restrictionAllowed (r : Restriction) (safeguard optOut : Bool) : Bool :=
  match r with
  | .marketing => safeguard
  | .cultivation => safeguard || optOut

/-- Arts. 22 and 26b(8): an opt-out never justifies restricting free circulation. -/
theorem optOut_not_marketing (o : Bool) : restrictionAllowed .marketing false o = false := rfl

/-! ## Art. 24: public comments -/

/-- Art. 24(1): last day for public comments on a summary or assessment report. -/
def publicCommentDeadline (hol : List Date) (madeAvailable : Date) : Nat :=
  periodEnd hol madeAvailable (.days 30)

/-! ## Art. 26b: cultivation opt-out -/

/-- Art. 26b(1): last day for a demand to adjust the geographical scope. -/
def geoDemandDeadline (hol : List Date) (circulated : Date) : Nat :=
  periodEnd hol circulated (.days 45)

/-- Art. 26b(1): the demand is timely. -/
def geoDemandTimely (hol : List Date) (circulated demand : Date) : Bool :=
  decide (demand.toDays ≤ geoDemandDeadline hol circulated)

/-- Art. 26b(2): last day for the notifier to adjust or confirm the scope. -/
def notifierReplyDeadline (hol : List Date) (presented : Date) : Nat :=
  periodEnd hol presented (.days 30)

/-- Art. 26b(2) second subparagraph: the scope is adjusted where a demand was made and the
    notifier did not confirm its initial scope. -/
def scopeAdjusted (demanded confirmed : Bool) : Bool := demanded && !confirmed

/-- Art. 26b(3) first subparagraph: opening condition for national measures. -/
def measuresOpen (demanded confirmed : Bool) : Bool := !demanded || confirmed

/-- Art. 26b(3)(a) to (g): grounds for restricting or prohibiting cultivation. -/
inductive Ground where
  /-- Art. 26b(3)(a). -/
  | environmentalPolicy
  /-- Art. 26b(3)(b). -/
  | townCountryPlanning
  /-- Art. 26b(3)(c). -/
  | landUse
  /-- Art. 26b(3)(d). -/
  | socioeconomic
  /-- Art. 26b(3)(e). -/
  | avoidGMOPresence
  /-- Art. 26b(3)(f). -/
  | agriculturalPolicy
  /-- Art. 26b(3)(g): never alone. -/
  | publicPolicy
  /-- Art. 26b(3): another compelling ground ("such as"). -/
  | otherCompelling
  deriving DecidableEq, Repr

/-- Art. 26b(3) second subparagraph: grounds alone or combined, public policy never alone. -/
def groundsAdmissible (gs : List Ground) : Bool := gs.any (· != .publicPolicy)

/-- Art. 26b(3) and (4): a draft national cultivation measure. -/
structure OptOutMeasure where
  /-- Art. 26b(1): a Member State demanded an adjustment of the geographical scope. -/
  demanded : Bool := false
  /-- Art. 26b(2): the notifier confirmed its initial scope. -/
  confirmed : Bool := false
  /-- Art. 26b(3): grounds invoked. -/
  grounds : List Ground
  /-- Art. 26b(3): conformity with Union law, reasoned, proportional, non-discriminatory. -/
  lawfulReasonedProportionate : Bool := true
  /-- Art. 26b(3) second subparagraph: conflict with the environmental risk assessment. -/
  conflictsWithRiskAssessment : Bool := false
  /-- Art. 26b(4): date of communication of the draft to the Commission. -/
  communicated : Date
  /-- Art. 26b(4): date of adoption. -/
  adopted : Date
  deriving Repr

/-- Art. 26b(4): last day of the 75-day standstill. -/
def OptOutMeasure.standstillEnd (hol : List Date) (m : OptOutMeasure) : Nat :=
  periodEnd hol m.communicated (.days 75)

/-- Art. 26b(3) and (4): the measure may be adopted on its adoption date. -/
def OptOutMeasure.valid (hol : List Date) (m : OptOutMeasure) : Bool :=
  measuresOpen m.demanded m.confirmed && groundsAdmissible m.grounds &&
    m.lawfulReasonedProportionate && !m.conflictsWithRiskAssessment &&
    decide (m.standstillEnd hol < m.adopted.toDays)

/-- Art. 26b(2) and (3): the two routes are exclusive; a scope adjusted on demand and national
    measures under paragraph 3 never coexist. -/
theorem adjusted_iff_not_open (d c : Bool) : scopeAdjusted d c = !measuresOpen d c := by
  cases d <;> cases c <;> rfl

/-- Art. 26b(3) second subparagraph: public policy alone is never enough. -/
theorem publicPolicy_alone (n : Nat) :
    groundsAdmissible (List.replicate n .publicPolicy) = false := by
  induction n with
  | zero => rfl
  | succ n ih => simp [groundsAdmissible, List.replicate_succ]

/-- Art. 26b(4): a valid measure is adopted more than 75 days after communication. -/
theorem valid_after_standstill (hol : List Date) (m : OptOutMeasure)
    (h : m.valid hol = true) : m.communicated.toDays + 75 < m.adopted.toDays := by
  simp only [OptOutMeasure.valid, Bool.and_eq_true, decide_eq_true_eq] at h
  have := days_le_periodEnd hol m.communicated 75
  unfold OptOutMeasure.standstillEnd at h
  omega

/-! ## Arts. 34, 36 and 37: dates -/

/-- Art. 37: entry into force on the day of publication (OJ L 106, 17.4.2001). -/
def entryIntoForce : Date := ⟨2001, 4, 17⟩

/-- Art. 34(1): transposition deadline; Art. 36(1): repeal of Directive 90/220/EEC. -/
def transpositionDeadline : Date := ⟨2002, 10, 17⟩

/-- Arts. 34(1) and 36(1): the repeal coincides with the transposition deadline, after entry
    into force. -/
theorem entry_before_transposition : entryIntoForce < transpositionDeadline := by decide

/-! ## Scope theorems -/

/-- Art. 3(1), Annex I B(1) and C-528/16, point 1: mutagenesis without a conventional use and
    long safety record (and not derived from one) is not excluded. -/
theorem new_mutagenesis_not_exempt (m : Mutagenesis)
    (h1 : m.conventionalLongSafetyRecord = false) (h2 : m.sameProcessAsConventional = false) :
    m.exempt = false := by
  simp [Mutagenesis.exempt, h1, h2]

/-- Art. 3(1) and C-528/16, point 1: an organism obtained only by non-exempt mutagenesis is a
    GMO within the Directive. -/
theorem targeted_mutagenesis_in_scope (m : Mutagenesis) (h : m.exempt = false) :
    ({ techniques := [.mutagenesis m] } : Organism).inScope = true := by
  simp [Organism.inScope, Organism.isGMO, Organism.annexIBExcluded, Technique.isGeneticModification,
    Technique.annexIBExempt, Technique.isPartTwo, h]

/-- Art. 3(1), Annex I B proviso: recombinant nucleic acid molecules always bring the organism
    within the Directive (unless human). -/
theorem recombinant_never_excluded (o : Organism) (h : o.usesRecombinantOrOtherGMO = true) :
    o.annexIBExcluded = false := by
  simp [Organism.annexIBExcluded, h]

/-- Art. 2(2): human beings are never GMOs. -/
theorem human_not_gmo (o : Organism) (h : o.human = true) : o.isGMO = false := by
  simp [Organism.isGMO, h]

/-- Art. 3(2): carriage is outside the Directive. -/
theorem carriage_outside (o : Organism) : applies o .carriage = false := by
  simp [applies]

/-- Art. 38 and Art. 5(1) of Regulation (EU) 2026/1388: no NGT exclusion before 17 July 2028. -/
theorem ngt_not_before_application (d : Date) (s : NGTStatus) (h : d < ngtApplicationDate) :
    ngtCategory1Excluded d s = false := by
  have : ¬ ngtApplicationDate ≤ d := by
    intro h'
    exact absurd (Nat.lt_of_lt_of_le h h') (Nat.lt_irrefl _)
  simp [ngtCategory1Excluded, this]

/-- Art. 38 of Regulation (EU) 2026/1388: on 11 December 2026 the Directive still governs
    every organism within its scope, category 1 NGT plants included. -/
theorem ngt_no_effect_2026 (o : Organism) (s : NGTStatus) :
    governedOn ⟨2026, 12, 11⟩ o s = o.inScope := by
  have := ngt_not_before_application ⟨2026, 12, 11⟩ s (by decide)
  simp [governedOn, this]

/-! ## Counterexamples and non-vacuity -/

/-- Art. 17(6), counterexample to "no consent ever exceeds ten years": a renewal extended for
    specific reasons may run twelve years. -/
theorem renewal_may_exceed_ten_years :
    renewalValidityOk ⟨2036, 6, 1⟩ ⟨2048, 6, 1⟩ true = true ∧
      tenYears ⟨2036, 6, 1⟩ < (⟨2048, 6, 1⟩ : Date).toDays := by decide

/-- Art. 15(4) second subparagraph (reading of the Assumptions), counterexample: a seeds-only
    first consent may end more than ten years after its issue. -/
theorem seeds_consent_beyond_ten_years_from_issue :
    firstConsentValid ⟨2026, 6, 1⟩ (.seedsOnly ⟨2028, 3, 1⟩) ⟨2038, 3, 1⟩ = true ∧
      tenYears ⟨2026, 6, 1⟩ < (⟨2038, 3, 1⟩ : Date).toDays := by decide

/-- Art. 15(4), non-vacuity of `general_consent_le_ten_years`: a valid general first consent. -/
theorem general_consent_witness : firstConsentValid ⟨2026, 6, 1⟩ .general ⟨2036, 6, 1⟩ = true := by
  decide

/-- Art. 3(1) and C-528/16, non-vacuity of `targeted_mutagenesis_in_scope`: targeted mutagenesis
    (no conventional use, not derived from one) is not exempt. -/
theorem targeted_mutagenesis_witness :
    ({ conventionalLongSafetyRecord := false } : Mutagenesis).exempt = false := by decide

/-- Art. 26b(3) and (4), non-vacuity of `valid_after_standstill`: a valid opt-out measure. -/
theorem optOut_witness :
    ({ grounds := [.agriculturalPolicy, .publicPolicy], communicated := ⟨2026, 3, 2⟩,
       adopted := ⟨2026, 5, 19⟩ } : OptOutMeasure).valid [] = true := by decide

end EuLaw.Environment.GMO
