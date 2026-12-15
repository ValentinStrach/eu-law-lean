import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Comitology
import EuLawLean.Trade.AntiCoercion
import EuLawLean.Trade.TradeBarriers

/-!
# Regulation (EU) No 654/2014: the Trade Enforcement Regulation

Regulation (EU) No 654/2014 of the European Parliament and of the Council of 15 May 2014
concerning the exercise of the Union's rights for the application and enforcement of
international trade rules (OJ L 189, 27.6.2014, p. 50).
ELI: http://data.europa.eu/eli/reg/2014/654/oj

Version used: consolidated text 02014R0654-20210213, which includes the two amending acts
recorded by CELLAR, Regulation (EU) 2015/1843 (M1, OJ L 272, 16.10.2015, p. 1) and Regulation
(EU) 2021/167 (M2, OJ L 49, 12.2.2021, p. 1), and the corrigendum OJ L 243, 18.9.2015, p. 14.
No later amending act is recorded. The changes of 2021/167 are identified from the M2 markers
of the consolidated text (the text of 2021/167 itself was not read): Art. 1(b), Art. 2(b),
Art. 3(aa), (ba) and (d), Art. 4(2)(ba) and (d), Art. 5(1)(ba), (bb), 5(1a), 5(1b), Art. 6(3),
Art. 7(2)(c), Art. 9(1), (1a) and Art. 10. Art. 11 (amendment of Regulation (EC) No 3286/94) is
shown as deleted by M1 (2015/1843, which repealed Regulation 3286/94: see
`EuLaw.Trade.TradeBarriers`).

## Checked figures and rules

* Art. 1: two aims: responding to breaches of international trade rules by third countries and
  rebalancing concessions when the treatment of Union goods or services is altered.
* Art. 2(a): "country" is any State or separate customs territory. Art. 2(c): the level of
  nullification or impairment includes any adverse economic impact of the third country measure.
  Art. 2(d): "mandatory price penalty".
* Art. 3: six grounds: (a) WTO dispute with DSB authorisation; (aa) WTO panel report upholding
  Union claims where the appeal under Art. 17 DSU cannot be completed and the third country has
  not agreed to interim appeal arbitration under Art. 25 DSU; (b) adjudication under other
  (regional or bilateral) agreements; (ba) disputes under other agreements where adjudication is
  impossible because the third country does not take the necessary steps; (c) rebalancing after
  a third country safeguard (Art. 8 WTO Agreement on Safeguards or safeguard provisions of other
  agreements); (d) modification of concessions under Art. XXVIII GATT 1994 or Art. XXI GATS
  without agreed compensatory adjustments. Points (aa) and (ba) were inserted by 2021/167, in
  force on 13 February 2021.
  Difference with the brief: the text of Art. 3 does not mention trade and sustainable
  development chapters. Points (b) and (ba) cover "other international trade agreements,
  including regional or bilateral agreements" in general; there is no separate ground for
  sustainable development chapters.
* Art. 4(1): where action is necessary to safeguard the Union's interests in an Art. 3 case,
  the Commission adopts implementing acts (examination procedure, Art. 8(2)).
* Art. 4(2): level of the measures: (a) not above the level authorised by the DSB; (b) not
  above the nullification or impairment determined by the Commission or by arbitration; (ba) for
  Art. 3(aa) and (ba), not above the nullification or impairment of the Union's commercial
  interests; (c) safeguards: substantially equivalent; (d) Art. XXVIII GATT or Art. XXI GATS:
  substantially equivalent.
* Art. 4(3): five criteria: (a) effectiveness in inducing compliance; (b) relief for Union
  operators; (c) alternative sources of supply; (d) no disproportionate administrative
  complexity and costs; (e) criteria of the international agreement.
  Difference with the brief: the words "effective, dissuasive and proportionate" do not appear.
  Proportionality is expressed by the level rules of Art. 4(2) and criterion 4(3)(d);
  effectiveness is criterion 4(3)(a); "dissuasive" is not in the text.
* Art. 5(1): measures: (a) customs duties and charges; (b) quantitative restrictions; (ba)
  services; (bb) intellectual property rights granted by a Union institution or agency and valid
  throughout the Union, against right-holders who are nationals of the third country (both
  inserted by 2021/167); (c) public procurement: (i) exclusion of suppliers established in and
  operating from the third country and/or of tenders whose total value is made up of more than
  50 % of goods or services originating there; (ii) a mandatory price penalty.
* Art. 5(1a): services measures follow a three-step hierarchy, each step only where no measure
  of the previous step is available.
* Art. 5(1b): services and IP measures: (a) information gathering under Art. 9(1a); (b) review
  six months after the date of application and at intervals of 12 months thereafter; (c)
  evaluation report six months after their termination.
* Art. 5(2): procurement measures include thresholds above which they apply, determine sectors
  and contracting authorities listed by Member State.
* Art. 6(1): origin of goods under Regulation (EEC) No 2913/92. Art. 6(2): origin of services
  by the provider; for legal persons with a commercial presence in the Union but without a direct
  and effective link, look-through to the owners (more than 50 % of the equity) or controllers
  (power to name a majority of the directors or otherwise legally direct). Art. 6(3):
  "nationals" as in Art. 1(3) TRIPS.
* Art. 7(1): on adequate and proportionate compensation, the Commission may suspend the act in
  the cases of "Article 3(1)(a) and (b)", for the compensation period.
* Art. 7(2): the Commission shall repeal the act (a) on compliance or a mutually satisfactory
  solution; (b) for safeguards, when the safeguard is withdrawn or expires or on compensation;
  (c) for Art. XXVIII GATT or Art. XXI GATS, on compensation.
* Art. 7(3): amendments subject to Art. 4(2) and (3). Art. 7(4): on imperative grounds of
  urgency, immediately applicable acts under Art. 8(3).
* Art. 8(2): examination procedure; where the committee delivers no opinion, the Commission
  shall not adopt the draft. Art. 8(3): Art. 8 of Regulation 182/2011 with its Art. 5.
* Art. 9(1): notice in the Official Journal or other public means, indicating the period for
  input. Art. 9(1a): consultation for services and IP measures on (a) impact, (b) interaction
  with national rules, (c) administrative burden. Art. 9(2) to (6): purpose limitation and
  confidentiality.
* Art. 10(1): review no later than one year after 13 February 2021. Art. 10(2): review on
  additional IP measures. Difference with the brief: Art. 10 is the review clause, not a
  consultation clause; consultation is Art. 9.
* Art. 11: deleted (M1).
* Art. 12: entry into force on the twentieth day following publication (27.6.2014), so on
  17 July 2014.

## Case law (read on CELLAR in this run)

* C-811/23 P, Commission v Zippo Manufacturing and Others (29 January 2026): a rebalancing
  regulation adopted under Art. 3(c) and Art. 4(1) defines the products concerned in a general
  and abstract manner and is an act of general application, even where the Commission identified
  the undertakings concerned (paragraph 73); undertakings cannot rely on a right to be heard in
  the absence of an express provision of Regulation 654/2014 (paragraph 100). The judgment of
  the General Court in T-402/20 was set aside and the case referred back. It concerned a 2020
  act, under Art. 9 before 2021/167; it is not applied here to Art. 9(1a).
* C-297/23 P, Harley-Davidson Europe and Neovia Logistics v Commission (21 November 2024): appeal
  dismissed. The case concerns the non-preferential origin of goods subject to additional duties
  adopted under this Regulation (Implementing Regulation 2018/886); the decisive test under
  Art. 33 of Delegated Regulation 2015/2446 is the principal or dominant purpose of the
  operation (paragraph 61). It is context for Art. 6(1) only and is not modelled.

Pending proposals were not checked against their text; none is modelled.

## Reuse

Regulation 1182/71 (`EuLaw.Time.Reg1182_71`) for the Art. 10 deadline, `Date.addMonths` for the
Art. 5(1b) schedule, `EuLaw.Institutions.Comitology` for Art. 8, `OfficialJournal` for Art. 12,
`AntiCoercion.tenderExcluded` as a cross-check of the 50 % procurement test, and
`TradeBarriers` (Regulation 2015/1843, which itself imports `Trade.Timeline`) for the route of
commercial policy measures. `Trade.Measures` and `Trade.Timeline` model Regulation 2016/1036
(anti-dumping) and have no rule that this Regulation repeats.

## Assumptions

* Art. 3: each ground is a Boolean finding; "authorised", "cannot be completed" and
  "non-cooperation" are inputs.
* Art. 4(2): levels are amounts in cents per year; "substantially equivalent" is modelled as a
  difference within a tolerance given as a parameter in the same unit (the text sets none).
* Art. 4(3): the criteria are assessed qualitatively; only the fact that all five were
  considered is modelled.
* Art. 5(1)(c)(i): "more than 50 %" is strict: a tender of exactly half third-country content is
  not excluded on that ground.
* Art. 5(2)(a): the threshold is compared with the estimated value of the contract, "above"
  being strict.
* Art. 5(1)(c)(ii): the penalty is a percentage (basis points) added to the price of the whole
  tender of a third-country supplier, or of the third-country part of other tenders, for
  evaluation purposes.
* Art. 5(1b)(b): the reviews fall six months after the date of application and then 12 months
  after each previous review, computed with `Date.addMonths`.
* Art. 6(2)(b)(i): where the legal person has no substantive business operations in the country
  of constitution, the text gives no origin (no look-through): the result is empty.
* Art. 6(2) last subparagraph: owners and controllers may be of different countries; both are
  returned.
* Art. 7(1): the reference to "Article 3(1)(a) and (b)" is read as Art. 3 points (a) and (b)
  only (Art. 3 has no paragraph 1); points (aa) and (ba) are not included.
* Art. 7(2)(a) is applied to all dispute grounds (Art. 3(a), (aa), (b) and (ba)).
* Art. 10(1): the review deadline is computed with Regulation 1182/71 from 13 February 2021,
  including the Art. 3(4) extension to the next working day.
* Regulation 2021/167 entered into force on 13 February 2021, the day following its publication
  (date of the consolidated version and of Art. 10(1)).
-/

namespace EuLaw.Trade.Enforcement

open EuLaw.Time EuLaw.Time.Reg1182_71 EuLaw.Institutions

/-! ## Dates (Art. 12, Regulation 2021/167) -/

/-- Art. 12: publication in OJ L 189 of 27 June 2014. -/
def published : Date := ⟨2014, 6, 27⟩

/-- Art. 12: entry into force on 17 July 2014. -/
def inForce : Date := ⟨2014, 7, 17⟩

/-- Art. 12: the twentieth day following publication is 17 July 2014. -/
theorem art12_inForce : OfficialJournal.entryIntoForce published none = inForce := by decide

/-- Arts. 3(aa), (ba), 5(1)(ba), (bb): publication of Regulation 2021/167 (OJ L 49, 12.2.2021). -/
def amend2021Published : Date := ⟨2021, 2, 12⟩

/-- Arts. 3(aa), (ba), 10(1): entry into force of Regulation 2021/167, 13 February 2021. -/
def amend2021InForce : Date := ⟨2021, 2, 13⟩

/-- Art. 10(1): 13 February 2021 is the day following the publication of 2021/167. -/
theorem amend2021_dayFollowing :
    OfficialJournal.entryIntoForce amend2021Published (some .dayFollowing) = amend2021InForce := by
  decide

/-! ## Subject matter and definitions (Arts. 1, 2) -/

/-- Art. 1: the two aims of the Regulation. -/
inductive Objective where
  /-- Art. 1(a): responding to breaches of international trade rules by third countries. -/
  | respondToBreach
  /-- Art. 1(b): rebalancing concessions or other obligations. -/
  | rebalance
  deriving DecidableEq, Repr

/-- Art. 2(a): a country is any State or separate customs territory (identified by a code). -/
abbrev Country := String

/-! ## Scope (Art. 3) -/

/-- Art. 3: the cases in which the Regulation applies. -/
inductive Ground where
  /-- Art. 3(a): WTO dispute, suspension authorised by the Dispute Settlement Body. -/
  | wtoAuthorised
  /-- Art. 3(aa): WTO panel report, appeal cannot be completed, no interim appeal arbitration. -/
  | wtoAppealBlocked
  /-- Art. 3(b): adjudication under other international trade agreements. -/
  | otherAgreementAdjudicated
  /-- Art. 3(ba): adjudication impossible under other agreements for non-cooperation. -/
  | otherAgreementBlocked
  /-- Art. 3(c): rebalancing after a third country safeguard measure. -/
  | safeguardRebalancing
  /-- Art. 3(d): modification of concessions under Art. XXVIII GATT 1994 or Art. XXI GATS. -/
  | concessionModification
  deriving DecidableEq, Repr

/-- Art. 3: every ground. -/
def Ground.all : List Ground :=
  [.wtoAuthorised, .wtoAppealBlocked, .otherAgreementAdjudicated, .otherAgreementBlocked,
    .safeguardRebalancing, .concessionModification]

/-- Art. 3: the list of grounds is complete. -/
theorem Ground.mem_all (g : Ground) : g ∈ Ground.all := by cases g <;> decide

/-- Art. 3: the point of Art. 3 for each ground. -/
def Ground.point : Ground → String
  | .wtoAuthorised => "a"
  | .wtoAppealBlocked => "aa"
  | .otherAgreementAdjudicated => "b"
  | .otherAgreementBlocked => "ba"
  | .safeguardRebalancing => "c"
  | .concessionModification => "d"

/-- Art. 3(aa), (ba): the grounds inserted by Regulation 2021/167. -/
def Ground.inserted2021 : Ground → Bool
  | .wtoAppealBlocked | .otherAgreementBlocked => true
  | _ => false

/-- Art. 3: grounds (a), (aa), (b), (ba) concern trade disputes. -/
def Ground.isDispute : Ground → Bool
  | .wtoAuthorised | .wtoAppealBlocked | .otherAgreementAdjudicated | .otherAgreementBlocked => true
  | .safeguardRebalancing | .concessionModification => false

/-- Art. 1: dispute grounds serve the response to breaches, the others rebalancing. -/
def Ground.objective (g : Ground) : Objective :=
  if g.isDispute then .respondToBreach else .rebalance

/-- Art. 3(aa), (ba): a ground inserted by 2021/167 is available only from 13 February 2021. -/
def Ground.availableOn (g : Ground) (d : Date) : Bool :=
  !g.inserted2021 || decide (amend2021InForce.toDays ≤ d.toDays)

/-- Art. 3: findings that trigger the grounds. -/
structure Facts where
  /-- Art. 3(a): the DSB authorised the Union to suspend concessions. -/
  dsbAuthorisation : Bool := false
  /-- Art. 3(aa): a WTO panel report upholds the Union's claims in whole or in part. -/
  panelUpholdsUnionClaims : Bool := false
  /-- Art. 3(aa): the appeal under Art. 17 DSU cannot be completed. -/
  appealCannotBeCompleted : Bool := false
  /-- Art. 3(aa): the third country agreed to interim appeal arbitration under Art. 25 DSU. -/
  interimAppealArbitrationAgreed : Bool := false
  /-- Art. 3(b): after adjudication, the Union has the right to suspend under another
  international trade agreement. -/
  otherAgreementRightToSuspend : Bool := false
  /-- Art. 3(ba): adjudication under another agreement is not possible because the third country
  does not take the necessary steps (including undue delay amounting to non-cooperation). -/
  otherAgreementNonCooperation : Bool := false
  /-- Art. 3(c): a third country applies a safeguard measure giving a right to rebalancing. -/
  thirdCountrySafeguard : Bool := false
  /-- Art. 3(d): a WTO member modifies concessions or commitments (Art. XXVIII GATT 1994 or
  Art. XXI GATS). -/
  concessionsModified : Bool := false
  /-- Art. 3(d): compensatory adjustments have been agreed. -/
  compensatoryAdjustmentsAgreed : Bool := false
  /-- Art. 3(d): the modification concerns services. -/
  servicesConcerned : Bool := false
  /-- Art. 3(d): for services, compensatory adjustments are made in conformity with the findings
  of the arbitration under Art. XXI GATS. -/
  servicesAdjustmentsConform : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3: whether the findings meet the conditions of a ground. -/
def Ground.holds (f : Facts) : Ground → Bool
  | .wtoAuthorised => f.dsbAuthorisation
  | .wtoAppealBlocked =>
    f.panelUpholdsUnionClaims && f.appealCannotBeCompleted && !f.interimAppealArbitrationAgreed
  | .otherAgreementAdjudicated => f.otherAgreementRightToSuspend
  | .otherAgreementBlocked => f.otherAgreementNonCooperation
  | .safeguardRebalancing => f.thirdCountrySafeguard
  | .concessionModification =>
    f.concessionsModified && !f.compensatoryAdjustmentsAgreed &&
      (!f.servicesConcerned || !f.servicesAdjustmentsConform)

/-- Art. 3: the Regulation applies on day `d` on ground `g`. -/
def inScope (d : Date) (f : Facts) (g : Ground) : Bool := g.availableOn d && g.holds f

/-- Art. 3: the Regulation applies on some ground. -/
def anyGround (d : Date) (f : Facts) : Bool := Ground.all.any (inScope d f)

/-- Art. 3(aa): agreement to interim appeal arbitration excludes the blocked-appeal ground. -/
theorem mpia_excludes_aa (f : Facts) (h : f.interimAppealArbitrationAgreed = true) :
    Ground.wtoAppealBlocked.holds f = false := by
  simp [Ground.holds, h]

/-- Art. 3(aa): a favourable panel report alone does not suffice; the appeal must be blocked. -/
theorem aa_needs_blocked_appeal (f : Facts) (h : f.appealCannotBeCompleted = false) :
    Ground.wtoAppealBlocked.holds f = false := by
  simp [Ground.holds, h]

/-- Art. 3(aa), (ba): the 2021 grounds are not available before 13 February 2021. -/
theorem inserted_not_before (g : Ground) (d : Date) (hg : g.inserted2021 = true)
    (hd : d.toDays < amend2021InForce.toDays) : g.availableOn d = false := by
  simp only [Ground.availableOn, hg, Bool.not_true, Bool.false_or, decide_eq_false_iff_not]
  omega

/-- Art. 3: once available, a ground stays available. -/
theorem availableOn_mono (g : Ground) {d e : Date} (hde : d ≤ e) (h : g.availableOn d = true) :
    g.availableOn e = true := by
  have h1 : d.toDays ≤ e.toDays := hde
  cases hg : g.inserted2021 with
  | false => simp [Ground.availableOn, hg]
  | true =>
    simp only [Ground.availableOn, hg, Bool.not_true, Bool.false_or, decide_eq_true_eq] at h ⊢
    omega

/-- Art. 3: the original grounds (a), (b), (c), (d) are available on any day. -/
theorem original_always (g : Ground) (hg : g.inserted2021 = false) (d : Date) :
    g.availableOn d = true := by
  simp [Ground.availableOn, hg]

/-- Art. 3(d): agreed compensatory adjustments exclude the ground. -/
theorem d_excluded_by_adjustments (f : Facts) (h : f.compensatoryAdjustmentsAgreed = true) :
    Ground.concessionModification.holds f = false := by
  simp [Ground.holds, h]

/-! ## Exercise of the Union's rights (Art. 4) -/

/-- Art. 4(1): the Commission adopts an implementing act where an Art. 3 case exists and action
is necessary to safeguard the Union's interests. -/
def mayAdoptAct (d : Date) (f : Facts) (g : Ground) (actionNecessary : Bool) : Bool :=
  inScope d f g && actionNecessary

/-- Art. 4(2): the rule fixing the level of the measures. -/
inductive LevelRule where
  /-- Art. 4(2)(a): not above the level authorised by the DSB. -/
  | notAboveDsbLevel
  /-- Art. 4(2)(b): not above the nullification or impairment determined by the Commission or
  by arbitration. -/
  | notAboveNullification
  /-- Art. 4(2)(ba): not above the nullification or impairment of the Union's commercial
  interests. -/
  | notAboveCommercialImpairment
  /-- Art. 4(2)(c), (d): substantially equivalent. -/
  | substantiallyEquivalent
  deriving DecidableEq, Repr

/-- Art. 4(2): the level rule for each ground. -/
def Ground.levelRule : Ground → LevelRule
  | .wtoAuthorised => .notAboveDsbLevel
  | .otherAgreementAdjudicated => .notAboveNullification
  | .wtoAppealBlocked | .otherAgreementBlocked => .notAboveCommercialImpairment
  | .safeguardRebalancing | .concessionModification => .substantiallyEquivalent

/-- Art. 4(2): the level of the measures (`level`) complies with the rule, given the reference
level (`reference`: DSB level, nullification or impairment, or concessions affected) and, for
substantial equivalence, a tolerance in the same unit. -/
def levelOk (g : Ground) (reference level tolerance : Nat) : Bool :=
  match g.levelRule with
  | .substantiallyEquivalent => decide (level ≤ reference + tolerance) && decide (reference ≤ level + tolerance)
  | _ => decide (level ≤ reference)

/-- Art. 4(2)(a), (b), (ba): under a ceiling, the measures never exceed the reference level. -/
theorem levelOk_cap_le (g : Ground) (hg : g.levelRule ≠ .substantiallyEquivalent)
    (r l t : Nat) (h : levelOk g r l t = true) : l ≤ r := by
  cases g <;> simp_all [levelOk, Ground.levelRule]

/-- Art. 4(2)(a), (b), (ba): under a ceiling, a lower level also complies. -/
theorem levelOk_cap_anti (g : Ground) (hg : g.levelRule ≠ .substantiallyEquivalent)
    (r l l' t : Nat) (hl : l' ≤ l) (h : levelOk g r l t = true) : levelOk g r l' t = true := by
  cases g <;> simp_all [levelOk, Ground.levelRule] <;> omega

/-- Art. 4(2)(c), (d): counterexample: substantial equivalence is not a ceiling; a measure far
below the level of the concessions affected does not comply. -/
theorem substEq_not_downward_closed :
    levelOk .safeguardRebalancing 1000 1000 0 = true ∧
      levelOk .safeguardRebalancing 1000 500 0 = false := by decide

/-- Art. 4(2)(c), (d): with no tolerance, substantial equivalence means equality. -/
theorem substEq_zero_tolerance (g : Ground) (hg : g.levelRule = .substantiallyEquivalent)
    (r l : Nat) (h : levelOk g r l 0 = true) : l = r := by
  cases g <;> simp_all [levelOk, Ground.levelRule] <;> omega

/-- Art. 4(2)(c), (d): a measure equal to the reference level always complies. -/
theorem substEq_exact (g : Ground) (r t : Nat) : levelOk g r r t = true := by
  cases g <;> simp [levelOk, Ground.levelRule] <;> omega

/-- Art. 4(3): the criteria for determining the measures. -/
inductive Criterion where
  /-- Art. 4(3)(a): effectiveness in inducing compliance of third countries. -/
  | effectiveness
  /-- Art. 4(3)(b): potential to provide relief to Union economic operators. -/
  | relief
  /-- Art. 4(3)(c): availability of alternative sources of supply. -/
  | alternativeSupply
  /-- Art. 4(3)(d): avoidance of disproportionate administrative complexity and costs. -/
  | administrativeCost
  /-- Art. 4(3)(e): specific criteria of the international trade agreement. -/
  | agreementCriteria
  deriving DecidableEq, Repr

/-- Art. 4(3): every criterion. -/
def Criterion.all : List Criterion :=
  [.effectiveness, .relief, .alternativeSupply, .administrativeCost, .agreementCriteria]

/-- Art. 4(3): the list of criteria is complete. -/
theorem Criterion.mem_all (c : Criterion) : c ∈ Criterion.all := by cases c <;> decide

/-- Art. 4(3): all five criteria were taken into account. -/
def criteriaConsidered (considered : List Criterion) : Bool :=
  Criterion.all.all (fun c => decide (c ∈ considered))

/-- Art. 4(2), 4(3), 7(3): a measure (or an amendment under Art. 7(3)) respects the level rule
and the criteria. -/
def measureLawful (g : Ground) (reference level tolerance : Nat) (considered : List Criterion) :
    Bool :=
  levelOk g reference level tolerance && criteriaConsidered considered

/-! ## Commercial policy measures (Art. 5) -/

/-- Art. 5(1): the types of commercial policy measures. -/
inductive MeasureType where
  /-- Art. 5(1)(a): suspension of tariff concessions, new or increased customs duties, or
  additional charges on imports or exports. -/
  | customsDuties
  /-- Art. 5(1)(b): quantitative restrictions through quotas, licences or other measures. -/
  | quantitativeRestrictions
  /-- Art. 5(1)(ba): suspension of obligations and restrictions on trade in services. -/
  | services
  /-- Art. 5(1)(bb): suspension of obligations on trade-related aspects of IP rights. -/
  | intellectualProperty
  /-- Art. 5(1)(c)(i): exclusion from public procurement. -/
  | procurementExclusion
  /-- Art. 5(1)(c)(ii): mandatory price penalty in public procurement. -/
  | procurementPricePenalty
  deriving DecidableEq, Repr

/-- Art. 5(1): every type of measure. -/
def MeasureType.all : List MeasureType :=
  [.customsDuties, .quantitativeRestrictions, .services, .intellectualProperty,
    .procurementExclusion, .procurementPricePenalty]

/-- Art. 5(1): the list of measures is complete. -/
theorem MeasureType.mem_all (m : MeasureType) : m ∈ MeasureType.all := by cases m <;> decide

/-- Art. 5(1)(ba), (bb): the measures inserted by Regulation 2021/167. -/
def MeasureType.inserted2021 : MeasureType → Bool
  | .services | .intellectualProperty => true
  | _ => false

/-- Art. 5(1)(ba), (bb): services and IP measures are available only from 13 February 2021. -/
def MeasureType.availableOn (m : MeasureType) (d : Date) : Bool :=
  !m.inserted2021 || decide (amend2021InForce.toDays ≤ d.toDays)

/-- Art. 5(1b)(a), 9(1a): services and IP measures require the information-gathering exercise
with stakeholder consultation. -/
def MeasureType.needsConsultation (m : MeasureType) : Bool := m.inserted2021

/-- Art. 5(1)(c), 5(2): the procurement measures. -/
def MeasureType.isProcurement : MeasureType → Bool
  | .procurementExclusion | .procurementPricePenalty => true
  | _ => false

/-- Art. 5(1)(ba): services measures could not be adopted before 2021/167. -/
theorem services_not_before_2021 (d : Date) (hd : d.toDays < amend2021InForce.toDays) :
    MeasureType.services.availableOn d = false := by
  simp only [MeasureType.availableOn, MeasureType.inserted2021, Bool.not_true, Bool.false_or,
    decide_eq_false_iff_not]
  omega

/-- Art. 5(1)(bb): an intellectual property right. -/
structure IPRight where
  /-- Art. 5(1)(bb): granted by a Union institution or agency. -/
  grantedByUnionBody : Bool
  /-- Art. 5(1)(bb): valid throughout the Union. -/
  validThroughoutUnion : Bool
  /-- Art. 5(1)(bb), 6(3): the right-holder is a national of the third country concerned, in the
  sense of Art. 1(3) TRIPS. -/
  holderThirdCountryNational : Bool
  deriving DecidableEq, Repr

/-- Art. 5(1)(bb): an IP measure may cover the right. -/
def ipMeasureMayCover (r : IPRight) : Bool :=
  r.grantedByUnionBody && r.validThroughoutUnion && r.holderThirdCountryNational

/-- Art. 5(1)(bb): rights granted by national offices are outside IP measures. -/
theorem national_rights_outside (r : IPRight) (h : r.grantedByUnionBody = false) :
    ipMeasureMayCover r = false := by
  simp [ipMeasureMayCover, h]

/-- Art. 5(1a): the steps of the hierarchy for services measures. -/
inductive ServicesStep where
  /-- Art. 5(1a)(a): services requiring an authorisation valid throughout the Union based on
  secondary legislation. -/
  | unionAuthorisation
  /-- Art. 5(1a)(b): other services in areas of extensive Union legislation. -/
  | extensiveUnionLegislation
  /-- Art. 5(1a)(c): measures shown by the Art. 9(1a) exercise not to impose a disproportionate
  burden on national administration. -/
  | noDisproportionateBurden
  deriving DecidableEq, Repr

/-- Art. 5(1a): the step may be used given whether measures of steps (a) and (b) are available
and whether the information gathering demonstrated no disproportionate burden. -/
def stepPermitted (aAvailable bAvailable cDemonstrated : Bool) : ServicesStep → Bool
  | .unionAuthorisation => aAvailable
  | .extensiveUnionLegislation => !aAvailable && bAvailable
  | .noDisproportionateBurden => !aAvailable && !bAvailable && cDemonstrated

/-- Art. 5(1a): at most one step of the hierarchy is open at a time. -/
theorem stepPermitted_exclusive (a b c : Bool) (s t : ServicesStep)
    (hs : stepPermitted a b c s = true) (ht : stepPermitted a b c t = true) : s = t := by
  cases s <;> cases t <;> cases a <;> cases b <;> simp_all [stepPermitted]

/-- Art. 5(1b)(b): the date of the `k`-th review (from 0) of a services or IP measure: six
months after the date of application, then every 12 months. -/
def reviewDate (application : Date) : Nat → Date
  | 0 => application.addMonths 6
  | k + 1 => (reviewDate application k).addMonths 12

/-- Helper for Art. 5(1b)(b): review dates are valid dates. -/
theorem reviewDate_valid {a : Date} (ha : a.Valid) (k : Nat) : (reviewDate a k).Valid := by
  induction k with
  | zero => exact Date.addMonths_valid ha 6
  | succ k ih => exact Date.addMonths_valid ih 12

/-- Art. 5(1b)(b): the first review does not precede the date of application. -/
theorem application_le_firstReview {a : Date} (ha : a.Valid) :
    a.toDays ≤ (reviewDate a 0).toDays :=
  Date.toDays_le_addMonths ha 6

/-- Art. 5(1b)(b): the reviews come in order. -/
theorem reviewDate_le_succ {a : Date} (ha : a.Valid) (k : Nat) :
    (reviewDate a k).toDays ≤ (reviewDate a (k + 1)).toDays :=
  Date.toDays_le_addMonths (reviewDate_valid ha k) 12

/-- Art. 5(1b)(c): the evaluation report is due six months after the termination. -/
def evaluationReportDate (termination : Date) : Date := termination.addMonths 6

/-- Art. 5(1b)(c): the report does not precede the termination. -/
theorem termination_le_report {t : Date} (ht : t.Valid) :
    t.toDays ≤ (evaluationReportDate t).toDays :=
  Date.toDays_le_addMonths ht 6

/-- Art. 5(1)(c): a tender in a public procurement procedure; amounts in cents. -/
structure Tender where
  /-- Art. 5(1)(c)(i), (ii): the supplier is established in and operating from the third
  country concerned. -/
  supplierFromThirdCountry : Bool
  /-- Art. 5(1)(c)(i): total value of the tender. -/
  value : Nat
  /-- Art. 5(1)(c)(i), (ii): value of the goods or services originating in the third country. -/
  thirdCountryContent : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1)(c)(i): more than 50 % of the total value originates in the third country. -/
def contentAboveHalf (content value : Nat) : Bool := decide (2 * content > value)

/-- Art. 5(1)(c)(i): the 50 % test agrees with the Anti-Coercion Instrument's tender test
(Regulation 2023/2675, Annex I point 4(a)) for content in basis points. -/
theorem contentAboveHalf_eq_antiCoercion (c : Nat) :
    contentAboveHalf c 10000 = AntiCoercion.tenderExcluded c 5000 := by
  simp only [contentAboveHalf, AntiCoercion.tenderExcluded]
  by_cases h : c > 5000
  · have h2 : 2 * c > 10000 := by omega
    simp [h, h2]
  · have h2 : ¬ 2 * c > 10000 := by omega
    simp [h, h2]

/-- Art. 5(1)(c)(i): the tender may be excluded by an exclusion measure. -/
def exclusionCovers (t : Tender) : Bool :=
  t.supplierFromThirdCountry || contentAboveHalf t.thirdCountryContent t.value

/-- Art. 5(2)(a): the procurement measure applies above the threshold set in the act. -/
def aboveThreshold (estimatedValue threshold : Nat) : Bool := decide (estimatedValue > threshold)

/-- Art. 5(1)(c)(i), 5(2)(a): the tender is excluded. -/
def excluded (t : Tender) (estimatedValue threshold : Nat) : Bool :=
  aboveThreshold estimatedValue threshold && exclusionCovers t

/-- Art. 5(1)(c)(i): a Union supplier with exactly half third-country content is not excluded. -/
theorem exactly_half_not_excluded (v e th : Nat) :
    excluded ⟨false, 2 * v, v⟩ e th = false := by
  simp [excluded, exclusionCovers, contentAboveHalf]

/-- Art. 5(1)(c)(ii): the part of the tender on which the price penalty is applied: the whole
tender of a third-country supplier, otherwise the third-country part. -/
def penaltyBase (t : Tender) : Nat :=
  if t.supplierFromThirdCountry then t.value else t.thirdCountryContent

/-- Art. 2(d), 5(1)(c)(ii): the price used for evaluation after a penalty in basis points. -/
def evaluatedPrice (t : Tender) (penaltyBp : Nat) : Nat :=
  t.value + penaltyBase t * penaltyBp / 10000

/-- Art. 2(d): the penalty only increases the price. -/
theorem value_le_evaluatedPrice (t : Tender) (p : Nat) : t.value ≤ evaluatedPrice t p :=
  Nat.le_add_right _ _

/-- Art. 2(d), 5(1)(c)(ii): a higher penalty rate never lowers the evaluated price. -/
theorem evaluatedPrice_mono (t : Tender) {p q : Nat} (h : p ≤ q) :
    evaluatedPrice t p ≤ evaluatedPrice t q := by
  unfold evaluatedPrice
  apply Nat.add_le_add_left
  apply Nat.div_le_div_right
  exact Nat.mul_le_mul_left _ h

/-- Art. 5(1)(c)(ii): a Union supplier offering no third-country content is unaffected. -/
theorem union_tender_unaffected (v p : Nat) : evaluatedPrice ⟨false, v, 0⟩ p = v := by
  simp [evaluatedPrice, penaltyBase]

/-! ## Rules of origin (Art. 6) -/

/-- Art. 6(2)(a): a country is the origin of a service provided by a natural person who is a
national of it or has a right of permanent residence there. -/
def naturalPersonOrigin (nationality : Country) (permanentResidence : Option Country)
    (c : Country) : Bool :=
  c == nationality || permanentResidence == some c

/-- Art. 6(2)(b): a legal person providing a service. -/
structure LegalPerson where
  /-- Art. 6(2)(b)(i): country of constitution or organisation. -/
  constitutedIn : Country
  /-- Art. 6(2)(b)(i): substantive business operations in that country. -/
  substantiveOpsThere : Bool
  /-- Art. 6(2)(b)(ii): the service is provided through a commercial presence in the Union. -/
  commercialPresenceInUnion : Bool
  /-- Art. 6(2)(b)(ii): Member State of establishment. -/
  establishedIn : Country
  /-- Art. 6(2)(b)(ii): substantive business operations with a direct and effective link with
  the economy of that Member State. -/
  effectiveLink : Bool
  /-- Art. 6(2) last subparagraph: equity interest (basis points) beneficially owned by persons
  of each country. -/
  equity : List (Country × Nat)
  /-- Art. 6(2) last subparagraph: country whose persons can name a majority of the directors or
  otherwise legally direct its actions. -/
  controller : Option Country
  deriving DecidableEq, Repr

/-- Art. 6(2) last subparagraph: "owned" means more than 50 % of the equity. -/
def ownedBy (equityBp : Nat) : Bool := decide (equityBp > 5000)

/-- Art. 6(2) last subparagraph: exactly 50 % of the equity is not ownership. -/
theorem half_not_owned : ownedBy 5000 = false := by decide

/-- Art. 6(2): the country whose persons own the legal person, if any. -/
def LegalPerson.owner (l : LegalPerson) : Option Country :=
  (l.equity.find? (fun p => ownedBy p.2)).map (·.1)

/-- Art. 6(2) second subparagraph: look-through to the owners and controllers. -/
def LegalPerson.lookThrough (l : LegalPerson) : List Country :=
  l.owner.toList ++ l.controller.toList

/-- Art. 6(2)(b): the origin of the service provided by a legal person (empty where the text
gives none). -/
def LegalPerson.origin (l : LegalPerson) : List Country :=
  if l.commercialPresenceInUnion then
    if l.effectiveLink then [l.establishedIn] else l.lookThrough
  else if l.substantiveOpsThere then [l.constitutedIn] else []

/-- Art. 6(2)(b)(ii): a Union establishment with an effective link has the origin of the
Member State. -/
theorem origin_effectiveLink (l : LegalPerson) (h1 : l.commercialPresenceInUnion = true)
    (h2 : l.effectiveLink = true) : l.origin = [l.establishedIn] := by
  simp [LegalPerson.origin, h1, h2]

/-- Art. 6(2)(b)(i): without commercial presence and without substantive operations in the
country of constitution, no origin follows from the text (no look-through). -/
theorem origin_no_fallback (l : LegalPerson) (h1 : l.commercialPresenceInUnion = false)
    (h2 : l.substantiveOpsThere = false) : l.origin = [] := by
  simp [LegalPerson.origin, h1, h2]

/-! ## Suspension, modification and repeal (Art. 7) -/

/-- Art. 7: developments after the adoption of the implementing act. -/
structure Developments where
  /-- Art. 7(2)(a): the third country brings itself into compliance. -/
  compliance : Bool := false
  /-- Art. 7(2)(a): a mutually satisfactory solution has otherwise been reached. -/
  mutuallySatisfactorySolution : Bool := false
  /-- Art. 7(2)(b): the safeguard measure is withdrawn or expires. -/
  safeguardEnded : Bool := false
  /-- Art. 7(1), 7(2)(b), (c): adequate and proportionate compensation is accorded. -/
  compensation : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1): the Commission may suspend the act for the compensation period (grounds (a) and
(b) of Art. 3 only). -/
def maySuspend (g : Ground) (dev : Developments) : Bool :=
  dev.compensation && (g == .wtoAuthorised || g == .otherAgreementAdjudicated)

/-- Art. 7(2): the Commission shall repeal the act. -/
def mustRepeal (g : Ground) (dev : Developments) : Bool :=
  match g with
  | .wtoAuthorised | .wtoAppealBlocked | .otherAgreementAdjudicated | .otherAgreementBlocked =>
    dev.compliance || dev.mutuallySatisfactorySolution
  | .safeguardRebalancing => dev.safeguardEnded || dev.compensation
  | .concessionModification => dev.compensation

/-- Art. 7(2)(a): compliance by the third country forces repeal in every dispute case. -/
theorem compliance_repeal (g : Ground) (hg : g.isDispute = true) (dev : Developments)
    (h : dev.compliance = true) : mustRepeal g dev = true := by
  cases g <;> simp_all [mustRepeal, Ground.isDispute]

/-- Art. 7(1), 7(2): counterexample: compensation in a WTO dispute allows suspension but does not
force repeal, while compensation after a safeguard forces repeal. -/
theorem compensation_asymmetry :
    maySuspend .wtoAuthorised { compensation := true } = true ∧
      mustRepeal .wtoAuthorised { compensation := true } = false ∧
      mustRepeal .safeguardRebalancing { compensation := true } = true := by decide

/-- Art. 7(1): on the letter of the text, no suspension for the 2021 grounds (aa) and (ba). -/
theorem no_suspension_2021_grounds (g : Ground) (hg : g.inserted2021 = true)
    (dev : Developments) : maySuspend g dev = false := by
  cases g <;> simp_all [maySuspend, Ground.inserted2021]

/-- Art. 7(2): without any development, nothing forces repeal. -/
theorem no_repeal_without_development (g : Ground) : mustRepeal g {} = false := by
  cases g <;> rfl

/-- Arts. 7(1) to 7(3), 8: the procedure used for suspending, amending or repealing. -/
inductive Procedure where
  /-- Art. 8(2): examination procedure. -/
  | examination
  /-- Art. 8(3): immediately applicable acts (Art. 8 of Regulation 182/2011). -/
  | immediate
  deriving DecidableEq, Repr

/-- Art. 7(4): duly justified imperative grounds of urgency relating to the termination or
modification of the third country measure lead to immediately applicable acts. -/
def procedureFor (urgency : Bool) : Procedure := if urgency then .immediate else .examination

/-- Art. 7(4), 8(3): last day for submitting the immediately applicable act to the committee
(14 days, Art. 8(3) of Regulation 182/2011). -/
def urgentSubmissionDeadline (hol : List Date) (adoption : Date) : Nat :=
  Comitology.art8SubmissionDeadline hol adoption

/-- Art. 7(4), 8(3): last day of validity of an immediately applicable act (six months, Art. 8(2)
of Regulation 182/2011; this Regulation provides no other period). -/
def urgentValidityEnd (adoption : Date) : Nat := Comitology.art8ValidityEnd adoption

/-! ## Committee procedure (Art. 8) -/

/-- Art. 8(2) second subparagraph: the examination procedure in which "no opinion" bars adoption
(Art. 5(4)(b) of Regulation 182/2011). -/
def committeeContext : Comitology.Context := { noOpinionBars := true }

/-- Arts. 4(1), 7(1) to 7(3), 8(2): outcome of the committee vote on a draft implementing act. -/
def committeeOutcome (b : Ballot) : Comitology.Outcome :=
  Comitology.examinationOutcome committeeContext b

/-- Art. 8(2) second subparagraph: where the committee delivers no opinion, the Commission does
not adopt the draft. -/
theorem noOpinion_blocks (b : Ballot) (h : Comitology.examinationOpinion true b = .noOpinion) :
    (committeeOutcome b).rank = 0 :=
  Comitology.noOpinion_blocks_of_basicAct committeeContext b rfl h

/-- Art. 4(1): commercial policy measures recommended after an examination under the Trade
Barriers Regulation 2015/1843 (Art. 14(2) there) are adopted under Art. 207 TFEU and, as
appropriate, this Regulation. -/
theorem tradeBarriers_route :
    TradeBarriers.Step.decider .commercialPolicyMeasure = .art207OrReg654 := rfl

/-! ## Information gathering and confidentiality (Art. 9) -/

/-- Art. 9(1): the notice seeking information and views. -/
structure Notice where
  /-- Art. 9(1): published in the Official Journal or by other suitable public means. -/
  publicMeans : Bool
  /-- Art. 9(1): indicates the period within which input is to be submitted. -/
  indicatesPeriod : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1): the notice meets the requirements. -/
def Notice.ok (n : Notice) : Bool := n.publicMeans && n.indicatesPeriod

/-- Art. 9(1a): the topics on which the Commission seeks information for services and IP. -/
inductive ConsultationTopic where
  /-- Art. 9(1a)(a): impact on third country providers or right-holders and Union competitors,
  users or consumers. -/
  | impact
  /-- Art. 9(1a)(b): interaction with Member State regulations. -/
  | nationalRules
  /-- Art. 9(1a)(c): administrative burden. -/
  | administrativeBurden
  deriving DecidableEq, Repr

/-- Art. 9(1a): every topic. -/
def ConsultationTopic.all : List ConsultationTopic := [.impact, .nationalRules, .administrativeBurden]

/-- Art. 5(1b)(a), 9(1), 9(1a): the information gathering for measure `m` is complete. -/
def informationGatheringDone (m : MeasureType) (n : Notice)
    (consultedOn : List ConsultationTopic) : Bool :=
  n.ok && (!m.needsConsultation ||
    ConsultationTopic.all.all (fun c => decide (c ∈ consultedOn)))

/-- Art. 9(1a): a services measure needs the consultation; a public notice alone does not
suffice. -/
theorem services_need_consultation :
    informationGatheringDone .services ⟨true, true⟩ [] = false ∧
      informationGatheringDone .customsDuties ⟨true, true⟩ [] = true := by decide

/-- Art. 9(3): confidential information may be revealed only with the supplier's permission. -/
def mayReveal (confidential permission : Bool) : Bool := !confidential || permission

/-- Art. 9(4): a confidentiality request comes with a non-confidential summary or a statement of
why the information cannot be summarised. -/
def confidentialityRequestComplete (summary statementOfReasons : Bool) : Bool :=
  summary || statementOfReasons

/-- Art. 9(5): information may be disregarded where the request is not justified and the
supplier will neither make it public nor authorise its disclosure in generalised or summary
form. -/
def mayDisregard (requestJustified willingToDisclose : Bool) : Bool :=
  !requestJustified && !willingToDisclose

/-- Art. 9(6): Art. 9(2) to (5) do not preclude disclosure of general information, which must
respect the parties' legitimate interest in their business secrets. -/
def generalDisclosureOk (general revealsBusinessSecrets : Bool) : Bool :=
  general && !revealsBusinessSecrets

/-- Arts. 4(1), 9: C-811/23 P, paragraphs 73 and 100: an implementing act adopted under
Art. 4(1) that defines the products concerned in a general and abstract manner is an act of
general application; the Regulation confers no right to be heard, so undertakings have none,
even if the Commission identified them. -/
def individualRightToBeHeard (abstractProductDefinition _undertakingsIdentified : Bool) : Bool :=
  !abstractProductDefinition

/-- Arts. 4(1), 9: C-811/23 P, paragraph 73: identifying the undertakings concerned does not
create a right to be heard. -/
theorem identification_irrelevant (i : Bool) : individualRightToBeHeard true i = false := rfl

/-! ## Review (Art. 10) -/

/-- Art. 10(1): the date from which the review period runs, 13 February 2021. -/
def reviewReference : Date := ⟨2021, 2, 13⟩

/-- Art. 10(1): last day for the Commission's review report, one year after 13 February 2021
(Regulation 1182/71). -/
def reviewDeadline (hol : List Date) : Nat := periodEnd hol reviewReference (.years 1)

/-- Art. 10(1): the deadline is not earlier than the anniversary. -/
theorem reviewDeadline_ge (hol : List Date) :
    (Period.years 1).lastDay reviewReference ≤ reviewDeadline hol :=
  lastDay_le_periodEnd hol reviewReference (.years 1)

end EuLaw.Trade.Enforcement
