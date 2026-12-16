import EuLawLean.Trade.Timeline
import EuLawLean.Institutions.Comitology
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) 2015/1843: the Trade Barriers Regulation

Regulation (EU) 2015/1843 of the European Parliament and of the Council of 6 October 2015
laying down Union procedures in the field of the common commercial policy in order to ensure the
exercise of the Union's rights under international trade rules, in particular those established
under the auspices of the World Trade Organization (codification), OJ L 272, 16.10.2015, p. 1,
ELI http://data.europa.eu/eli/reg/2015/1843/oj.

Version used: the original text 32015R1843 (18 articles, none deleted). CELLAR records no
amending act and no corrigendum, and links no judgment of the Court of Justice to the act, so no
case law is cited. Pending proposals were not checked against their text; none is modelled.
The Regulation codifies Regulation (EC) No 3286/94, which it repeals (Art. 17).

## Checked figures and rules

* Art. 1: two objectives: responding to obstacles to trade with an effect on the market of the
  Union (removing the injury) and on the market of a third country (removing the adverse trade
  effects); the procedures apply in particular to international dispute settlement.
* Art. 2(1)(a): an obstacle to trade is a practice adopted or maintained by a third country for
  which international trade rules establish a right of action: they prohibit it outright or give
  an affected party a right to seek elimination of its effect. Art. 2(1)(b): those rules are
  primarily the WTO Annexes, but also any other agreement to which the Union is a party with
  rules on trade between the Union and third countries.
* Art. 2(1)(c): injury is material injury caused or threatened to a Union industry on the market
  of the Union. Art. 2(1)(d): adverse trade effects are caused or threatened to Union enterprises
  on the market of a third country and have a material impact on the economy of the Union, of a
  region of the Union or on a sector; the complainant suffering them is not sufficient on its own.
* Art. 2(1)(e): Union industry: (i) all Union producers or providers of identical or similar,
  directly competing, or consuming or processing products or services; or (ii) those whose
  combined output is a major proportion of total Union production, with the exclusion of related
  producers and the regional industry.
* Art. 2(1)(f): Union enterprise: company or firm formed under the law of a Member State, with
  registered office, central administration or principal place of business in the Union, directly
  concerned by the production or provision subject to the obstacle.
* Art. 3: complaint on behalf of the Union industry (any natural or legal person, or association
  without legal personality), for injury from obstacles with an effect on the Union market;
  written; sufficient evidence of the obstacle and the injury (Art. 11 factors).
* Art. 4: complaint by a Union enterprise or an association (with or without legal personality)
  acting on behalf of Union enterprises, for adverse trade effects on a third-country market.
* Art. 5(1) to (3): submission to the Commission, copy to the Member States; withdrawal allows
  termination unless termination would not be in the interests of the Union; information of the
  complainant and the Member States where evidence is insufficient. Art. 5(4): decision on
  opening the Union examination procedure within 45 days of lodging; the period may be suspended
  at the request or with the agreement of the complainant. The brief's "45 days, Art. 5(4)" is
  confirmed.
* Art. 6: request by a Member State, for either procedure of Art. 1; the other Member States are
  notified; decision within 45 days of the request, suspendable at the request or with the
  agreement of the referring Member State (Art. 6(5)).
* Art. 7: Trade Barriers Committee under Regulation 182/2011; Art. 7(2) advisory procedure
  (Art. 4 of 182/2011), Art. 7(3) examination procedure (Art. 5 of 182/2011).
* Art. 9(1): initiation where there is sufficient evidence and it is necessary in the interest of
  the Union: notice in the Official Journal, notification of the third countries, examination in
  cooperation with the Member States. Art. 9(4): inspection of the file by complainants,
  exporters, importers and third-country representatives (not internal documents, relevant, not
  confidential, used in the examination, reasoned written request). Art. 9(5): hearing compulsory
  on a written request within the period in the notice showing that the party is primarily
  concerned. Art. 9(6): confrontation meetings on request, no duty to attend. Art. 9(7): facts
  available. Art. 9(8): report to the Committee within five months of the announcement of
  initiation, extended to seven months where the complexity of the examination so requires. The
  brief's "five months extendable to seven, Art. 9(8)" is confirmed.
* Art. 10: use for the purpose requested; no disclosure of confidential information or of
  information provided on a confidential basis without specific permission; a request for
  confidential treatment states reasons and gives a non-confidential summary or reasons why
  summarising is impossible; information is confidential if its disclosure is likely to have a
  significantly adverse effect on the supplier or source; unwarranted requests: the information
  may be disregarded if the supplier refuses both publication and generalised disclosure;
  disclosure of general information and of reasons is not precluded.
* Art. 11: injury factors (volume, prices of competitors, impact on ten economic indicators),
  threat (clearly foreseeable), non-attribution of other factors, adverse trade effects (impact on
  the economy, region or sector; threat clearly foreseeable), non-exhaustive list.
* Art. 12 (the brief's "Art. 11" for termination and suspension is Art. 12): Art. 12(1)
  termination where the interests of the Union do not require action (examination procedure,
  Art. 7(3)); Art. 12(2) suspension where the third country takes satisfactory measures
  (advisory procedure, Art. 7(2)), supervision, and measures under Art. 14(2) where the third
  country measures are rescinded, suspended or improperly implemented or information is not
  provided; Art. 12(3) suspension (mandatory) where an agreement is the most appropriate means,
  with negotiations under Art. 207 TFEU.
* Art. 13: measures where action is necessary in the interests of the Union, after the
  examination procedure unless not required; prior international procedure first where required,
  and in accordance with the recommendation of the dispute settlement body where authorisation
  was requested; measures (a) suspension or withdrawal of concessions, (b) raising of duties or
  other charges on imports, (c) quantitative restrictions or other measures; decisions reasoned
  and published, publication deemed notification.
* Art. 14: the Commission takes the decisions on initiation, conduct and termination of
  international consultation or dispute settlement procedures and informs the Member States;
  commercial policy measures under Art. 207 TFEU and Regulation (EU) No 654/2014.
* Art. 16: the Regulation does not apply where other existing common commercial policy rules
  cover the case; it complements the agricultural market rules and is without prejudice to other
  Art. 207 TFEU measures.
* Art. 17: Regulation (EC) No 3286/94 repealed; references construed as references to this
  Regulation. Art. 18: entry into force on the twentieth day following publication (16 October
  2015), so 5 November 2015.

## Reuse

Deadlines are computed with Regulation 1182/71 (`EuLaw.Time.Reg1182_71`), given a list of
Commission holidays. The 45-day period of Art. 5(4) is compared with the 45-day initiation period
of the Anti-Dumping Regulation (`EuLaw.Trade.Timeline`), which counts from a deemed lodging day.
The committee procedures of Art. 7 reuse `EuLaw.Institutions.Comitology`.

## Assumptions

* Art. 5(4) and 6(5): a suspension of the 45-day period adds the number of days of suspension
  to the period, counted from the lodging (or request); the day of lodging does not count
  (1182/71 Art. 3(1)). The TBR has no "deemed lodged" rule like Art. 5(1) of Regulation
  2016/1036, so lodging is the day of submission.
* Art. 9(8): the extension to seven months is a decision of the Commission justified by
  complexity; it is an input.
* Art. 2(1)(e)(ii) "major proportion" is not quantified in the act; it is an input.
* Art. 3: a Union enterprise is a company or firm (Art. 2(1)(f)) and is treated as a legal
  person; an association with legal personality is a legal person. Art. 4 lists only Union
  enterprises and associations, so a natural person or another legal person cannot lodge an
  Art. 4 complaint.
* Art. 12: where Art. 12(2) or 12(3) applies the Commission suspends rather than terminates; the
  termination of Art. 12(1) is required only where neither suspension ground applies.
* Sufficiency of evidence, the interests of the Union, the existence of injury or adverse trade
  effects, confidentiality and complexity are assessments of the Commission and are Boolean
  inputs.
-/

namespace EuLaw.Trade.TradeBarriers

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (Ballot)
open EuLaw.Institutions.Comitology (Outcome Context Opinion advisoryOutcome examinationOutcome
  examinationOpinion)

/-! ## Art. 1 and 2: objectives and definitions -/

/-- Art. 1(a), (b): the market on which the obstacle to trade has an effect. -/
inductive Market where
  /-- Art. 1(a): the market of the Union. -/
  | union
  /-- Art. 1(b): the market of a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 1 and Art. 2(1)(c), (d): the effect the procedure aims to remove. -/
inductive Effect where
  /-- Art. 2(1)(c): injury to a Union industry on the market of the Union. -/
  | injury
  /-- Art. 2(1)(d): adverse trade effects to Union enterprises on a third-country market. -/
  | adverseTradeEffects
  deriving DecidableEq, Repr

/-- Art. 1(a), (b): injury goes with the market of the Union, adverse trade effects with the
market of a third country. -/
def Effect.market : Effect → Market
  | .injury => .union
  | .adverseTradeEffects => .thirdCountry

/-- Art. 2(1)(b): the source of the international trade rules. -/
inductive RuleSource where
  /-- The rules laid down in the Annexes to the WTO Agreement. -/
  | wto
  /-- Any other agreement to which the Union is a party with rules on trade between the Union and
  third countries. -/
  | otherUnionAgreement
  /-- No rule binding on the Union. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 2(1)(b): whether the rule source gives the Union rights it may avail itself of. -/
def RuleSource.isUnionRight : RuleSource → Bool
  | .wto | .otherUnionAgreement => true
  | .none => false

/-- Art. 2(1)(a): a trade practice, as relevant to the definition of an obstacle to trade. -/
structure Practice where
  /-- Adopted or maintained by a third country. -/
  byThirdCountry : Bool
  /-- The international trade rules concerned. -/
  rules : RuleSource
  /-- The rules prohibit the practice outright. -/
  prohibitedOutright : Bool
  /-- The rules give an affected party a right to seek elimination of its effect. -/
  rightToSeekElimination : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): an obstacle to trade is a third-country practice for which international trade
rules establish a right of action. -/
def Practice.isObstacle (p : Practice) : Bool :=
  p.byThirdCountry && p.rules.isUnionRight && (p.prohibitedOutright || p.rightToSeekElimination)

/-- Art. 2(1)(a): a practice of a Member State or of a private party is never an obstacle to
trade under this Regulation. -/
theorem obstacle_requires_thirdCountry (p : Practice) (h : p.isObstacle = true) :
    p.byThirdCountry = true := by
  simp only [Practice.isObstacle, Bool.and_eq_true] at h
  exact h.1.1

/-- Art. 2(1)(a), (b): a practice that no international rule binding on the Union addresses is
not an obstacle, however harmful. -/
theorem obstacle_requires_rule (p : Practice) (h : p.rules = .none) : p.isObstacle = false := by
  simp [Practice.isObstacle, h, RuleSource.isUnionRight]

/-- Art. 2(1)(c), (d): the facts on the effect of an obstacle to trade. -/
structure EffectFacts where
  /-- Actual material injury (c) or adverse effects (d). -/
  actual : Bool
  /-- A threat of such injury or effects is alleged. -/
  threatened : Bool
  /-- Art. 11(2), 11(4): the threat is clearly foreseeable to develop into actual injury or
  effects. -/
  clearlyForeseeable : Bool
  /-- Art. 11(3): the effect is caused by the obstacle, after excluding other factors. -/
  causedByObstacle : Bool
  /-- Art. 2(1)(d), Art. 11(4): material impact on the economy of the Union or of a region, or on
  a sector of economic activity in the Union (relevant to adverse trade effects only). -/
  materialImpactOnUnion : Bool
  /-- Art. 2(1)(d): the complainant itself suffers the adverse effects. -/
  complainantSuffers : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(c), Art. 11(1) to (3): injury is established where material injury is caused, or a
clearly foreseeable threat of it, by the obstacle. -/
def EffectFacts.injury (e : EffectFacts) : Bool :=
  (e.actual || (e.threatened && e.clearlyForeseeable)) && e.causedByObstacle

/-- Art. 2(1)(d), Art. 11(4): adverse trade effects are established where the effects (or a
clearly foreseeable threat) are caused by the obstacle and have a material impact on the economy
of the Union, a region or a sector. The complainant's own suffering does not enter the test. -/
def EffectFacts.adverseTradeEffects (e : EffectFacts) : Bool :=
  (e.actual || (e.threatened && e.clearlyForeseeable)) && e.causedByObstacle &&
    e.materialImpactOnUnion

/-- Art. 2(1)(d): the complainant suffering adverse effects is not sufficient on its own. -/
theorem complainant_suffering_not_sufficient (e : EffectFacts)
    (h : e.materialImpactOnUnion = false) : e.adverseTradeEffects = false := by
  simp [EffectFacts.adverseTradeEffects, h]

/-- Art. 11(2), 11(4): a threat that is not clearly foreseeable establishes nothing. -/
theorem threat_needs_foreseeability (e : EffectFacts) (ha : e.actual = false)
    (hf : e.clearlyForeseeable = false) :
    e.injury = false ∧ e.adverseTradeEffects = false := by
  simp [EffectFacts.injury, EffectFacts.adverseTradeEffects, ha, hf]

/-- Art. 2(1)(c), (d): adverse trade effects imply the elements common with injury. -/
theorem adverseTradeEffects_imp_injury_elements (e : EffectFacts)
    (h : e.adverseTradeEffects = true) : e.injury = true := by
  simp only [EffectFacts.adverseTradeEffects, EffectFacts.injury, Bool.and_eq_true] at h ⊢
  exact h.1

/-- Art. 2(1)(e)(i): the link of a Union producer or provider with the product or service subject
to the obstacle. -/
inductive ProducerLink where
  /-- Identical or similar products or services. -/
  | identicalOrSimilar
  /-- Products or services competing directly. -/
  | directlyCompeting
  /-- Consumers or processors of the product, or consumers or users of the service. -/
  | consumerOrProcessor
  /-- No such link. -/
  | unrelated
  deriving DecidableEq, Repr

/-- Art. 2(1)(e)(i): the three categories of producers or providers forming the Union industry. -/
def ProducerLink.inIndustry : ProducerLink → Bool
  | .unrelated => false
  | _ => true

/-- Art. 2(1)(e): the facts on a group of producers or providers put forward as the Union
industry. -/
structure IndustryGroup where
  /-- Art. 2(1)(e)(i): the group is all Union producers or providers with the given link. -/
  allWithLink : Bool
  /-- The link of the group with the product or service. -/
  link : ProducerLink
  /-- Art. 2(1)(e)(ii): their combined output is a major proportion of total Union production
  (unquantified in the act; an input). -/
  majorProportion : Bool
  /-- Art. 2(1)(e)(ii) second indent: a regional group whose collective output is the major
  proportion of the output in the Member State(s) of the region. -/
  regionalMajorProportion : Bool
  /-- Art. 2(1)(e)(ii) second indent: the effect of the obstacle is concentrated in that Member
  State or those Member States. -/
  effectConcentrated : Bool
  /-- Art. 2(1)(e)(ii) second indent: "in particular circumstances". -/
  particularCircumstances : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(e): the group is a Union industry under point (i), point (ii), or the regional
industry of the second indent of point (ii). Related producers may be left out (first indent of
point (ii)); the remaining group is then tested. -/
def IndustryGroup.isUnionIndustry (g : IndustryGroup) : Bool :=
  (g.allWithLink && g.link.inIndustry) || g.majorProportion ||
    (g.particularCircumstances && g.regionalMajorProportion && g.effectConcentrated)

/-- Art. 2(1)(e)(ii) second indent: a regional industry needs the effect to be concentrated in
its Member State(s). -/
theorem regional_needs_concentration (g : IndustryGroup) (h1 : g.allWithLink = false)
    (h2 : g.majorProportion = false) (h3 : g.effectConcentrated = false) :
    g.isUnionIndustry = false := by
  simp [IndustryGroup.isUnionIndustry, h1, h2, h3]

/-- Art. 2(1)(f): the facts on a company or firm. -/
structure Enterprise where
  /-- Formed in accordance with the law of a Member State. -/
  formedUnderMemberStateLaw : Bool
  /-- Registered office within the Union. -/
  registeredOfficeInUnion : Bool
  /-- Central administration within the Union. -/
  centralAdministrationInUnion : Bool
  /-- Principal place of business within the Union. -/
  principalPlaceInUnion : Bool
  /-- Directly concerned by the production or provision subject to the obstacle. -/
  directlyConcerned : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(f): definition of a Union enterprise. -/
def Enterprise.isUnionEnterprise (e : Enterprise) : Bool :=
  e.formedUnderMemberStateLaw &&
    (e.registeredOfficeInUnion || e.centralAdministrationInUnion || e.principalPlaceInUnion) &&
    e.directlyConcerned

/-- Art. 2(1)(f): one connecting factor with the Union suffices. -/
theorem unionEnterprise_one_link (e : Enterprise) (h1 : e.formedUnderMemberStateLaw = true)
    (h2 : e.principalPlaceInUnion = true) (h3 : e.directlyConcerned = true) :
    e.isUnionEnterprise = true := by
  simp [Enterprise.isUnionEnterprise, h1, h2, h3]

/-! ## Art. 3, 4 and 6: complaints and requests -/

/-- Art. 3(1), 4(1): who lodges the complaint. -/
inductive Lodger where
  | naturalPerson
  /-- Art. 2(1)(f): a Union enterprise. -/
  | unionEnterprise
  /-- Any other legal person. -/
  | otherLegalPerson
  /-- An association, with or without legal personality. -/
  | association (legalPersonality : Bool)
  deriving DecidableEq, Repr

/-- Art. 3(1), 4(1): eligible lodgers. Art. 3: any natural or legal person, or association not
having legal personality (so everyone). Art. 4: a Union enterprise, or any association having or
not legal personality. -/
def eligibleLodger : Effect → Lodger → Bool
  | .injury, _ => true
  | .adverseTradeEffects, .unionEnterprise => true
  | .adverseTradeEffects, .association _ => true
  | .adverseTradeEffects, .naturalPerson => false
  | .adverseTradeEffects, .otherLegalPerson => false

/-- Art. 3 and 4: a complaint. -/
structure Complaint where
  /-- Art. 3 (injury) or Art. 4 (adverse trade effects). -/
  effect : Effect
  /-- Who lodges it. -/
  lodger : Lodger
  /-- Art. 3(1): acting on behalf of a Union industry; Art. 4(1): a Union enterprise for itself,
  or acting on behalf of one or more Union enterprises. -/
  onBehalf : Bool
  /-- The market on which the obstacle has an effect. -/
  market : Market
  /-- Art. 3(1), 4(1): a written complaint. -/
  written : Bool
  /-- Art. 3(2), 4(2): sufficient evidence of the obstacle to trade. -/
  evidenceObstacle : Bool
  /-- Art. 3(2), 4(2): sufficient evidence of the injury or adverse trade effects, on the basis
  of the Art. 11 factors where applicable. -/
  evidenceEffect : Bool
  deriving DecidableEq, Repr

/-- Art. 3(1), 4(1): the complaint may be lodged under its article. -/
def Complaint.admissible (c : Complaint) : Bool :=
  eligibleLodger c.effect c.lodger && c.onBehalf && decide (c.market = c.effect.market) &&
    c.written

/-- Art. 3(2), 4(2), 5(3): the complaint provides sufficient evidence to justify initiating. -/
def Complaint.sufficientEvidence (c : Complaint) : Bool := c.evidenceObstacle && c.evidenceEffect

/-- Art. 3(1): an injury complaint concerns the market of the Union. -/
theorem art3_union_market (c : Complaint) (he : c.effect = .injury) (h : c.admissible = true) :
    c.market = .union := by
  simp only [Complaint.admissible, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [h.1.2, he]; rfl

/-- Art. 4(1): an adverse-trade-effects complaint concerns a third-country market. -/
theorem art4_thirdCountry_market (c : Complaint) (he : c.effect = .adverseTradeEffects)
    (h : c.admissible = true) : c.market = .thirdCountry := by
  simp only [Complaint.admissible, Bool.and_eq_true, decide_eq_true_eq] at h
  rw [h.1.2, he]; rfl

/-- Art. 4(1): a natural person cannot lodge an Art. 4 complaint, although it can lodge one
under Art. 3. -/
theorem naturalPerson_art3_not_art4 :
    eligibleLodger .injury .naturalPerson = true ∧
      eligibleLodger .adverseTradeEffects .naturalPerson = false := ⟨rfl, rfl⟩

/-- Art. 3(1), 4(1): every lodger eligible under Art. 4 is eligible under Art. 3. -/
theorem art4_lodger_art3 (l : Lodger) (_h : eligibleLodger .adverseTradeEffects l = true) :
    eligibleLodger .injury l = true := rfl

/-- Art. 6: a request by a Member State. -/
structure Request where
  /-- Art. 6(1): either procedure of Art. 1. -/
  effect : Effect
  /-- Art. 6(2): sufficient evidence of the obstacle to trade. -/
  evidenceObstacle : Bool
  /-- Art. 6(2): sufficient evidence of the effects, where appropriate. -/
  evidenceEffect : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): any Member State may request either procedure; there is no condition on who acts
or on whose behalf. -/
def Request.admissible (_r : Request) : Bool := true

/-- Art. 6(2), 6(4): the request provides sufficient evidence to justify initiating. -/
def Request.sufficientEvidence (r : Request) : Bool := r.evidenceObstacle && r.evidenceEffect

/-! ## Art. 5, 6 and 9(1): decision on initiation -/

/-- Art. 5(4), 6(5), 9(1): the Commission's decision on the opening of a Union examination
procedure. -/
inductive InitiationDecision where
  /-- Art. 9(1): initiation, announced in the Official Journal. -/
  | initiate
  /-- Art. 5(3), 6(4): no initiation. -/
  | reject
  deriving DecidableEq, Repr

/-- Art. 9(1): the Commission initiates where there is sufficient evidence and initiation is
necessary in the interest of the Union. -/
def initiationDecision (sufficientEvidence unionInterest : Bool) : InitiationDecision :=
  if sufficientEvidence && unionInterest then .initiate else .reject

/-- Art. 5(3), 6(4): the complainant (or the referring Member State) and the Member States are
informed where the evidence is insufficient. -/
def mustInformOfInsufficiency (sufficientEvidence : Bool) : Bool := !sufficientEvidence

/-- Art. 9(1): insufficient evidence never leads to initiation. -/
theorem no_initiation_without_evidence (u : Bool) :
    initiationDecision false u = .reject := rfl

/-- Art. 9(1): sufficient evidence is not enough: initiation must be in the Union interest. -/
theorem no_initiation_without_interest (s : Bool) :
    initiationDecision s false = .reject := by
  cases s <;> rfl

/-- Art. 5(2): after withdrawal of the complaint, the procedure may be terminated unless
termination would not be in the interests of the Union. -/
def mayTerminateOnWithdrawal (withdrawn terminationAgainstUnionInterest : Bool) : Bool :=
  withdrawn && !terminationAgainstUnionInterest

/-- Art. 5(4) second subparagraph, Art. 6(5): last day for the decision on initiation: 45 days
from lodging (or from the request), plus the days for which the period was suspended at the
request or with the agreement of the complainant (or referring Member State), under 1182/71. -/
def decisionDeadline (hol : List Date) (lodged : Date) (suspendedDays : Nat := 0) : Nat :=
  periodEnd hol lodged (.days (45 + suspendedDays))

/-- Art. 5(4), 6(5): the Commission has at least 45 days (plus any suspension). -/
theorem decisionDeadline_ge (hol : List Date) (lodged : Date) (s : Nat) :
    lodged.toDays + 45 + s ≤ decisionDeadline hol lodged s := by
  have := days_le_periodEnd hol lodged (45 + s)
  unfold decisionDeadline; omega

/-- Art. 5(4), 6(5): a longer suspension never brings the deadline forward. -/
theorem decisionDeadline_mono (hol : List Date) (lodged : Date) {s t : Nat} (h : s ≤ t) :
    decisionDeadline hol lodged s ≤ decisionDeadline hol lodged t := by
  have h1 : (Period.days (45 + s)).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  have h2 : (Period.days (45 + t)).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  unfold decisionDeadline periodEnd
  simp only [h1, h2, ↓reduceIte, Period.lastDay]
  have := nextWorkingDay_mono hol (show lodged.toDays + (45 + s) ≤ lodged.toDays + (45 + t) by
    omega)
  omega

/-- Art. 5(4) and Art. 5(9) of Regulation 2016/1036: for a complaint submitted on the same day,
the Trade Barriers deadline never ends after the anti-dumping initiation deadline, because the
TBR has no rule deeming the complaint lodged on the next working day. -/
theorem decisionDeadline_le_antiDumping (hol : List Date) {d : Date} (hd : d.Valid) :
    decisionDeadline hol d ≤ Timeline.initiationDeadline hol d := by
  have hle : d ≤ Date.ofDays (Timeline.lodgedDay hol d) := by
    show d.toDays ≤ (Date.ofDays _).toDays
    rw [(Date.ofDays_spec _).2]
    have := le_nextWorkingDay hol (d.toDays + 1)
    unfold Timeline.lodgedDay; omega
  have := periodEnd_mono hd (Date.ofDays_valid _) hle hol (.days 45)
  simpa [decisionDeadline, Timeline.initiationDeadline] using this

/-! ## Art. 9: the Union examination procedure -/

/-- Art. 9(4): parties with the right to inspect the file and to be informed of the principal
facts. -/
inductive Party where
  | complainant
  | exporter
  | importer
  /-- Representatives of the country or countries concerned. -/
  | thirdCountryRepresentative
  /-- Any other person. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 9(4): the parties listed in the first sentence. -/
def Party.hasAccessRight : Party → Bool
  | .other => false
  | _ => true

/-- Art. 9(4)(a): an item of information made available to the Commission. -/
structure FileItem where
  /-- An internal document for the use of the Commission and the administrations. -/
  internal : Bool
  /-- Relevant to the protection of the requesting party's interests. -/
  relevant : Bool
  /-- Confidential within the meaning of Art. 10. -/
  confidential : Bool
  /-- Used by the Commission in its examination procedure. -/
  usedInExamination : Bool
  deriving DecidableEq, Repr

/-- Art. 9(4)(a): the party may inspect the item, on a reasoned written request indicating the
information required. -/
def mayInspect (p : Party) (i : FileItem) (reasonedWrittenRequest : Bool) : Bool :=
  p.hasAccessRight && !i.internal && i.relevant && !i.confidential && i.usedInExamination &&
    reasonedWrittenRequest

/-- Art. 9(4)(a), Art. 10(2): confidential information is never open to inspection. -/
theorem confidential_not_inspected (p : Party) (i : FileItem) (r : Bool)
    (h : i.confidential = true) : mayInspect p i r = false := by
  simp [mayInspect, h]

/-- Art. 9(5): the Commission must hear a party that, within the period in the notice, made a
written request showing that it is a party primarily concerned; otherwise hearing is
discretionary. -/
def mustHear (writtenRequestInTime primarilyConcerned : Bool) : Bool :=
  writtenRequestInTime && primarilyConcerned

/-- Art. 9(6): confrontation meeting on request of the parties primarily concerned; attendance is
never compulsory and absence is not prejudicial. -/
def mustOfferMeeting (requested primarilyConcerned : Bool) : Bool := requested && primarilyConcerned

/-- Art. 9(7): findings may be made on the basis of the facts available. -/
def factsAvailable (notSuppliedInReasonableTime significantlyImpeded : Bool) : Bool :=
  notSuppliedInReasonableTime || significantlyImpeded

/-- Art. 9(8): last day for the report to the Committee: five months from the announcement of
initiation, or seven months where the Commission extends the period because of complexity. -/
def reportDeadline (hol : List Date) (announcement : Date) (extended : Bool := false) : Nat :=
  periodEnd hol announcement (.months (if extended then 7 else 5))

/-- Helper for Art. 9(8): more months never give an earlier date. -/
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

/-- Art. 9(8): the extended period never ends before the normal one. -/
theorem reportDeadline_extension (hol : List Date) {a : Date} (ha : a.Valid) :
    reportDeadline hol a false ≤ reportDeadline hol a true := by
  have h1 : (Period.months 5).twoDaysOrMore = true := rfl
  have h2 : (Period.months 7).twoDaysOrMore = true := rfl
  unfold reportDeadline periodEnd
  simp only [h1, h2, ↓reduceIte, Bool.false_eq_true, Period.lastDay]
  have := nextWorkingDay_mono hol (addMonths_le_addMonths ha (show 5 ≤ 7 by decide))
  omega

/-- Art. 9(8): the report is due after the announcement (at least five months later). -/
theorem announcement_le_reportDeadline (hol : List Date) {a : Date} (ha : a.Valid)
    (e : Bool) : (a.addMonths 5).toDays ≤ reportDeadline hol a e := by
  have h0 := lastDay_le_periodEnd hol a (.months (if e then 7 else 5))
  have h5 : (a.addMonths 5).toDays ≤ (Period.months (if e then 7 else 5)).lastDay a := by
    cases e
    · exact Nat.le_refl _
    · exact addMonths_le_addMonths ha (by decide)
  unfold reportDeadline; omega

/-! ## Art. 10: confidentiality -/

/-- Art. 10(2), (3): information received in the procedure. -/
structure Information where
  /-- Art. 10(3): disclosure is likely to have a significantly adverse effect on the supplier or
  source. -/
  significantlyAdverse : Bool
  /-- Art. 10(2): provided on a confidential basis by a party to the examination. -/
  providedInConfidence : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): information is confidential if its disclosure is likely to have a significantly
adverse effect upon the supplier or the source. -/
def Information.confidential (i : Information) : Bool := i.significantlyAdverse

/-- Art. 10(2), (5): the Commission and the Member States may reveal the information only if it is
neither confidential nor provided in confidence, or with the supplier's specific permission. -/
def mayReveal (i : Information) (specificPermission : Bool) : Bool :=
  !(i.confidential || i.providedInConfidence) || specificPermission

/-- Art. 10(2): no disclosure of confidential information without permission. -/
theorem no_reveal_without_permission (i : Information) (h : i.confidential = true) :
    mayReveal i false = false := by
  simp [mayReveal, h]

/-- Art. 10(2) second subparagraph: a request for confidential treatment. -/
structure ConfidentialityRequest where
  /-- Indicates why the information is confidential. -/
  reasons : Bool
  /-- Accompanied by a non-confidential summary. -/
  nonConfidentialSummary : Bool
  /-- Or by a statement of the reasons why the information cannot be summarised. -/
  notSummarisableStatement : Bool
  deriving DecidableEq, Repr

/-- Art. 10(2) second subparagraph: the request is properly made. -/
def ConfidentialityRequest.wellFormed (r : ConfidentialityRequest) : Bool :=
  r.reasons && (r.nonConfidentialSummary || r.notSummarisableStatement)

/-- Art. 10(4): the information may be disregarded where the request is not warranted and the
supplier is unwilling either to make it public or to authorise disclosure in generalised or
summary form. -/
def mayDisregard (warranted willingToPublish willingToSummarise : Bool) : Bool :=
  !warranted && !willingToPublish && !willingToSummarise

/-- Art. 10(4): warranted confidential information is never disregarded on that ground. -/
theorem warranted_not_disregarded (p s : Bool) : mayDisregard true p s = false := rfl

/-! ## Art. 11: evidence -/

/-- Art. 11(1): the factors of an examination of injury. -/
inductive InjuryFactor where
  /-- (a) volume of Union imports or exports concerned. -/
  | volume
  /-- (b) prices of the Union industry's competitors (undercutting). -/
  | competitorPrices
  /-- (c) consequent impact on the Union industry. -/
  | impactOnIndustry
  deriving DecidableEq, Repr

/-- Art. 11(1)(c): the economic factors whose trends indicate the impact on the Union industry. -/
inductive Indicator where
  | production
  | capacityUtilisation
  | stocks
  | sales
  | marketShare
  /-- Depression of prices or prevention of price increases. -/
  | prices
  | profits
  | returnOnCapital
  | investment
  | employment
  deriving DecidableEq, Repr

/-- Art. 11(1)(c): the list of economic factors. -/
def indicators : List Indicator :=
  [.production, .capacityUtilisation, .stocks, .sales, .marketShare, .prices, .profits,
    .returnOnCapital, .investment, .employment]

/-- Art. 11(1)(c): ten economic factors are listed. -/
theorem indicators_length : indicators.length = 10 := rfl

/-- Art. 11(2): factors for a threat of injury. -/
inductive ThreatFactor where
  /-- (a) rate of increase of exports to the market where the competition takes place. -/
  | exportIncrease
  /-- (b) export capacity existing or operational in the foreseeable future. -/
  | exportCapacity
  deriving DecidableEq, Repr

/-- Art. 11(4): situations in which adverse trade effects may arise (inter alia). -/
inductive AdverseSituation where
  /-- Trade flows prevented, impeded or diverted. -/
  | tradeFlowsAffected
  /-- Supply of inputs (parts, components, raw materials) to Union enterprises materially
  affected. -/
  | inputsAffected
  deriving DecidableEq, Repr

/-! ## Art. 7 and 12: termination and suspension -/

/-- Art. 7(2), 7(3): the committee procedure of Regulation 182/2011. -/
inductive CommitteeProcedure where
  /-- Art. 7(2): advisory procedure (Art. 4 of Regulation 182/2011). -/
  | advisory
  /-- Art. 7(3): examination procedure (Art. 5 of Regulation 182/2011). -/
  | examination
  deriving DecidableEq, Repr

/-- Art. 12: how the procedure is closed without commercial policy measures. -/
inductive Closure where
  /-- Art. 12(1): termination, the interests of the Union not requiring action. -/
  | terminate
  /-- Art. 12(2): suspension, satisfactory measures by the third country. -/
  | suspendSatisfactory
  /-- Art. 12(3): suspension, an agreement being the most appropriate means. -/
  | suspendForAgreement
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): termination uses the examination procedure, suspensions the advisory
procedure. -/
def Closure.procedure : Closure → CommitteeProcedure
  | .terminate => .examination
  | .suspendSatisfactory | .suspendForAgreement => .advisory

/-- Art. 7 with Regulation 182/2011: what the Commission may do with its draft decision after the
Trade Barriers Committee votes. -/
def committeeOutcome (c : Closure) (ctx : Context) (b : Ballot) : Outcome :=
  match c.procedure with
  | .advisory => advisoryOutcome b
  | .examination => examinationOutcome ctx b

/-- Art. 12(2), (3) with Art. 7(2): a suspension can always be adopted whatever the committee's
opinion (advisory procedure). -/
theorem suspension_always_adoptable (c : Closure) (hc : c ≠ .terminate) (ctx : Context)
    (b : Ballot) : committeeOutcome c ctx b = .mayAdopt := by
  cases c with
  | terminate => exact absurd rfl hc
  | suspendSatisfactory => rfl
  | suspendForAgreement => rfl

/-- Art. 12(1) with Art. 7(3): a qualified majority against the termination blocks it. -/
theorem termination_blocked (ctx : Context) (b : Ballot)
    (h : examinationOpinion ctx.allParticipate b = .negative) :
    committeeOutcome .terminate ctx b = .cannotAdopt := by
  simp [committeeOutcome, Closure.procedure, examinationOutcome, h]

/-- Art. 12: the findings after the Art. 9 examination. -/
structure Findings where
  /-- Art. 12(1), 13(1): the interests of the Union require action. -/
  actionRequired : Bool
  /-- Art. 12(2): the third country has taken measures considered satisfactory. -/
  satisfactoryMeasures : Bool
  /-- Art. 12(3): an agreement changing substantive rights is the most appropriate means. -/
  agreementMostAppropriate : Bool
  deriving DecidableEq, Repr

/-- Art. 12(1) to (3): the closures the Commission may (Art. 12(2): "may") or must (Art. 12(1),
12(3): "shall") propose. -/
def Closure.permitted (f : Findings) : Closure → Bool
  | .terminate => !f.actionRequired
  | .suspendSatisfactory => f.satisfactoryMeasures
  | .suspendForAgreement => f.agreementMostAppropriate

/-- Art. 12(1), 12(3): the closures that are compulsory (see the assumption on Art. 12). -/
def Closure.required (f : Findings) : Closure → Bool
  | .terminate => !f.actionRequired && !f.satisfactoryMeasures && !f.agreementMostAppropriate
  | .suspendSatisfactory => false
  | .suspendForAgreement => f.agreementMostAppropriate

/-- Art. 12: whatever is required is permitted. -/
theorem required_imp_permitted (f : Findings) (c : Closure) (h : c.required f = true) :
    c.permitted f = true := by
  cases c <;> simp_all [Closure.required, Closure.permitted]

/-- Art. 12(2) third subparagraph: measures under Art. 14(2) may follow where the third country's
measures have been rescinded, suspended or improperly implemented (or there are grounds to believe
so) or requested information was not provided, and the investigation and new facts justify it. -/
def mayActAfterSuspension (rescindedOrImproper groundsToBelieve infoNotProvided
    justified : Bool) : Bool :=
  (rescindedOrImproper || groundsToBelieve || infoNotProvided) && justified

/-! ## Art. 13 and 14: commercial policy measures -/

/-- Art. 13(3): the commercial policy measures listed (the list is not exhaustive: "notably"). -/
inductive Measure where
  /-- (a) suspension or withdrawal of a concession. -/
  | suspendConcession
  /-- (b) raising of existing customs duties. -/
  | raiseDuties
  /-- (b) introduction of any other charge on imports. -/
  | importCharge
  /-- (c) quantitative restrictions. -/
  | quantitativeRestriction
  /-- (c) any other measure modifying import or export conditions or affecting trade. -/
  | otherTradeMeasure
  deriving DecidableEq, Repr

/-- Art. 13(3): the point of Art. 13(3) under which the measure falls. -/
def Measure.point : Measure → Char
  | .suspendConcession => 'a'
  | .raiseDuties | .importCharge => 'b'
  | .quantitativeRestriction | .otherTradeMeasure => 'c'

/-- Art. 13: the facts on a proposed commercial policy measure. -/
structure MeasureCase where
  /-- Art. 13(1): an examination procedure under Art. 9 was conducted. -/
  examined : Bool
  /-- Art. 13(1): the factual and legal situation is such that no examination may be required. -/
  examinationNotRequired : Bool
  /-- Art. 13(1): action is necessary in the interests of the Union to ensure the exercise of its
  rights, with a view to removing the injury or adverse trade effects. -/
  actionNecessary : Bool
  /-- Art. 13(2): the Union's international obligations require a prior international
  consultation or dispute settlement procedure. -/
  priorProcedureRequired : Bool
  /-- Art. 13(2): that procedure has been terminated and its results are taken into account. -/
  priorProcedureTerminated : Bool
  /-- Art. 13(2): the Union requested a dispute settlement body to authorise measures. -/
  authorisationRequested : Bool
  /-- Art. 13(2): the measures are in accordance with that body's recommendation. -/
  inAccordanceWithRecommendation : Bool
  /-- Art. 13(3): compatible with existing international obligations and procedures. -/
  compatible : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1) to (3): the measure may be adopted. -/
def MeasureCase.mayAdopt (c : MeasureCase) : Bool :=
  (c.examined || c.examinationNotRequired) && c.actionNecessary &&
    (!c.priorProcedureRequired || c.priorProcedureTerminated) &&
    (!c.authorisationRequested || c.inAccordanceWithRecommendation) && c.compatible

/-- Art. 13(2): where a prior international procedure is required, no measure before it ends. -/
theorem no_measure_before_dispute_ends (c : MeasureCase) (h1 : c.priorProcedureRequired = true)
    (h2 : c.priorProcedureTerminated = false) : c.mayAdopt = false := by
  simp [MeasureCase.mayAdopt, h1, h2]

/-- Art. 13(2): measures after an authorisation request follow the recommendation. -/
theorem measure_follows_recommendation (c : MeasureCase) (h : c.mayAdopt = true)
    (ha : c.authorisationRequested = true) : c.inAccordanceWithRecommendation = true := by
  simp only [MeasureCase.mayAdopt, Bool.and_eq_true, Bool.or_eq_true, ha, Bool.not_true,
    Bool.false_eq_true, false_or] at h
  exact h.1.2

/-- Art. 13(3): measures incompatible with international obligations are never permitted. -/
theorem incompatible_excluded (c : MeasureCase) (h : c.compatible = false) :
    c.mayAdopt = false := by
  simp [MeasureCase.mayAdopt, h]

/-- Art. 13(4): publication in the Official Journal is deemed notification to the countries and
parties primarily concerned. -/
def deemedNotified (publishedInOJ : Bool) : Bool := publishedInOJ

/-- Art. 14: the steps for which the Regulation names the decision-maker. -/
inductive Step where
  /-- Art. 14(1): initiation, conduct or termination of formal international consultation or
  dispute settlement procedures. -/
  | internationalProcedure
  /-- Art. 14(2): adoption of commercial policy measures. -/
  | commercialPolicyMeasure
  deriving DecidableEq, Repr

/-- Art. 14: who decides. -/
inductive Decider where
  /-- Art. 14(1): the Commission, which informs the Member States. -/
  | commission
  /-- Art. 14(2): the procedures of Art. 207 TFEU and, as appropriate, Regulation (EU)
  No 654/2014 or any other applicable procedure. -/
  | art207OrReg654
  deriving DecidableEq, Repr

/-- Art. 14(1), (2): the decision-maker for each step. -/
def Step.decider : Step → Decider
  | .internationalProcedure => .commission
  | .commercialPolicyMeasure => .art207OrReg654

/-! ## Art. 16 to 18: scope, repeal, entry into force -/

/-- Art. 16 first sentence: the Regulation does not apply in cases covered by other existing
rules in the common commercial policy field (for example the anti-dumping or anti-subsidy
regulations). -/
def applies (coveredByOtherCCPRules : Bool) : Bool := !coveredByOtherCCPRules

/-- Art. 17: acts referred to. -/
inductive Act where
  /-- Council Regulation (EC) No 3286/94, repealed. -/
  | reg3286_94
  /-- This Regulation. -/
  | reg2015_1843
  /-- Any other act. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 17 second paragraph: references to the repealed Regulation are construed as references
to this Regulation (correlation table in Annex II). -/
def construe : Act → Act
  | .reg3286_94 => .reg2015_1843
  | a => a

/-- Art. 17: construing references is idempotent. -/
theorem construe_idem (a : Act) : construe (construe a) = construe a := by
  cases a <;> rfl

/-- Art. 18: publication in the Official Journal, OJ L 272, 16 October 2015. -/
def published : Date := ⟨2015, 10, 16⟩

/-- Art. 18: entry into force on the twentieth day following publication. -/
def inForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 18: the Regulation entered into force on 5 November 2015. -/
theorem inForce_eq : inForce = ⟨2015, 11, 5⟩ := by decide

/-! ## Wave completion: Arts. 1, 2, 8 to 11, 15 and 16 -/

/-- Art. 1, second paragraph: the procedures apply in particular to initiating, conducting and
    terminating international dispute settlement. -/
inductive DisputeStage where
  | initiation | conduct | termination
  deriving DecidableEq, Repr

/-- Art. 2(1)(e), last indent: related producers may be left out of the Union industry. -/
def mayExcludeRelated (relatedToExportersOrImporters : Bool) : Bool := relatedToExportersOrImporters

/-- Art. 2(1)(g): services are those for which the Union can conclude agreements under
    Art. 207 TFEU. -/
def servicesBasis : String := "Article 207 TFEU"

/-- Art. 2(2): the non-commercial nature of a service under national law is unaffected. -/
def nonCommercialNatureUnaffected : Bool := true

/-- Art. 8: information goes to the Parliament and the Council for wider implications. -/
def art8Recipients : List String := ["European Parliament", "Council"]

/-- Art. 9(2)(a): checks with undertakings need their consent. -/
def checkWithUndertaking (consent : Bool) : Bool := consent

/-- Art. 9(2)(b): investigations in a third country need official notification and no objection
    within a reasonable time; officials of the Member State assist if it so requests. -/
def thirdCountryInvestigation (notified objected : Bool) : Bool := notified && !objected

/-- Art. 9(3): Member States supply information on request. -/
def memberStateMustSupply (requested : Bool) : Bool := requested

/-- Art. 9(4)(a): inspection requests are reasoned and in writing. -/
def inspectionRequestForm (reasoned inWriting : Bool) : Bool := reasoned && inWriting

/-- Art. 10(1): information is used only for the purpose for which it was requested. -/
def useAllowed (samePurpose : Bool) : Bool := samePurpose

/-- Art. 10(5): general information, notably reasons for decisions, may be disclosed, with regard
    to business secrets. -/
def generalDisclosureAllowed (businessSecretsProtected : Bool) : Bool := businessSecretsProtected

/-- Art. 11(3): injury from other factors is not attributed to the practice (amounts in any
    common unit). -/
def attributableInjury (totalInjury otherFactors : Nat) : Nat := totalInjury - otherFactors

theorem other_factors_removed : attributableInjury 100 30 = 70 := rfl

/-- Art. 11(4): adverse trade effects are assessed for the Union economy, a region or a sector. -/
inductive ImpactLevel where
  | unionEconomy | region | sector
  deriving DecidableEq, Repr

/-- Art. 11(6): the factor lists are not exhaustive and no factor is necessarily decisive. -/
def factorsExhaustive : Bool := false

/-- Art. 15: information in the annual trade defence report under Art. 22a of 1225/2009. -/
def art15Report : String := "annual report under Regulation (EC) No 1225/2009, Art. 22a"

/-- Art. 16: the Regulation does not apply where other commercial policy rules cover the case,
    and complements the CMO and Art. 352 rules. -/
def regulationApplies (coveredByOtherRules : Bool) : Bool := !coveredByOtherRules

def complementsRules : List String :=
  ["common organisation of agricultural markets", "Article 352 rules for processed agricultural goods"]

end EuLaw.Trade.TradeBarriers
