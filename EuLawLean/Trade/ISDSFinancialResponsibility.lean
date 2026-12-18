import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71Periods

/-!
# Regulation (EU) No 912/2014: financial responsibility in investor-to-state dispute settlement

Regulation (EU) No 912/2014 of the European Parliament and of the Council of 23 July 2014
establishing a framework for managing financial responsibility linked to investor-to-state
dispute settlement tribunals established by international agreements to which the European
Union is party, OJ L 257, 28.8.2014, p. 121, ELI: http://data.europa.eu/eli/reg/2014/912/oj.

Version used: 32014R0912 (the original text; CELLAR records no amending act for this
Regulation). All rules, deadlines and article numbers below were checked against the CELLAR
text of CELEX 32014R0912.

## Checked figures and rules

* Art. 1: scope, investor-to-state dispute settlement under an agreement to which the Union is
  party, initiated by a third-country claimant; the Commission publishes and keeps up to date
  in the Official Journal a list of the agreements in scope (Art. 1(2)).
* Art. 2: the eleven definitions, points (a) to (l), modelled as the structures and flags below.
* Art. 3(1): apportionment criteria: (a) Union treatment is borne by the Union, (b) Member State
  treatment by the Member State concerned, (c) treatment required by Union law by the Union,
  with the second-subparagraph exception (a remedial act under Union law is borne by the Member
  State unless the prior act was itself required by Union law).
* Art. 3(3): acceptance under Art. 12 or settlement under Art. 15 makes the Member State bear
  the responsibility; Art. 3(4): the Union bears it where it acts as respondent under Art. 4.
* Art. 4: the Union is the respondent where the dispute concerns treatment afforded by Union
  institutions, bodies, offices or agencies; immediate notification of the European Parliament
  and the Council of requests for consultations and notices of arbitration (Art. 4(2)).
* Art. 5: Section 2 of Chapter III applies to disputes concerning, fully or partially, treatment
  afforded by a Member State.
* Art. 6: sincere cooperation and consultations between the Commission and the Member State
  concerned (Art. 4(3) TEU).
* Art. 7: immediate mutual notification of requests for consultations, joint Union delegation,
  mutual provision of relevant information, information of the European Parliament and Council.
* Art. 8: immediate mutual notification of notices of intention to initiate arbitration; the
  Commission informs the European Parliament and the Council within 15 working days of receiving
  the notice (claimant, provisions, sector, treatment, damages claimed).
* Art. 9: the Member State concerned is the respondent, except where within 45 days of the
  Art. 8 notice the Commission decides under Art. 9(2) or 9(3) (Art. 9(1)(a)) or the Member State
  confirms in writing that it does not intend to act as respondent (Art. 9(1)(b)); then the Union
  is the respondent. Art. 9(2) circumstances: the Union would bear all or part of the financial
  responsibility under Art. 3, or the dispute also concerns Union treatment (advisory procedure,
  Art. 22(2)). Art. 9(3): a related WTO claim with a panel established on the same legal issue
  (examination procedure, Art. 22(3)). Arts. 9(4) to 9(7): protection of the Member State's
  financial interests, consultations, delegation, information of Parliament and Council.
* Art. 10: conduct of the dispute by a Member State respondent: documents (a), significant
  procedural steps and consultations (b), Commission representatives in the delegation (c);
  Commission's reciprocal document duty; information of the award (Art. 10(3)).
* Art. 11: conduct of the dispute by the Union where a Member State would bear responsibility:
  protection of the Member State's interests (a), its assistance (b), documents, steps and
  consultations (c), close cooperation (d), Member State representatives in the delegation (e).
* Art. 12: the Member State may at any time accept the potential financial responsibility where
  the Union is the respondent, with arrangements for periodic payment of costs (a) and of awards
  (b).
* Art. 13: settlement of a dispute concerning treatment exclusively afforded by the Union:
  Commission approval by implementing act under the examination procedure (Art. 13(1), 22(3)).
* Art. 14: settlement where the Union is the respondent in a dispute concerning (in full or
  part) Member State treatment: prior consultation; only the Member State may settle where it
  alone would be responsible (Art. 14(3)); Art. 14(6): no Commission settlement without the
  Member State's agreement unless the settlement has no financial or budgetary implications for
  it (then Art. 19 does not apply); Art. 14(7): terms only monetary as regards the Member
  State; Art. 14(8): approval by implementing acts under the examination procedure.
* Art. 15: Member State settlement of a dispute exclusively concerning its own treatment while
  the Union is the respondent: conditions (a) acceptance of the financial responsibility,
  (b) enforceability only against the Member State, (c) compatibility with Union law; the
  Commission is deemed to have accepted the draft settlement unless it decides otherwise
  within 90 days of notification (advisory procedure, Art. 15(3), 22(2)).
* Art. 16: Member State settlement where it afforded treatment in part: prior consultation,
  arrangement, and a Commission refusal possible by implementing act under the examination
  procedure (Art. 16(3), 22(3)).
* Art. 17: Chapter V applies where the Union is the respondent.
* Art. 18: payment of a final award by the Commission, except where the Member State accepted
  responsibility under Art. 12 (then the Member State pays); settlement not recorded in an award
  is paid within the time periods of the settlement agreement.
* Art. 19: where there is no agreement on financial responsibility: consultations; Commission
  decision within three months of the request for payment (Art. 19(3)); objection within two
  months of the decision's entry into force, compensation to the Union budget within six months
  of it with interest (Art. 19(4)); on a contested objection, a reimbursement decision within
  six months of the objection (Art. 19(5)); decisions published in the Official Journal
  (Art. 19(6)).
* Art. 20: advance contributions to the budget, proportionate under the Art. 3 criteria; costs
  awarded to the Union are transferred back to the advancing Member State with interest.
* Art. 21: a Member State's reimbursement is internal assigned revenue of the Union budget,
  usable for the expenditure of the agreements or to replenish the initial appropriations.
* Art. 22: the Committee for Investment Agreements (established by Regulation (EU) No
  1219/2012); Art. 22(2) applies the advisory procedure (Art. 4 of Regulation (EU) No
  182/2011), Art. 22(3) the examination procedure (Art. 5 of Regulation (EU) No 182/2011).
* Art. 23: first report on the operation of this Regulation by 18 September 2019, then every
  three years; annual list of requests for consultations, claims and rulings (Art. 23(2)).
* Art. 24: for agreements concluded before 17 September 2014, this Regulation applies only to
  disputes lodged after 17 September 2014 concerning treatment afforded after that date.
* Art. 25: entry into force on the twentieth day following publication (28.8.2014), i.e.
  17 September 2014, the very date of Art. 24.

## Assumptions

* Time limits for action by the institutions (Arts. 8(1), 9(1), 15(3), 19) are periods under
  Regulation (EEC, Euratom) No 1182/71: the 45-day and 90-day periods in days, the 15-working-day
  period in working days (Art. 3(3) of Regulation 1182/71), the 2-, 3- and 6-month periods in
  months, all ending on a working day; holidays are a parameter (`hol`).
* Entry into force (Art. 25) is a fixed day, not moved to a working day (see
  `EuLawLean.Institutions.OfficialJournal`).
* "Immediately notify/inform" (Arts. 4(2), 7, 8(1), 9(5), 9(7), 10(3)) is modelled as a Boolean
  flag; no period is attached.
* Qualitative findings (interests of the Union, financial interests, full and balanced analysis)
  are Boolean inputs.
* Monetary amounts are in cents; interest is left as a cents amount, the rate being the one
  applicable to other monies owed to the Union budget (Art. 78(4) of Regulation (EU, Euratom)
  No 966/2012).
-/

namespace EuLaw.Trade.ISDSFinancialResponsibility

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Art. 1 and Art. 2: scope and definitions -/

/-- Art. 2(a): an agreement within the scope: an international agreement covering provisions on
foreign direct investment, to which the Union is party or the Union and its Member States are
parties, providing for investor-to-state dispute settlement. -/
structure Agreement where
  /-- Covers provisions on foreign direct investment. -/
  foreignDirectInvestment : Bool
  /-- The Union is party, alone or jointly with the Member States. -/
  unionIsParty : Bool
  /-- Art. 2(d): provides for investor-to-state dispute settlement. -/
  providesISDS : Bool
  /-- Date of conclusion (relevant to the transitional rule of Art. 24). -/
  concluded : Date
  deriving DecidableEq, Repr

/-- Art. 1(1): this Regulation applies to investor-to-state dispute settlement conducted pursuant
to an agreement in scope and initiated by a claimant of a third country. -/
def inScope (a : Agreement) (claimantOfThirdCountry : Bool) : Bool :=
  a.foreignDirectInvestment && a.unionIsParty && a.providesISDS && claimantOfThirdCountry

/-- Art. 1(2): the Commission publishes in the Official Journal and keeps up to date a list of
the agreements falling within the scope of this Regulation. Modelled as a publication flag. -/
def agreementListPublished (publishedAndUpToDate : Bool) : Bool := publishedAndUpToDate

/-- Art. 2(f) and Art. 2(l): the treatment afforded by the Member State concerned, with the
qualifiers of Art. 3(1)(c) and its second subparagraph. -/
structure MsTreatment where
  /-- Art. 2(l): the treatment was required by Union law (the Member State could only have
  avoided the alleged breach by disregarding an obligation under Union law). -/
  requiredByUnionLaw : Bool
  /-- Art. 3(1) second subparagraph: the Member State was required to act pursuant to Union law
  in order to remedy the inconsistency with Union law of a prior act. -/
  remedialAct : Bool
  /-- The prior act was itself required by Union law. -/
  priorActRequiredByUnionLaw : Bool
  deriving DecidableEq, Repr

/-- Art. 2(c), 2(f), 2(j): a dispute: a claim brought by a claimant (a natural or legal person
under Art. 2(j)) against the Union or a Member State pursuant to an agreement, on which an
arbitration tribunal (Art. 2(i)) will rule. -/
structure Dispute where
  /-- The agreement pursuant to which the claim is brought. -/
  agreement : Agreement
  /-- Art. 1(1): the claimant is of a third country. -/
  claimantOfThirdCountry : Bool
  /-- Art. 4(1), Art. 9(2)(b): the dispute concerns treatment afforded by an institution, body,
  office or agency of the Union. -/
  concernsUnionTreatment : Bool
  /-- Art. 2(f): the Member State concerned, i.e. the Member State which afforded the treatment
  alleged to be inconsistent; `none` for a dispute exclusively against the Union. -/
  memberStateConcerned : Option MemberState
  /-- The treatment afforded by the Member State concerned. -/
  msTreatment : MsTreatment
  deriving DecidableEq, Repr

/-- Art. 2(b): costs arising from the arbitration: fees and costs of the tribunal and the
arbitration institution, and representation costs and expenses awarded to the claimant. Amount
in cents. -/
def ArbitrationCosts := Nat

/-- Art. 2(g): financial responsibility: an obligation to pay a sum of money awarded by the
arbitration tribunal or agreed in a settlement, including the costs arising from the
arbitration. Amount in cents. -/
def FinancialResponsibility := Nat

/-- Art. 2(h): a settlement: the claimant agrees not to pursue its claims in exchange for the
payment of a sum of money or other action, including one recorded in an award. -/
structure Settlement where
  /-- Payment of a sum of money (cents), as opposed to action other than payment. -/
  monetarySum : Option Nat
  /-- Art. 2(h): recorded in an award of the arbitration tribunal. -/
  recordedInAward : Bool
  deriving DecidableEq, Repr

/-! ## Art. 3: apportionment of financial responsibility -/

/-- The party bearing a financial responsibility: the Union or a Member State. -/
inductive RespParty where
  /-- The Union. -/
  | union
  /-- A Member State. -/
  | memberState (ms : MemberState)
  deriving DecidableEq, Repr

/-- Art. 3(1): the apportionment criteria. Point (a): treatment afforded by Union institutions
is borne by the Union. Point (b): treatment afforded by a Member State is borne by that Member
State. Point (c): treatment afforded by a Member State but required by Union law is borne by
the Union, unless the second subparagraph applies: a remedial act under Union law is borne by
the Member State unless the prior act was itself required by Union law. -/
def Dispute.art3bearer (d : Dispute) : RespParty :=
  if d.concernsUnionTreatment then .union
  else match d.memberStateConcerned with
    | none => .union
    | some ms =>
      if !d.msTreatment.requiredByUnionLaw then .memberState ms
      else if d.msTreatment.remedialAct && !d.msTreatment.priorActRequiredByUnionLaw then
        .memberState ms
      else .union

/-- Art. 3(3) and 3(4): the party bearing the financial responsibility arising from the dispute.
Art. 3(4): the Union bears it where it acts as respondent under Art. 4. Art. 3(3): the Member
State concerned bears it where it accepted potential financial responsibility under Art. 12 or
entered into a settlement under Art. 15. Both override the criteria of Art. 3(1). -/
def Dispute.financialResponsibility (d : Dispute) (acceptedArt12 settledArt15
    unionRespondentArt4 : Bool) : RespParty :=
  if unionRespondentArt4 then .union
  else match d.memberStateConcerned with
    | none => .union
    | some ms =>
      if acceptedArt12 || settledArt15 then .memberState ms else d.art3bearer

/-- Art. 3(1)(a): treatment afforded by the Union is always borne by the Union. -/
theorem art3_union_treatment (d : Dispute) (h : d.concernsUnionTreatment = true) :
    d.art3bearer = .union := by
  simp [Dispute.art3bearer, h]

/-- Art. 3(1)(b): treatment afforded by a Member State and not required by Union law is borne
by that Member State. -/
theorem art3_ms_treatment (d : Dispute) (ms : MemberState)
    (hu : d.concernsUnionTreatment = false) (hm : d.memberStateConcerned = some ms)
    (hr : d.msTreatment.requiredByUnionLaw = false) :
    d.art3bearer = .memberState ms := by
  simp [Dispute.art3bearer, hu, hm, hr]

/-- Art. 3(1)(c): treatment afforded by a Member State but required by Union law is borne by
the Union. -/
theorem art3_required_by_union_law (d : Dispute) (ms : MemberState)
    (hu : d.concernsUnionTreatment = false) (hm : d.memberStateConcerned = some ms)
    (hr : d.msTreatment.requiredByUnionLaw = true)
    (hnr : d.msTreatment.remedialAct = false) : d.art3bearer = .union := by
  simp [Dispute.art3bearer, hu, hm, hr, hnr]

/-- Art. 3(1) second subparagraph: a remedial act required by Union law is borne by the Member
State where the prior act was not required by Union law. -/
theorem art3_remedial_exception (d : Dispute) (ms : MemberState)
    (hu : d.concernsUnionTreatment = false) (hm : d.memberStateConcerned = some ms)
    (hr : d.msTreatment.requiredByUnionLaw = true)
    (hrem : d.msTreatment.remedialAct = true)
    (hprior : d.msTreatment.priorActRequiredByUnionLaw = false) :
    d.art3bearer = .memberState ms := by
  simp [Dispute.art3bearer, hu, hm, hr, hrem, hprior]

/-- Art. 3(1) second subparagraph: where the prior act was itself required by Union law, the
Union bears the responsibility even for the remedial act. -/
theorem art3_remedial_prior_required (d : Dispute) (ms : MemberState)
    (hu : d.concernsUnionTreatment = false) (hm : d.memberStateConcerned = some ms)
    (hr : d.msTreatment.requiredByUnionLaw = true)
    (hrem : d.msTreatment.remedialAct = true)
    (hprior : d.msTreatment.priorActRequiredByUnionLaw = true) : d.art3bearer = .union := by
  simp [Dispute.art3bearer, hu, hm, hr, hrem, hprior]

/-- Art. 3(1): the bearer is exclusive: where the Member State bears the responsibility, the
Union does not bear it for the same treatment. -/
theorem art3bearer_not_union_of_ms (d : Dispute) (ms : MemberState)
    (h : d.art3bearer = .memberState ms) : d.art3bearer ≠ .union := by
  rw [h]; simp

/-- Art. 3(3): acceptance under Art. 12 forces the Member State to bear the responsibility, even
where Art. 3(1)(c) would put it on the Union. -/
theorem art3_3_acceptance (d : Dispute) (ms : MemberState) (hm : d.memberStateConcerned = some ms) :
    d.financialResponsibility true false false = .memberState ms := by
  simp [Dispute.financialResponsibility, hm]

/-- Art. 3(3): a settlement under Art. 15 has the same effect. -/
theorem art3_3_settlement (d : Dispute) (ms : MemberState) (hm : d.memberStateConcerned = some ms) :
    d.financialResponsibility false true false = .memberState ms := by
  simp [Dispute.financialResponsibility, hm]

/-- Art. 3(4): where the Union acts as respondent under Art. 4, the Union bears the financial
responsibility, even where Art. 3(1)(b) would put it on the Member State. -/
theorem art3_4_union_respondent (d : Dispute) :
    d.financialResponsibility false false true = .union := by
  simp [Dispute.financialResponsibility]

/-- Art. 3(4) and 3(1) together: the two overrides can conflict; Art. 3(4) is stated after Art. 3(3)
and is modelled as taking precedence (the Union respondent bears the responsibility). -/
theorem art3_4_over_3_3 (d : Dispute) :
    d.financialResponsibility true true true = .union := by
  simp [Dispute.financialResponsibility]

/-! ## Arts. 4 to 9: respondent status -/

/-- Art. 8(1) second subparagraph: the Commission informs the European Parliament and the
Council within 15 working days of receiving the notice of intention to initiate arbitration
(a period in working days under Art. 3(3) of Regulation 1182/71). -/
def art8infoDeadline (hol : List Date) (notice : Date) : Nat :=
  workingDaysPeriodEnd hol notice 15

/-- Art. 9(1): the deadline for the two exceptions to the Member State's respondent status:
45 days from the notice or notification referred to in Art. 8 (a period in days under
Regulation 1182/71, ending on a working day). -/
def art9respondentDeadline (hol : List Date) (notice : Date) : Nat :=
  periodEnd hol notice (.days 45)

/-- Art. 9(1)(a): the Commission took a decision under Art. 9(2) or 9(3) within 45 days of the
Art. 8 notice or notification. -/
def art9_1a (hol : List Date) (notice : Date) (commissionDecision : Option Date) : Bool :=
  match commissionDecision with
  | none => false
  | some d => decide (d.toDays ≤ art9respondentDeadline hol notice)

/-- Art. 9(1)(b): the Member State confirmed to the Commission in writing, within 45 days of the
Art. 8 notice or notification, that it does not intend to act as the respondent. -/
def art9_1b (hol : List Date) (notice : Date) (declination : Option Date) : Bool :=
  match declination with
  | none => false
  | some d => decide (d.toDays ≤ art9respondentDeadline hol notice)

/-- Arts. 4(1) and 9(1): the respondent in the dispute. Art. 4(1): the Union acts as respondent
where the dispute concerns treatment afforded by Union institutions. Art. 9(1): otherwise the
Member State concerned acts as respondent, except where Art. 9(1)(a) or (b) arose within 45 days;
then the Union acts as respondent. -/
def Dispute.respondent (d : Dispute) (hol : List Date) (notice : Date)
    (commissionDecision declination : Option Date) : RespParty :=
  if d.concernsUnionTreatment then .union
  else match d.memberStateConcerned with
    | none => .union
    | some ms =>
      if art9_1a hol notice commissionDecision || art9_1b hol notice declination then .union
      else .memberState ms

/-- Art. 4(1): a dispute concerning Union treatment always has the Union as respondent, whatever
the 45-day exceptions. -/
theorem respondent_union_treatment (d : Dispute) (hol : List Date) (notice : Date)
    (cd dec : Option Date) (h : d.concernsUnionTreatment = true) :
    d.respondent hol notice cd dec = .union := by
  simp [Dispute.respondent, h]

/-- Art. 9(1): the default respondent is the Member State concerned. -/
theorem respondent_default_ms (d : Dispute) (hol : List Date) (notice : Date) (ms : MemberState)
    (hm : d.memberStateConcerned = some ms) (hu : d.concernsUnionTreatment = false) :
    d.respondent hol notice none none = .memberState ms := by
  simp [Dispute.respondent, art9_1a, art9_1b, hm, hu]

/-- Art. 9(1)(a): a Commission decision within 45 days makes the Union the respondent. -/
theorem respondent_union_on_decision (d : Dispute) (hol : List Date) (notice : Date)
    (ms : MemberState) (hm : d.memberStateConcerned = some ms)
    (hu : d.concernsUnionTreatment = false) (cd : Date)
    (hcd : cd.toDays ≤ art9respondentDeadline hol notice) :
    d.respondent hol notice (some cd) none = .union := by
  have h1 : art9_1a hol notice (some cd) = true := by
    simp only [art9_1a, decide_eq_true_eq]; exact hcd
  simp [Dispute.respondent, hm, hu, h1]

/-- Art. 9(1)(b): a written declination within 45 days makes the Union the respondent. -/
theorem respondent_union_on_declination (d : Dispute) (hol : List Date) (notice : Date)
    (ms : MemberState) (hm : d.memberStateConcerned = some ms)
    (hu : d.concernsUnionTreatment = false) (dec : Date)
    (hdec : dec.toDays ≤ art9respondentDeadline hol notice) :
    d.respondent hol notice none (some dec) = .union := by
  have h1 : art9_1b hol notice (some dec) = true := by
    simp only [art9_1b, decide_eq_true_eq]; exact hdec
  simp [Dispute.respondent, hm, hu, h1]

/-- Art. 9(1) (counterexample): a Commission decision after the 45-day deadline does not change
the respondent; the Member State stays respondent. -/
theorem respondent_ms_on_late_decision (d : Dispute) (hol : List Date) (notice : Date)
    (ms : MemberState) (hm : d.memberStateConcerned = some ms)
    (hu : d.concernsUnionTreatment = false) (cd : Date)
    (hcd : art9respondentDeadline hol notice < cd.toDays) :
    d.respondent hol notice (some cd) none = .memberState ms := by
  have h : art9_1a hol notice (some cd) = false := by
    simp only [art9_1a, decide_eq_false_iff_not, Nat.not_le]; omega
  simp [Dispute.respondent, art9_1b, hm, hu, h]

/-- Art. 9(2): the circumstances for a Commission decision that the Union acts as respondent:
(a) the Union would bear all or at least part of the potential financial responsibility under
Art. 3, or (b) the dispute also concerns treatment afforded by the Union. -/
def art9_2_circumstance (d : Dispute) : Bool :=
  d.concernsUnionTreatment || d.art3bearer = .union

/-- Art. 9(2): treatment required by Union law triggers circumstance (a) through Art. 3(1)(c). -/
theorem art9_2_via_art3 (d : Dispute) (ms : MemberState) (hm : d.memberStateConcerned = some ms)
    (hr : d.msTreatment.requiredByUnionLaw = true) (hrem : d.msTreatment.remedialAct = false) :
    art9_2_circumstance d = true := by
  simp [art9_2_circumstance, Dispute.art3bearer, hm, hr, hrem]

/-- Art. 9(3): similar treatment challenged in a related WTO claim against the Union, where a
panel has been established, the claim concerns the same specific legal issue, and consistent
argumentation in the WTO case is necessary. -/
structure WtoRelatedClaim where
  /-- A panel has been established. -/
  panelEstablished : Bool
  /-- The claim concerns the same specific legal issue. -/
  sameLegalIssue : Bool
  /-- Consistent argumentation in the WTO case is necessary. -/
  consistentArgumentationNecessary : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): all three conditions together. -/
def WtoRelatedClaim.circumstance (w : WtoRelatedClaim) : Bool :=
  w.panelEstablished && w.sameLegalIssue && w.consistentArgumentationNecessary

/-- Art. 9(3): a panel without the same legal issue does not trigger the circumstance. -/
theorem wto_circumstance_needs_same_issue (w : WtoRelatedClaim) (h : w.sameLegalIssue = false) :
    w.circumstance = false := by
  simp [WtoRelatedClaim.circumstance, h]

/-! ## Arts. 5 to 7: applicability, cooperation, requests for consultations -/

/-- Art. 5: Section 2 of Chapter III applies in disputes concerning, fully or partially,
treatment afforded by a Member State. -/
def section2Applies (d : Dispute) : Bool := d.memberStateConcerned.isSome

/-- Art. 6(1), 6(2): sincere cooperation (Art. 4(3) TEU): all necessary steps to defend and
protect the interests of the Union and of the Member State, consultations on the management of
the dispute, and sharing of relevant information. -/
def cooperationArt6 (stepsTaken consultationsHeld informationShared : Bool) : Bool :=
  stepsTaken && consultationsHeld && informationShared

/-- Art. 6(2): bearing in mind the deadlines of this Regulation and of the agreement is an input;
the duty itself is the conjunction of the three flags. -/
theorem cooperationArt6_needs_all (a b c : Bool) : cooperationArt6 a b c = (a && b && c) := rfl

/-- Art. 7(1) to 7(4): on a request for consultations: immediate notification Commission to Member
State and vice versa, joint Union delegation, mutual provision of relevant information, and
information of the European Parliament and the Council. -/
def consultationRequestHandled (commissionNotifiedMS msInformedCommission delegationJoint
    informationShared parliamentCouncilInformed : Bool) : Bool :=
  commissionNotifiedMS && msInformedCommission && delegationJoint && informationShared &&
    parliamentCouncilInformed

/-! ## Arts. 10 to 12: conduct of the dispute and acceptance of responsibility -/

/-- Art. 10(1): the duties of a Member State acting as respondent, in all phases including
annulment, appeal or review. -/
structure MsConduct where
  /-- Point (a): relevant documents provided to the Commission in a timely manner. -/
  documentsProvided : Bool
  /-- Point (b): all significant procedural steps informed in a timely manner, consultations
  on request. -/
  significantStepsInformed : Bool
  /-- Point (c): Commission representatives permitted in the delegation at its request and
  expense. -/
  commissionInDelegation : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1): all three duties together. -/
def MsConduct.compliant (c : MsConduct) : Bool :=
  c.documentsProvided && c.significantStepsInformed && c.commissionInDelegation

/-- Art. 10(2): the Commission provides the Member State with relevant documents. -/
def commissionDocumentsProvided (provided : Bool) : Bool := provided

/-- Art. 10(3): as soon as an award is rendered, the Member State informs the Commission, which
informs the European Parliament and the Council. -/
def awardNotified (msInformedCommission commissionInformedParliamentCouncil : Bool) : Bool :=
  msInformedCommission && commissionInformedParliamentCouncil

/-- Art. 11(1): the provisions applicable throughout the proceedings where the Union acts as
respondent and a Member State would bear all or part of the potential financial responsibility. -/
structure UnionConduct where
  /-- Point (a): the Commission defends and protects the interests of the Member State. -/
  protectsMsInterests : Bool
  /-- Point (b): the Member State provides all necessary assistance to the Commission. -/
  msAssistance : Bool
  /-- Point (c): documents, significant procedural steps and consultations. -/
  documentsAndSteps : Bool
  /-- Point (d): the defence is prepared in close cooperation. -/
  closeCooperation : Bool
  /-- Point (e): the Member State's representatives form part of the Union's delegation, unless
  the Member State opts out. -/
  msInDelegation : Bool
  deriving DecidableEq, Repr

/-- Art. 11(1): all five provisions together. -/
def UnionConduct.compliant (c : UnionConduct) : Bool :=
  c.protectsMsInterests && c.msAssistance && c.documentsAndSteps && c.closeCooperation &&
    c.msInDelegation

/-- Art. 11(2): the Commission regularly informs the European Parliament and the Council of
developments. -/
def developmentsReported (regularlyInformed : Bool) : Bool := regularlyInformed

/-- Art. 12: the Member State concerned may at any time accept the potential financial
responsibility where the Union is the respondent, with arrangements for the periodic payment of
costs (a) and for the payment of awards (b). Acceptance does not admit the claim is well
founded. -/
structure Art12Acceptance where
  /-- The Member State accepts any potential financial responsibility arising from the
  arbitration. -/
  accepted : Bool
  /-- Point (a): mechanisms for the periodic payment of costs arising from the arbitration. -/
  periodicCostsArrangement : Bool
  /-- Point (b): mechanisms for the payment of any awards made against the Union. -/
  awardsArrangement : Bool
  deriving DecidableEq, Repr

/-- Art. 12: an acceptance with both kinds of arrangement. -/
def Art12Acceptance.arranged (a : Art12Acceptance) : Bool :=
  a.accepted && a.periodicCostsArrangement && a.awardsArrangement

/-! ## Arts. 13 to 16: settlement of disputes -/

/-- Art. 22: the committee procedures. Art. 22(1): the Committee for Investment Agreements
established by Regulation (EU) No 1219/2012, a committee within the meaning of Regulation (EU)
No 182/2011. Art. 22(2): Article 4 of Regulation (EU) No 182/2011 (advisory procedure).
Art. 22(3): Article 5 of Regulation (EU) No 182/2011 (examination procedure). -/
inductive CommitteeProcedure where
  /-- Art. 22(2): advisory procedure. -/
  | advisory
  /-- Art. 22(3): examination procedure. -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 9(2): the decision that the Union acts as respondent is taken under the advisory
procedure (Art. 22(2)). -/
def procedureArt9_2 : CommitteeProcedure := .advisory

/-- Art. 9(3): the WTO-related decision is taken under the examination procedure (Art. 22(3)). -/
def procedureArt9_3 : CommitteeProcedure := .examination

/-- Art. 13(1): approval of a settlement concerning treatment exclusively afforded by the
Union: examination procedure (Art. 22(3)). -/
def procedureArt13_1 : CommitteeProcedure := .examination

/-- Art. 14(8): approval of settlements under Art. 14: examination procedure (Art. 22(3)). -/
def procedureArt14_8 : CommitteeProcedure := .examination

/-- Art. 15(3): a decision objecting to a draft Member State settlement: advisory procedure
(Art. 22(2)). -/
def procedureArt15_3 : CommitteeProcedure := .advisory

/-- Art. 16(3): a decision refusing a settlement under Art. 16: examination procedure
(Art. 22(3)). -/
def procedureArt16_3 : CommitteeProcedure := .examination

/-- Art. 22(2) and 22(3): the advisory and examination procedures are distinct. -/
theorem advisory_ne_examination : CommitteeProcedure.advisory ≠ CommitteeProcedure.examination := by
  simp

/-- Art. 13(1): the Commission may approve a settlement of a dispute concerning treatment
exclusively afforded by the Union, by implementing act under the examination procedure. -/
def unionSettlementApprovable (exclusivelyUnionTreatment interestsOfUnion : Bool) : Bool :=
  exclusivelyUnionTreatment && interestsOfUnion

/-- Art. 13(2): where the settlement involves action other than a monetary sum, the relevant
procedures for such action apply (recorded as an input flag). -/
def nonMonetaryActionProceduresApply (nonMonetaryAction : Bool) (applied : Bool) : Bool :=
  !nonMonetaryAction || applied

/-- Art. 14(3): where the Union is the respondent, a Member State would incur financial
responsibility and no Union financial responsibility is involved, only the Member State may
settle (under Art. 15). -/
def onlyMsMaySettleArt14_3 (msWouldBear unionBears : Bool) : Bool := msWouldBear && !unionBears

/-- Art. 14(6): where the Union is respondent under Art. 9(2) and both the Union and the Member
State are financially responsible, the Commission may not settle without the Member State's
agreement, unless the settlement has no financial or budgetary implications for the Member
State; in that case Art. 19 does not apply. -/
def commissionMaySettleArt14_6 (msAgrees noImplicationForMS : Bool) : Bool :=
  msAgrees || noImplicationForMS

/-- Art. 14(6): without the Member State's agreement, a settlement with financial or budgetary
implications for it cannot be approved by the Commission. -/
theorem no_settle_over_ms_opposition (h1 h2 : Bool) (h : commissionMaySettleArt14_6 h1 h2 = false) :
    h1 = false ∧ h2 = false := by
  simp [commissionMaySettleArt14_6] at h; exact h

/-- Art. 14(7): the terms of settlement under Arts. 14(4) to 14(6) do not include actions on the
part of the Member State other than the payment of a monetary sum. -/
def settlementTermsMonetaryOnly (msNonMonetaryAction : Bool) : Bool := !msNonMonetaryAction

/-- Art. 15(1): the three conditions for a Member State settlement of a dispute exclusively
concerning treatment afforded by the Member State while the Union is the respondent. -/
def art15conditions (acceptsResponsibility enforceableOnlyAgainstMS
    compatibleWithUnionLaw : Bool) : Bool :=
  acceptsResponsibility && enforceableOnlyAgainstMS && compatibleWithUnionLaw

/-- Art. 15(3): the objection deadline: 90 days following the notification of the draft
settlement (a period in days under Regulation 1182/71, ending on a working day). -/
def art15deadline (hol : List Date) (notification : Date) : Nat :=
  periodEnd hol notification (.days 90)

/-- Art. 15(3): the Commission is deemed to have accepted the draft settlement unless, within
90 days of the notification, it decides otherwise by implementing act under the advisory
procedure (Art. 22(2)). A decision after the deadline is too late: acceptance is deemed. -/
def art15deemedAccepted (hol : List Date) (notification : Date)
    (commissionDecision : Option Date) : Bool :=
  match commissionDecision with
  | none => true
  | some d => decide (art15deadline hol notification < d.toDays)

/-- Art. 15(3) (counterexample to "any decision blocks"): a decision one day after the 90-day
deadline leaves the settlement deemed accepted. -/
theorem art15_late_decision_still_accepted (hol : List Date) (notification : Date) (d : Date)
    (h : art15deadline hol notification < d.toDays) :
    art15deemedAccepted hol notification (some d) = true := by
  simp [art15deemedAccepted, h]

/-- Art. 16(1), 16(2): a Member State wishing to settle a dispute in which it afforded treatment
in part first consults the Commission and endeavours to enter into an arrangement. -/
def art16consultedAndArranged (consulted arrangement : Bool) : Bool := consulted && arrangement

/-! ## Arts. 17 to 21: payment of final awards or settlements -/

/-- Art. 17: Chapter V applies where the Union acts as the respondent. -/
def chapterVApplies (unionIsRespondent : Bool) : Bool := unionIsRespondent

/-- Art. 18(1): who pays a final award obtained by the claimant: the Commission pays it, except
where the Member State concerned has accepted financial responsibility under Art. 12, in which
case the Member State pays the award. -/
def awardPayer (memberStateConcerned : Option MemberState) (acceptedArt12 : Bool) : RespParty :=
  match memberStateConcerned with
  | some ms => if acceptedArt12 then .memberState ms else .union
  | none => .union

/-- Art. 18(1): without an Art. 12 acceptance, the Union always pays the award. -/
theorem awardPayer_union_default (ms : Option MemberState) :
    awardPayer ms false = .union := by
  cases ms <;> simp [awardPayer]

/-- Art. 18(1): with an Art. 12 acceptance, the Member State concerned pays the award. -/
theorem awardPayer_ms_on_acceptance (ms : MemberState) :
    awardPayer (some ms) true = .memberState ms := by
  simp [awardPayer]

/-- Art. 18(2): a settlement under Art. 13 or 14 not recorded in an award is paid by the
Commission within the relevant time periods of the settlement agreement. -/
def settlementPaidInTime (paymentDate deadline : Nat) : Bool := decide (paymentDate ≤ deadline)

/-- Art. 19(3): within three months of receipt of the request for payment of the award, the
settlement or the costs, the Commission adopts a decision determining the amount to be paid by
the Member State concerned. -/
def art19decisionDeadline (hol : List Date) (request : Date) : Nat :=
  periodEnd hol request (.months 3)

/-- Art. 19(4): the Member State may object to the determination within two months of the entry
into force of the Commission's decision. -/
def art19objectionDeadline (hol : List Date) (decisionInForce : Date) : Nat :=
  periodEnd hol decisionInForce (.months 2)

/-- Art. 19(4): absent an objection, the Member State compensates the Union budget within six
months of the entry into force of the decision, with interest at the rate applicable to other
monies owed to the Union budget. -/
def art19compensationDeadline (hol : List Date) (decisionInForce : Date) : Nat :=
  periodEnd hol decisionInForce (.months 6)

/-- Art. 19(5): where the Member State objects and the Commission disagrees, the Commission
adopts a reimbursement decision within six months of receipt of the objection, with interest. -/
def art19reimbursementDecisionDeadline (hol : List Date) (objectionReceived : Date) : Nat :=
  periodEnd hol objectionReceived (.months 6)

/-- Helper: adding more months never gives an earlier day number (for a valid start date). -/
theorem addMonths_toDays_mono {d : Date} (hd : d.Valid) {n m : Nat} (h : n ≤ m) :
    (d.addMonths n).toDays ≤ (d.addMonths m).toDays := by
  have hv : ∀ k, (d.addMonths k).Valid := fun k => Date.addMonths_valid hd k
  obtain ⟨hy, hmo1, hmo2, hday1, hday2⟩ := hd
  have h31 : d.day ≤ 31 := Nat.le_trans hday2 (daysInMonth_le d.year d.month)
  have hkey : (d.addMonths n).key ≤ (d.addMonths m).key := by
    simp only [Date.addMonths, Date.key]
    have e1 : min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + n) / 12)
        ((d.year * 12 + (d.month - 1) + n) % 12 + 1)) ≤ 31 :=
      Nat.le_trans (Nat.min_le_left _ _) h31
    have e2 : 0 ≤ min d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
        ((d.year * 12 + (d.month - 1) + m) % 12 + 1)) := Nat.zero_le _
    rcases Nat.lt_or_eq_of_le h with hlt | heq
    · omega
    · subst heq; omega
  exact Date.toDays_le_of_key_le (hv n) (hv m) hkey

/-- Helper: a period of `m` months ends no earlier than one of `n` months when `n ≤ m` and both
are at least one month. -/
theorem periodEnd_months_mono (hol : List Date) (s : Date) (hs : s.Valid) {n m : Nat}
    (hn : 1 ≤ n) (h : n ≤ m) :
    periodEnd hol s (.months n) ≤ periodEnd hol s (.months m) := by
  have h1 : (Period.months n).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have h2 : (Period.months m).twoDaysOrMore = true := by
    simp only [Period.twoDaysOrMore, decide_eq_true_eq]; omega
  have hlast : (s.addMonths n).toDays ≤ (s.addMonths m).toDays := addMonths_toDays_mono hs h
  have hw := nextWorkingDay_mono hol hlast
  unfold periodEnd
  simp only [h1, h2, ↓reduceIte, Period.lastDay]
  exact Nat.max_le.mpr ⟨Nat.le_trans hw (Nat.le_max_left _ _), Nat.le_max_right _ _⟩

/-- Art. 19(4): the objection deadline (2 months) never falls after the compensation deadline
(6 months) of the same decision. -/
theorem art19_objection_le_compensation (hol : List Date) (decisionInForce : Date)
    (hd : decisionInForce.Valid) :
    art19objectionDeadline hol decisionInForce ≤ art19compensationDeadline hol decisionInForce :=
  periodEnd_months_mono hol decisionInForce hd (by decide) (by decide)

/-- Art. 19(6): the Commission's decisions under Art. 19(3) and 19(5) are published in the
Official Journal of the European Union. -/
def art19decisionPublished (publishedInOJ : Bool) : Bool := publishedInOJ

/-- Art. 20(1): advance financial contributions to the Union budget for foreseeable or incurred
costs must be proportionate, taking into account the Art. 3 criteria; modelled as not exceeding
the costs (cents). -/
def advanceProportionate (advance costsCents : Nat) : Bool := decide (advance ≤ costsCents)

/-- Art. 20(1): proportionality is monotone: an advance proportionate to given costs remains so
for higher costs. -/
theorem advanceProportionate_mono {a c1 c2 : Nat} (h : c1 ≤ c2)
    (ha : advanceProportionate a c1 = true) : advanceProportionate a c2 = true := by
  simp only [advanceProportionate, decide_eq_true_eq] at *; omega

/-- Art. 20(2): costs awarded to the Union that the Member State paid periodically in advance
are transferred back to it, together with interest (cents). -/
def transferredBackWithInterest (paidCents interestCents : Nat) : Nat := paidCents + interestCents

/-- Art. 20(2): the transfer back is never less than what the Member State paid in advance. -/
theorem transferredBack_ge_paid (paid interest : Nat) :
    paid ≤ transferredBackWithInterest paid interest := by
  simp [transferredBackWithInterest]

/-- Art. 21: a Member State's reimbursement or payment to the Union budget is internal assigned
revenue within the meaning of Art. 21(4) of Regulation (EU, Euratom) No 966/2012. -/
def isInternalAssignedRevenue (reimbursementCents : Nat) : Bool := 0 < reimbursementCents

/-- Art. 21: internal assigned revenue may cover expenditure resulting from the agreements or
replenish the appropriations initially provided for the payment. -/
def assignedRevenueUse (coversExpenditure replenishesAppropriations : Bool) : Bool :=
  coversExpenditure || replenishesAppropriations

/-! ## Art. 22: committee procedure -/

/-- Art. 22(1): the committee assisting the Commission is the Committee for Investment
Agreements established by Regulation (EU) No 1219/2012. Recorded as data. -/
def committeeName : String := "Committee for Investment Agreements"

/-! ## Art. 23: report and review -/

/-- Art. 23(1): the first detailed report on the operation of this Regulation is due by
18 September 2019. -/
def firstReportDeadline : Date := ⟨2019, 9, 18⟩

/-- Art. 23(1): subsequent reports every three years after the first. -/
def reportDeadline (k : Nat) : Date := firstReportDeadline.addMonths (36 * k)

/-- Art. 23(1): the first report deadline is 18 September 2019, and the second 18 September
2022. -/
theorem reportDeadlines_eq : reportDeadline 0 = ⟨2019, 9, 18⟩ ∧ reportDeadline 1 = ⟨2022, 9, 18⟩ := by
  decide

/-- Art. 23(1): reports are ordered: the `l`-th report is never before the `k`-th for `k ≤ l`. -/
theorem reportDeadline_mono {k l : Nat} (h : k ≤ l) : reportDeadline k ≤ reportDeadline l := by
  have hd : firstReportDeadline.Valid := by decide
  exact addMonths_toDays_mono hd (Nat.mul_le_mul_left 36 h)

/-- Art. 23(2): the Commission annually submits to the European Parliament and the Council a
list of requests for consultations from claimants, claims and arbitration rulings. -/
def annualListSubmitted (submitted : Bool) : Bool := submitted

/-! ## Art. 24 and Art. 25: transitional rule and entry into force -/

/-- Art. 25: publication in the Official Journal, OJ L 257, 28.8.2014, p. 121. -/
def published : Date := ⟨2014, 8, 28⟩

/-- Art. 25: entry into force on the twentieth day following that of publication in the Official
Journal (Art. 297(1) TFEU default, restated in Art. 25). -/
def inForce : Date := OfficialJournal.entryIntoForce published none

/-- Art. 25: the Regulation entered into force on 17 September 2014. -/
theorem inForce_eq : inForce = ⟨2014, 9, 17⟩ := by decide

/-- Art. 25 with Art. 297 TFEU: entry into force is exactly twenty days after publication. -/
theorem inForce_toDays : inForce.toDays = published.toDays + 20 := by
  simp [inForce, OfficialJournal.twentieth_toDays]

/-- Art. 24: the transitional date, 17 September 2014. -/
def transitionalDate : Date := ⟨2014, 9, 17⟩

/-- Art. 24 and Art. 25: the transitional date is the day of entry into force. -/
theorem transitional_eq_inForce : transitionalDate = inForce := by decide

/-- Art. 24: for agreements concluded before 17 September 2014, this Regulation applies only in
respect of disputes where the submission of the claim to arbitration was lodged after
17 September 2014 and that concern treatment afforded after 17 September 2014. For agreements
concluded on or after that date the Regulation applies in full. -/
def art24Applies (agreementConcluded claimLodged treatmentAfforded : Date) : Bool :=
  if agreementConcluded < transitionalDate then
    decide (transitionalDate < claimLodged) && decide (transitionalDate < treatmentAfforded)
  else true

/-- Art. 24: under a pre-17 September 2014 agreement, a claim lodged exactly on 17 September 2014
is not covered (the lodging must be after that date). -/
theorem art24_lodged_on_the_date_not_covered :
    art24Applies ⟨2014, 3, 1⟩ transitionalDate ⟨2014, 10, 1⟩ = false := by
  decide

/-- Art. 24: under a pre-17 September 2014 agreement, a claim lodged and treatment afforded
both after 17 September 2014 are covered. -/
theorem art24_after_the_date_covered :
    art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 18⟩ ⟨2014, 10, 1⟩ = true := by
  decide

/-- Art. 24 (counterexample): treatment afforded before 17 September 2014 is never covered under
an old agreement, however late the claim. -/
theorem art24_old_treatment_not_covered :
    art24Applies ⟨2014, 3, 1⟩ ⟨2014, 9, 18⟩ ⟨2014, 9, 17⟩ = false := by
  decide

end EuLaw.Trade.ISDSFinancialResponsibility
