import EuLawLean.Institutions.Population2026
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Time.Reg1182_71
import EuLawLean.Consumer.UnfairTerms

/-!
# Regulation (EU) 2017/2394 on consumer protection cooperation (CPC Regulation)

Regulation (EU) 2017/2394 of the European Parliament and of the Council of 12 December 2017 on
cooperation between national authorities responsible for the enforcement of consumer protection
laws and repealing Regulation (EC) No 2006/2004 (OJ L 345, 27.12.2017, p. 1).
ELI: <http://data.europa.eu/eli/reg/2017/2394/oj>.

Version used: consolidated text 02017R2394-20260912, retrieved from CELLAR on 11 December 2026.
It includes every amending act CELLAR records: Regulation (EU) 2018/302 (Annex, point 27),
Directive (EU) 2019/770 (point 28), Directive (EU) 2019/771 (point 3), Regulation (EU) 2023/2854
(point 29), Directive (EU) 2024/1799 (point 30, as corrected by the corrigendum of 7 October 2026)
and Regulation (EU) 2024/3228 (deletion of point 22). None of them is dated after the
consolidated version. The Articles are all in their original wording; only the Annex was amended.
Pending proposals were not checked against their text; none is modelled.

## Checked figures and rules

* Art. 2(1): the Regulation applies to intra-Union infringements, widespread infringements and
  widespread infringements with a Union dimension even if they have ceased before enforcement
  starts or is completed. Art. 2(10): Chapter III does not apply to intra-Union infringements of
  Directives 2014/17/EU and 2014/92/EU.
* Art. 3(2): intra-Union infringement: harm to consumers residing in a Member State other than
  the Member State where the act or omission originated or took place, where the trader is
  established, or where evidence or assets are to be found.
* Art. 3(3)(a): widespread infringement: harm to consumers in at least two Member States other
  than such a Member State; Art. 3(3)(b): acts or omissions with common features (same
  unlawful practice, same interest infringed, concurrent), committed by the same trader, in at
  least three Member States.
* Art. 3(4): widespread infringement with a Union dimension: a widespread infringement harming
  consumers in at least two-thirds of the Member States accounting together for at least
  two-thirds of the population of the Union. Art. 3(5): infringements covered.
* Art. 4 (not modelled): only the notification of national limitation periods. The Regulation
  itself lays down no limitation period: the only five-year period is the storage limit of
  Art. 35(3).
* Art. 7(1) and (3): designated bodies; the instructing authority stays obliged.
* Art. 9(1) to (7): the minimum powers (investigation, Art. 9(3)(a) to (d); enforcement,
  Art. 9(4)(a) to (h); own initiative, Art. 9(6); publication, Art. 9(7)), the Art. 9(2) option
  of spreading them over several authorities, the conditions of Art. 9(4)(g), the penalty
  criteria of the last subparagraph of Art. 9(4), and Art. 9(5).
* Art. 10(1): the four modes of exercise.
* Art. 11(1): information without delay and within 30 days unless otherwise agreed.
* Art. 12(1): enforcement measures without delay and within 6 months of receiving the request
  unless specific reasons are given for extending that period; penalties where appropriate.
* Art. 14(1) and (2): the closed lists of refusal grounds, and the proviso on commitments not
  implemented within the time limit (Art. 14(3) to (6), Commission opinions and monitoring, are
  not modelled).
* Art. 15: consensus.
* Art. 17(1) to (5): launch, coordinator (the Commission if no agreement, and for actions after a
  Commission notification), results within 1 month.
* Art. 18(1): the closed list of reasons to decline.
* Art. 19(3) and (4): common position, communicated by the coordinator unless otherwise agreed.
* Art. 20(3): commitments accepted where proportionate and sufficient.
* Art. 21(1): enforcement measures and penalties, situations (a) to (e) where they are in
  particular appropriate.
* Art. 22(1): closure.
* Art. 23(3): the European Banking Authority as observer for Directives 2014/17/EU and
  2014/92/EU.
* Art. 16(1) and Art. 26(1): alerts on a reasonable suspicion.
* Art. 27(3): external alerts do not bind.
* Art. 35(3): data stored no longer than 5 years from the three events listed.
* Art. 36: waiver of expenses and the applicant's liability for unfounded measures.
* Art. 37(1): enforcement priorities by 17 January 2020 and every 2 years.
* Art. 40(1): report by 17 January 2023.
* Art. 41: Regulation (EC) No 2006/2004 repealed with effect from 17 January 2020.
* Art. 42: entry into force on the twentieth day following publication (16 January 2018),
  application from 17 January 2020.
* Annex: 29 points in force (1 to 21 and 23 to 30; point 22 deleted), with the provisions to
  which some points are restricted and the consumer proviso of point 27; each act is linked to
  its module in this repository where there is one.

## Reuse

* `EuLaw.Institutions.population2026`, `unionPop` and `groupPop` for the population limb of
  Art. 3(4).
* `EuLaw.Time.Reg1182_71.periodEnd` for the 30-day, 1-month and 6-month periods.
* `EuLaw.Institutions.OfficialJournal.entryIntoForce` for Art. 42.
* `EuLaw.Consumer.UnfairTerms.PenaltyCase` (shared with the Unfair Commercial Practices
  Directive): the 4 % or EUR 2 million floors of Art. 8b(4) and (5) of Directive 93/13 and
  Art. 13(3) and (4) of Directive 2005/29 apply only to penalties imposed in coordinated actions
  under Art. 21 of this Regulation, not to those under Art. 12.

## Case law

None of the judgments CELLAR links to the Regulation interprets it. C-510/23 (judgment of
30 January 2025) rules on Arts. 11 and 13 of Directive 2005/29; in para. 59 the Court notes that a
rigid national time limit may prevent the national authority from cooperating fully in the
network established by this Regulation. It is background to Art. 4 only and is not modelled.

## Assumptions

1. Art. 3(2) and 3(3)(a): the three connecting Member States (origin of the act, establishment
   of the trader, evidence or assets) are alternatives, given as a list of "anchors". The
   infringement is intra-Union if, for some anchor, consumers in a Member State other than that
   anchor are harmed; widespread under point (a) if, for one and the same anchor, consumers in
   at least two Member States other than it are harmed. A trader with no anchor in the Union
   (empty list) has neither.
2. Art. 3(3)(b): "common features, including the same unlawful practice, the same interest being
   infringed and ... occurring concurrently" is read as requiring the same trader, the same
   practice and the same interest (identifiers) and a common day on which all the acts occur
   (pairwise overlapping periods). An act is counted in the Member States whose consumers it
   harms.
3. Art. 3(4): the Regulation does not say which population figures apply; the population is a
   parameter. The worked examples use the Council figures for 2026
   (`EuLaw.Institutions.population2026`). "At least two-thirds" is tested exactly:
   `3 * n ≥ 2 * 27` (so at least 18 Member States) and `3 * p ≥ 2 * total`.
4. Arts. 11(1) and 12(1): the periods run from receipt of the request by the requested authority
   and are computed under Regulation 1182/71 (`periodEnd`). An agreed period (Art. 11(1)) or a
   reasoned extension (Art. 12(1)) is an input.
5. Art. 14(2), second subparagraph: the proviso is read as removing only ground (e).
6. Art. 35(3): the five-year storage limit is the last day of the period under Art. 3(2)(c) of
   Regulation 1182/71 without the working-day extension of its Art. 3(4), because it is a
   maximum and not a time limit for an act.
7. Qualitative duties (resources, effective cooperation, proportionality, effective,
   proportionate and dissuasive penalties, sufficiency of commitments) are Boolean inputs.
8. Art. 9(5): whether the Annex act provides for penalties is an input; it was not checked act
   by act. The Annex is taken as worded in the consolidated text; repeals of listed acts and
   correlation clauses in later acts were not checked.

Not modelled: Arts. 1, 4, 5, 6, 8, 13, 24, 25, 28 to 34, 38 and 39 (organisation, languages,
exchange of information, sweeps, confidentiality, comitology) beyond the citations below.
-/

namespace EuLaw.Consumer.CPC

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.Institutions (MemberState allStates unionPop groupPop)

/-! ## Dates (Arts. 37, 40, 41 and 42) -/

/-- Art. 42: publication in OJ L 345 of 27 December 2017. -/
def published : Date := ⟨2017, 12, 27⟩

/-- Art. 42, first paragraph: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 42, second paragraph: the Regulation applies from 17 January 2020; Art. 41: Regulation
    (EC) No 2006/2004 is repealed with effect from the same day. -/
def applicationDate : Date := ⟨2020, 1, 17⟩

/-- Art. 42, second paragraph: the Regulation applies on `d`. -/
def applies (d : Date) : Bool := decide (applicationDate ≤ d)

/-- Art. 41: which cooperation regulation governs on a given day. -/
inductive Regime where
  /-- Regulation (EC) No 2006/2004, until 16 January 2020. -/
  | reg2006_2004
  /-- This Regulation, from 17 January 2020 (Arts. 41 and 42). -/
  | reg2017_2394
  deriving DecidableEq, Repr

/-- Arts. 41 and 42: the regime on `d`. -/
def regimeAt (d : Date) : Regime := if applies d then .reg2017_2394 else .reg2006_2004

/-- Art. 37(1): the `n`-th exchange of enforcement priorities (n = 0 is 17 January 2020, then
    every 2 years). -/
def prioritiesDue (n : Nat) : Date := ⟨2020 + 2 * n, 1, 17⟩

/-- Art. 40(1): the Commission's report on the application of the Regulation. -/
def reportDue : Date := ⟨2023, 1, 17⟩

/-- Art. 42: entry into force on 16 January 2018. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2018, 1, 16⟩ := by decide

/-! ## Annex: Union laws that protect consumers' interests (Art. 3(1)) -/

/-- Annex: the acts listed (Art. 3(1)), in the order of the points. -/
inductive AnnexAct where
  /-- Point 1: Directive 93/13/EEC (unfair terms). -/
  | unfairTerms
  /-- Point 2: Directive 98/6/EC (price indication). -/
  | priceIndication
  /-- Point 3: Directive (EU) 2019/771 (sale of goods), inserted by that Directive. -/
  | saleOfGoods
  /-- Point 4: Directive 2000/31/EC (electronic commerce). -/
  | eCommerce
  /-- Point 5: Directive 2001/83/EC, Arts. 86 to 100 (advertising of medicinal products). -/
  | medicinalProducts
  /-- Point 6: Directive 2002/58/EC, Art. 13 (unsolicited communications). -/
  | ePrivacy
  /-- Point 7: Directive 2002/65/EC (distance marketing of financial services). -/
  | distanceFinancial
  /-- Point 8: Regulation (EC) No 261/2004 (air passengers). -/
  | airPassengers
  /-- Point 9: Directive 2005/29/EC (unfair commercial practices). -/
  | unfairCommercialPractices
  /-- Point 10: Regulation (EC) No 1107/2006 (disabled air passengers). -/
  | reducedMobilityAir
  /-- Point 11: Directive 2006/114/EC, Art. 1, Art. 2(c) and Arts. 4 to 8. -/
  | misleadingAdvertising
  /-- Point 12: Directive 2006/123/EC, Art. 20 (services). -/
  | services
  /-- Point 13: Regulation (EC) No 1371/2007 (rail passengers). -/
  | railPassengers
  /-- Point 14: Directive 2008/48/EC (consumer credit). -/
  | consumerCredit
  /-- Point 15: Regulation (EC) No 1008/2008, Arts. 22, 23 and 24 (air services). -/
  | airServices
  /-- Point 16: Directive 2008/122/EC (timeshare). -/
  | timeshare
  /-- Point 17: Directive 2010/13/EU, Arts. 9, 10, 11 and 19 to 26 (audiovisual media). -/
  | audiovisualMedia
  /-- Point 18: Regulation (EU) No 1177/2010 (sea and inland waterway passengers). -/
  | seaPassengers
  /-- Point 19: Regulation (EU) No 181/2011 (bus and coach passengers). -/
  | busPassengers
  /-- Point 20: Directive 2011/83/EU (consumer rights). -/
  | consumerRights
  /-- Point 21: Directive 2013/11/EU, Art. 13 (consumer ADR). -/
  | adr
  /-- Point 23: Directive 2014/17/EU, the listed provisions (mortgage credit). -/
  | mortgageCredit
  /-- Point 24: Directive 2014/92/EU, Arts. 3 to 18 and Art. 20(2) (payment accounts). -/
  | paymentAccounts
  /-- Point 25: Directive (EU) 2015/2302 (package travel). -/
  | packageTravel
  /-- Point 26: Regulation (EU) 2017/1128 (portability of online content). -/
  | portability
  /-- Point 27: Regulation (EU) 2018/302 (geo-blocking), only when the customer is a consumer. -/
  | geoBlocking
  /-- Point 28: Directive (EU) 2019/770 (digital content). -/
  | digitalContent
  /-- Point 29: Regulation (EU) 2023/2854 (Data Act). -/
  | dataAct
  /-- Point 30: Directive (EU) 2024/1799 (repair of goods). -/
  | repair
  deriving DecidableEq, Repr

open AnnexAct

/-- Annex: all the acts listed, in order. -/
def annexActs : List AnnexAct :=
  [unfairTerms, priceIndication, saleOfGoods, eCommerce, medicinalProducts, ePrivacy,
   distanceFinancial, airPassengers, unfairCommercialPractices, reducedMobilityAir,
   misleadingAdvertising, services, railPassengers, consumerCredit, airServices, timeshare,
   audiovisualMedia, seaPassengers, busPassengers, consumerRights, adr, mortgageCredit,
   paymentAccounts, packageTravel, portability, geoBlocking, digitalContent, dataAct, repair]

/-- Annex: the point number of each act. Point 22 was deleted by Regulation (EU) 2024/3228. -/
def AnnexAct.point : AnnexAct → Nat
  | unfairTerms => 1 | priceIndication => 2 | saleOfGoods => 3 | eCommerce => 4
  | medicinalProducts => 5 | ePrivacy => 6 | distanceFinancial => 7 | airPassengers => 8
  | unfairCommercialPractices => 9 | reducedMobilityAir => 10 | misleadingAdvertising => 11
  | services => 12 | railPassengers => 13 | consumerCredit => 14 | airServices => 15
  | timeshare => 16 | audiovisualMedia => 17 | seaPassengers => 18 | busPassengers => 19
  | consumerRights => 20 | adr => 21 | mortgageCredit => 23 | paymentAccounts => 24
  | packageTravel => 25 | portability => 26 | geoBlocking => 27 | digitalContent => 28
  | dataAct => 29 | repair => 30

/-- Annex: points deleted (point 22, by Regulation (EU) 2024/3228). -/
def deletedPoints : List Nat := [22]

/-- Annex: the CELEX number of each act. -/
def AnnexAct.celex : AnnexAct → String
  | unfairTerms => "31993L0013" | priceIndication => "31998L0006"
  | saleOfGoods => "32019L0771" | eCommerce => "32000L0031"
  | medicinalProducts => "32001L0083" | ePrivacy => "32002L0058"
  | distanceFinancial => "32002L0065" | airPassengers => "32004R0261"
  | unfairCommercialPractices => "32005L0029" | reducedMobilityAir => "32006R1107"
  | misleadingAdvertising => "32006L0114" | services => "32006L0123"
  | railPassengers => "32007R1371" | consumerCredit => "32008L0048"
  | airServices => "32008R1008" | timeshare => "32008L0122"
  | audiovisualMedia => "32010L0013" | seaPassengers => "32010R1177"
  | busPassengers => "32011R0181" | consumerRights => "32011L0083"
  | adr => "32013L0011" | mortgageCredit => "32014L0017"
  | paymentAccounts => "32014L0092" | packageTravel => "32015L2302"
  | portability => "32017R1128" | geoBlocking => "32018R0302"
  | digitalContent => "32019L0770" | dataAct => "32023R2854"
  | repair => "32024L1799"

/-- Annex: the provisions to which a point is restricted (`none`: the whole act). -/
def AnnexAct.restrictedTo : AnnexAct → Option String
  | medicinalProducts => some "Articles 86 to 100"
  | ePrivacy => some "Article 13"
  | misleadingAdvertising => some "Article 1, point (c) of Article 2 and Articles 4 to 8"
  | services => some "Article 20"
  | airServices => some "Articles 22, 23 and 24"
  | audiovisualMedia => some "Articles 9, 10, 11 and Articles 19 to 26"
  | adr => some "Article 13"
  | mortgageCredit =>
      some "Articles 10, 11, 13, 14, 15, 16, 17, 18, 21, 22, 23, Chapter 10 and Annexes I and II"
  | paymentAccounts => some "Articles 3 to 18 and Article 20(2)"
  | geoBlocking => some "only when the customer is a consumer (Article 2(12) of that Regulation)"
  | _ => none

/-- Annex: the amending act that inserted the point (`none`: in the original text). -/
def AnnexAct.insertedBy : AnnexAct → Option String
  | saleOfGoods => some "Directive (EU) 2019/771"
  | geoBlocking => some "Regulation (EU) 2018/302"
  | digitalContent => some "Directive (EU) 2019/770"
  | dataAct => some "Regulation (EU) 2023/2854"
  | repair => some "Directive (EU) 2024/1799"
  | _ => none

/-- Annex: the module of this repository that models the act, where there is one (paths as in
    `tools/coverage/coverage.py`). Directive 2024/1799 has no module of its own; its amendments
    to Directive 2019/771 are in `Consumer/Dir2019_771`. -/
def AnnexAct.module : AnnexAct → Option String
  | unfairTerms => some "Consumer/UnfairTerms"
  | priceIndication => some "Consumer/PriceIndication"
  | saleOfGoods => some "Consumer/Dir2019_771"
  | eCommerce => some "Digital/ECommerce"
  | medicinalProducts => some "Health/"
  | ePrivacy => some "Digital/EPrivacy"
  | airPassengers => some "AirPassenger/"
  | unfairCommercialPractices => some "Consumer/UnfairCommercialPractices"
  | misleadingAdvertising => some "Consumer/MisleadingAdvertising"
  | services => some "InternalMarket/ServicesDirective"
  | airServices => some "Aviation/AirServices"
  | audiovisualMedia => some "Digital/AudiovisualMedia"
  | seaPassengers => some "Transport/SeaPassengers"
  | busPassengers => some "Transport/BusPassengers"
  | consumerRights => some "Consumer/Dir2011_83"
  | adr => some "Consumer/ADR"
  | mortgageCredit => some "Consumer/MortgageCredit"
  | paymentAccounts => some "Finance/PaymentAccounts"
  | packageTravel => some "Consumer/PackageTravel"
  | digitalContent => some "Consumer/Dir2019_770"
  | dataAct => some "Digital/DataAct"
  | _ => none

/-- Art. 2(10): Chapter III (mutual assistance) does not apply to intra-Union infringements of
    Directives 2014/17/EU and 2014/92/EU (Annex, points 23 and 24). -/
def AnnexAct.chapterIIIExcluded : AnnexAct → Bool
  | mortgageCredit => true
  | paymentAccounts => true
  | _ => false

/-- Art. 23(3): where a coordinated action concerns the acts of Art. 2(10), the coordinator
    invites the European Banking Authority as an observer. -/
def ebaObserver (a : AnnexAct) : Bool := a.chapterIIIExcluded

/-- Annex: the Union law floors of 4 % of turnover or EUR 2 million for penalties imposed under
    Art. 21 are modelled in this repository for points 1 and 9 (Art. 8b of Directive 93/13 and
    Art. 13 of Directive 2005/29); the other acts were not checked. -/
def AnnexAct.art21FloorModelled : AnnexAct → Bool
  | unfairTerms => true
  | unfairCommercialPractices => true
  | _ => false

/-! ## Infringements (Arts. 2 and 3) -/

/-- Art. 3(2) to (4): a set of Member States, as a predicate (so that no State counts twice). -/
abbrev StateSet := MemberState → Bool

/-- Helper for Art. 3: the Member States of a set, in the order of `allStates`. -/
def statesIn (s : StateSet) : List MemberState := allStates.filter s

/-- Helper for Art. 3: the number of Member States in a set. -/
def stateCount (s : StateSet) : Nat := (statesIn s).length

/-- Helper for Art. 3(4): the population of a set of Member States, with the figures `pop`. -/
def popOf (pop : MemberState → Nat) (s : StateSet) : Nat := groupPop pop (statesIn s)

/-- Helper for Art. 3(2) and 3(3)(a): the Member States of `s` other than `a`. -/
def outside (s : StateSet) (a : MemberState) : StateSet := fun x => s x && !decide (x = a)

/-- Art. 3(2) and (3): an act or omission contrary to a Union law that protects consumers'
    interests (Art. 3(1)). -/
structure Conduct where
  /-- Art. 3(1): the Annex act infringed. -/
  act : AnnexAct
  /-- Art. 3(3)(b): the trader (identifier). -/
  trader : Nat
  /-- Art. 3(3)(b): the unlawful practice (identifier). -/
  practice : Nat
  /-- Art. 3(3)(b): the interest infringed (identifier). -/
  interest : Nat
  /-- Art. 3(3)(b): first day of the conduct (day number). -/
  start : Nat
  /-- Art. 3(3)(b): last day of the conduct (day number). -/
  stop : Nat
  /-- Art. 3(2)(a) to (c) and 3(3)(a)(i) to (iii): the Member States where the act originated or
      took place, where the trader is established, and where evidence or assets are found. -/
  anchors : List MemberState
  /-- Art. 3(2) to (4) and (14): the Member States whose consumers' collective interests have
      been, are or are likely to be harmed. -/
  harmed : StateSet

/-- Art. 3(2): intra-Union infringement (Assumption 1). -/
def intraUnion (c : Conduct) : Bool :=
  c.anchors.any (fun a => decide (1 ≤ stateCount (outside c.harmed a)))

/-- Art. 3(3)(a): widespread infringement, first limb: harm in at least two Member States other
    than one of the connecting Member States (Assumption 1). -/
def widespreadA (c : Conduct) : Bool :=
  c.anchors.any (fun a => decide (2 ≤ stateCount (outside c.harmed a)))

/-- Art. 3(3)(b): two acts share the features of the second limb (same trader, practice and
    interest; Assumption 2). -/
def sameFeatures (c d : Conduct) : Bool :=
  c.trader == d.trader && c.practice == d.practice && c.interest == d.interest

/-- Art. 3(3)(b): the acts occur concurrently (pairwise overlapping periods, hence a common day;
    Assumption 2). -/
def concurrent (cs : List Conduct) : Bool :=
  cs.all (fun c => cs.all (fun d => decide (c.start ≤ d.stop)))

/-- Art. 3(3)(b): acts or omissions with common features. -/
def commonFeatures : List Conduct → Bool
  | [] => false
  | c :: rest => rest.all (sameFeatures c) && concurrent (c :: rest)

/-- Art. 3(3)(b): the Member States harmed by a group of acts. -/
def patternHarmed (cs : List Conduct) : StateSet := fun s => cs.any (fun c => c.harmed s)

/-- Art. 3(3)(b): widespread infringement, second limb: at least three Member States. -/
def widespreadB (cs : List Conduct) : Bool :=
  commonFeatures cs && decide (3 ≤ stateCount (patternHarmed cs))

/-- Art. 3(3): the matter assessed, either one act or omission (point (a), and Art. 3(2)) or a
    group of acts or omissions (point (b)). -/
inductive Case where
  /-- One act or omission. -/
  | single (c : Conduct)
  /-- Several acts or omissions. -/
  | pattern (cs : List Conduct)

/-- Art. 3(4): the Member States harmed in a case. -/
def Case.harmed : Case → StateSet
  | .single c => c.harmed
  | .pattern cs => patternHarmed cs

/-- Art. 3(3): widespread infringement. -/
def widespread : Case → Bool
  | .single c => widespreadA c
  | .pattern cs => widespreadB cs

/-- Art. 3(2): the case contains an intra-Union infringement. -/
def intraUnionCase : Case → Bool
  | .single c => intraUnion c
  | .pattern cs => cs.any intraUnion

/-- Art. 3(4): at least two-thirds of the Member States accounting together for at least
    two-thirds of the population of the Union (with the figures `pop`; Assumption 3). -/
def twoThirds (pop : MemberState → Nat) (s : StateSet) : Bool :=
  decide (2 * allStates.length ≤ 3 * stateCount s) && decide (2 * unionPop pop ≤ 3 * popOf pop s)

/-- Art. 3(4): widespread infringement with a Union dimension. -/
def unionDimension (pop : MemberState → Nat) (k : Case) : Bool :=
  widespread k && twoThirds pop k.harmed

/-- Art. 3(5) and Art. 2(1): infringement covered by the Regulation. -/
def covered (pop : MemberState → Nat) (k : Case) : Bool :=
  intraUnionCase k || widespread k || unionDimension pop k

/-- Art. 2(1): a matter, with whether the infringement has ceased before enforcement. -/
structure Matter where
  /-- Art. 3: the acts or omissions. -/
  case : Case
  /-- Art. 2(1): ceased before enforcement starts or is completed. -/
  ceased : Bool

/-- Art. 2(1): the Regulation applies to the matter. -/
def inScope (pop : MemberState → Nat) (m : Matter) : Bool := covered pop m.case

/-! ### Theorems on the definitions -/

/-- Art. 3(4): there are 27 Member States. -/
theorem allStates_length : allStates.length = 27 := rfl

/-- Art. 3(3)(a) and 3(2): a widespread infringement under point (a) is intra-Union. -/
theorem intraUnion_of_widespreadA (c : Conduct) (h : widespreadA c = true) :
    intraUnion c = true := by
  unfold widespreadA at h
  unfold intraUnion
  rw [List.any_eq_true] at h ⊢
  obtain ⟨a, ha, h2⟩ := h
  refine ⟨a, ha, ?_⟩
  simp only [decide_eq_true_eq] at h2 ⊢
  omega

/-- Art. 3(4): a widespread infringement with a Union dimension is a widespread infringement. -/
theorem widespread_of_unionDimension (pop : MemberState → Nat) (k : Case)
    (h : unionDimension pop k = true) : widespread k = true := by
  unfold unionDimension at h
  simp only [Bool.and_eq_true] at h
  exact h.1

/-- Art. 3(4): a Union dimension needs at least 18 of the 27 Member States. -/
theorem eighteen_of_twoThirds (pop : MemberState → Nat) (s : StateSet)
    (h : twoThirds pop s = true) : 18 ≤ stateCount s := by
  unfold twoThirds at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  rw [allStates_length] at h
  omega

/-- Art. 3(5): the Union dimension adds nothing to coverage: an infringement is covered iff it is
    intra-Union or widespread. -/
theorem covered_iff (pop : MemberState → Nat) (k : Case) :
    covered pop k = (intraUnionCase k || widespread k) := by
  unfold covered
  cases hu : unionDimension pop k
  · simp
  · have := widespread_of_unionDimension pop k hu
    simp [this]

/-- Art. 2(1): whether the infringement has ceased does not affect the scope. -/
theorem inScope_ceased (pop : MemberState → Nat) (k : Case) :
    inScope pop ⟨k, true⟩ = inScope pop ⟨k, false⟩ := rfl

/-- Art. 3(2): a single widespread act under point (a) is covered as an intra-Union
    infringement too. -/
theorem single_widespread_intraUnion (c : Conduct) (h : widespread (.single c) = true) :
    intraUnionCase (.single c) = true :=
  intraUnion_of_widespreadA c h

/-- Helper for Art. 3(3)(a): removing one Member State removes at most one from a list filter. -/
theorem length_filter_le_split {α : Type} [DecidableEq α] (l : List α) (p : α → Bool) (a : α) :
    (l.filter p).length ≤
      (l.filter (fun x => p x && !decide (x = a))).length +
        (l.filter (fun x => decide (x = a))).length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.filter_cons]
    by_cases hx : x = a
    · subst hx
      cases hp : p x <;> simp <;> omega
    · cases hp : p x <;> simp [hx] <;> omega

/-- Helper for Art. 3: each Member State occurs once in `allStates`. -/
theorem filter_eq_one (a : MemberState) :
    (allStates.filter (fun x => decide (x = a))).length = 1 := by
  cases a <;> decide

/-- Helper for Art. 3(3)(a): leaving out one anchor loses at most one Member State. -/
theorem stateCount_le_outside (s : StateSet) (a : MemberState) :
    stateCount s ≤ stateCount (outside s a) + 1 := by
  have h1 := length_filter_le_split allStates s a
  rw [filter_eq_one] at h1
  exact h1

/-- Art. 3(3)(a): harm in at least three Member States, with any connecting Member State in the
    Union, makes a single act widespread. -/
theorem widespreadA_of_three (c : Conduct) {a : MemberState} (ha : a ∈ c.anchors)
    (h3 : 3 ≤ stateCount c.harmed) : widespreadA c = true := by
  unfold widespreadA
  rw [List.any_eq_true]
  refine ⟨a, ha, ?_⟩
  have := stateCount_le_outside c.harmed a
  simp only [decide_eq_true_eq]
  omega

/-- Art. 3(4): a single act with a connecting Member State in the Union that harms consumers in
    two-thirds of the Member States and of the population has a Union dimension. -/
theorem unionDimension_single (pop : MemberState → Nat) (c : Conduct) {a : MemberState}
    (ha : a ∈ c.anchors) (h : twoThirds pop c.harmed = true) :
    unionDimension pop (.single c) = true := by
  have h18 := eighteen_of_twoThirds pop c.harmed h
  have hw := widespreadA_of_three c ha (by omega)
  unfold unionDimension
  simp only [widespread, Case.harmed, hw, h, Bool.and_self]

/-- Helper for Art. 3: a filter by a weaker predicate is at least as long. -/
theorem length_filter_mono {α : Type} (l : List α) (p q : α → Bool)
    (h : ∀ x, p x = true → q x = true) : (l.filter p).length ≤ (l.filter q).length := by
  induction l with
  | nil => simp
  | cons x xs ih =>
    simp only [List.filter_cons]
    cases hp : p x
    · cases hq : q x <;> simp <;> omega
    · have hq := h x hp
      simp [hq] <;> omega

/-- Art. 3(2): an intra-Union infringement remains one if more Member States are harmed. -/
theorem intraUnion_mono (c : Conduct) (h' : StateSet) (hsub : ∀ s, c.harmed s = true → h' s = true)
    (h : intraUnion c = true) : intraUnion { c with harmed := h' } = true := by
  unfold intraUnion at h ⊢
  rw [List.any_eq_true] at h ⊢
  obtain ⟨a, ha, h2⟩ := h
  refine ⟨a, ha, ?_⟩
  simp only [decide_eq_true_eq] at h2 ⊢
  have : stateCount (outside c.harmed a) ≤ stateCount (outside h' a) := by
    unfold stateCount statesIn outside
    apply length_filter_mono
    intro x hx
    simp only [Bool.and_eq_true] at hx ⊢
    exact ⟨hsub x hx.1, hx.2⟩
  omega

/-- Art. 3(3)(a): a widespread infringement remains one if more Member States are harmed. -/
theorem widespreadA_mono (c : Conduct) (h' : StateSet)
    (hsub : ∀ s, c.harmed s = true → h' s = true)
    (h : widespreadA c = true) : widespreadA { c with harmed := h' } = true := by
  unfold widespreadA at h ⊢
  rw [List.any_eq_true] at h ⊢
  obtain ⟨a, ha, h2⟩ := h
  refine ⟨a, ha, ?_⟩
  simp only [decide_eq_true_eq] at h2 ⊢
  have : stateCount (outside c.harmed a) ≤ stateCount (outside h' a) := by
    unfold stateCount statesIn outside
    apply length_filter_mono
    intro x hx
    simp only [Bool.and_eq_true] at hx ⊢
    exact ⟨hsub x hx.1, hx.2⟩
  omega

/-- Art. 3(2): a purely domestic act (every connecting Member State is the harmed Member
    State) is not intra-Union. -/
theorem domestic_not_intraUnion (c : Conduct) (m : MemberState)
    (hanch : ∀ a ∈ c.anchors, a = m) (hh : ∀ s, c.harmed s = true → s = m) :
    intraUnion c = false := by
  unfold intraUnion
  rw [List.any_eq_false]
  intro a ha
  have ham := hanch a ha
  subst ham
  have : stateCount (outside c.harmed a) = 0 := by
    unfold stateCount statesIn outside
    rw [List.length_eq_zero_iff, List.filter_eq_nil_iff]
    intro x _ hx
    simp at hx
    exact hx.2 (hh x hx.1)
  simp [this]

/-! ## Minimum powers (Arts. 9 and 10) -/

/-- Art. 9(3), (4), (6) and (7): the minimum powers. -/
inductive Power where
  /-- Art. 9(3)(a): access to documents, data or information. -/
  | access
  /-- Art. 9(3)(b): require information, including financial and data flows. -/
  | requireInformation
  /-- Art. 9(3)(c): on-site inspections. -/
  | inspection
  /-- Art. 9(3)(d): test purchases, also under a cover identity. -/
  | testPurchase
  /-- Art. 9(4)(a): interim measures. -/
  | interimMeasures
  /-- Art. 9(4)(b): commitments to cease the infringement. -/
  | cessationCommitments
  /-- Art. 9(4)(c): remedial commitments for consumers. -/
  | remedialCommitments
  /-- Art. 9(4)(d): informing consumers how to seek compensation. -/
  | informOnCompensation
  /-- Art. 9(4)(e): written order of cessation. -/
  | cessationOrder
  /-- Art. 9(4)(f): bringing about cessation or prohibition. -/
  | cessationOrProhibition
  /-- Art. 9(4)(g): measures on online interfaces. -/
  | onlineInterface
  /-- Art. 9(4)(h): penalties, such as fines or periodic penalty payments. -/
  | penalties
  /-- Art. 9(6): investigations or proceedings on own initiative. -/
  | ownInitiative
  /-- Art. 9(7): publication of decisions, commitments and orders. -/
  | publication
  deriving DecidableEq, Repr

/-- Art. 9(1): every minimum power. -/
def allPowers : List Power :=
  [.access, .requireInformation, .inspection, .testPurchase, .interimMeasures,
   .cessationCommitments, .remedialCommitments, .informOnCompensation, .cessationOrder,
   .cessationOrProhibition, .onlineInterface, .penalties, .ownInitiative, .publication]

/-- Art. 9(3): investigation powers. -/
def Power.investigation : Power → Bool
  | .access | .requireInformation | .inspection | .testPurchase => true
  | _ => false

/-- Art. 9(4): enforcement powers. -/
def Power.enforcement : Power → Bool
  | .interimMeasures | .cessationCommitments | .remedialCommitments | .informOnCompensation
  | .cessationOrder | .cessationOrProhibition | .onlineInterface | .penalties => true
  | _ => false

/-- Art. 9(1) and (2): a Member State complies if every minimum power can be exercised by at
    least one of its competent authorities (each given by the list of its powers). -/
def complies (authorities : List (List Power)) : Bool :=
  allPowers.all (fun p => authorities.any (fun a => a.contains p))

/-- Art. 9(4)(g): the measures on online interfaces. -/
inductive OnlineMeasure where
  /-- Art. 9(4)(g)(i): remove content, restrict access or order a warning. -/
  | removeRestrictOrWarn
  /-- Art. 9(4)(g)(ii): order a hosting service provider to remove, disable or restrict
      access. -/
  | hostingOrder
  /-- Art. 9(4)(g)(iii): order domain registries or registrars to delete a domain name, where
      appropriate. -/
  | domainDeletion
  deriving DecidableEq, Repr

/-- Art. 9(4)(g): the online-interface power may be used only where no other effective means are
    available and in order to avoid the risk of serious harm to the collective interests of
    consumers. -/
def onlineMeasureAvailable (noOtherEffectiveMeans seriousHarmRisk : Bool) : Bool :=
  noOtherEffectiveMeans && seriousHarmRisk

/-- Art. 9(4), last subparagraph: criteria to which due regard is given in setting penalties. -/
inductive PenaltyCriterion where
  /-- The nature of the infringement. -/
  | nature
  /-- Its gravity. -/
  | gravity
  /-- Its duration. -/
  | duration
  deriving DecidableEq, Repr

/-- Art. 9(5): the legal basis of a penalty for an infringement covered by the Regulation. -/
inductive PenaltyBasis where
  /-- The power of Art. 9(4)(h), where the Annex act provides for penalties. -/
  | regulation
  /-- Only national law, where the Annex act does not provide for penalties. -/
  | nationalLawOnly
  deriving DecidableEq, Repr

/-- Art. 9(5): the penalty power applies where the Annex act provides for penalties (an input,
    Assumption 8). -/
def penaltyBasis (annexActProvidesPenalties : Bool) : PenaltyBasis :=
  if annexActProvidesPenalties then .regulation else .nationalLawOnly

/-- Art. 10(1): the ways in which the powers are exercised. -/
inductive ExerciseMode where
  /-- Art. 10(1)(a): directly. -/
  | direct
  /-- Art. 10(1)(b): by recourse to other competent or public authorities. -/
  | otherAuthorities
  /-- Art. 10(1)(c): by instructing designated bodies (Art. 7). -/
  | designatedBodies
  /-- Art. 10(1)(d): by application to courts. -/
  | courts
  deriving DecidableEq, Repr

/-- Art. 10(2): the exercise of the powers is lawful only if proportionate and compliant with
    Union and national law and the Charter (inputs). -/
def lawfulExercise (proportionate compliantWithLawAndCharter : Bool) : Bool :=
  proportionate && compliantWithLawAndCharter

/-- Art. 7(1): a designated body may be instructed only if all the competent authorities
    concerned agree that it is at least as efficient and effective. -/
def mayInstructDesignatedBody (agreements : List Bool) : Bool := agreements.all id

/-- Art. 7(3): the instructing authority remains obliged if the designated body fails without
    delay or the authorities concerned do not agree. -/
def instructingAuthorityObliged (bodyFailed authoritiesAgree : Bool) : Bool :=
  bodyFailed || !authoritiesAgree

/-- Art. 9(1) and (2): a single authority with every power complies. -/
theorem complies_single : complies [allPowers] = true := by decide

/-- Art. 9(2): adding a competent authority never breaks compliance. -/
theorem complies_cons (b : List Power) (as : List (List Power)) (h : complies as = true) :
    complies (b :: as) = true := by
  unfold complies at h ⊢
  rw [List.all_eq_true] at h ⊢
  intro p hp
  have := h p hp
  rw [List.any_cons, this, Bool.or_true]

/-- Art. 9(1): an authority without the penalty power does not comply on its own. -/
theorem no_penalties_not_complies :
    complies [allPowers.filter (· != .penalties)] = false := by decide

/-- Art. 9(3) and (4): no power is both an investigation and an enforcement power. -/
theorem investigation_enforcement_disjoint (p : Power) :
    !(p.investigation && p.enforcement) = true := by
  cases p <;> rfl

/-! ## Mutual assistance (Chapter III, Arts. 11 to 14 and 36) -/

/-- Art. 2(10): Chapter III applies to an intra-Union infringement of the Annex act `a`. -/
def mutualAssistanceApplies (a : AnnexAct) : Bool := !a.chapterIIIExcluded

/-- Art. 11(1): the last day (day number) to provide the information: 30 days from receipt of
    the request unless another period is agreed (Assumption 4). -/
def informationDeadline (hol : List Date) (received : Date) (agreedDays : Option Nat) : Nat :=
  periodEnd hol received (.days (agreedDays.getD 30))

/-- Art. 12(1): the last day (day number) to take the enforcement measures: 6 months from receipt
    of the request, unless the requested authority gives specific reasons for extending that
    period (the extended period is then an input, Assumption 4). -/
def enforcementDeadline (hol : List Date) (received : Date) (reasonedExtension : Option Period) :
    Nat :=
  periodEnd hol received (reasonedExtension.getD (.months 6))

/-- Art. 14(1): the grounds on which a request for information may be refused (closed list). -/
inductive InfoRefusal where
  /-- Art. 14(1)(a): the information is not needed. -/
  | notNeeded
  /-- Art. 14(1)(b): the applicant does not agree that Art. 33 applies. -/
  | confidentialityDisagreement
  /-- Art. 14(1)(c): criminal investigations or judicial proceedings already initiated against
      the same trader for the same infringement. -/
  | parallelProceedings
  deriving DecidableEq, Repr

/-- Art. 14(2): the grounds on which a request for enforcement measures may be refused (closed
    list). -/
inductive EnforcementRefusal where
  /-- Art. 14(2)(a): criminal investigations, judicial proceedings, judgment, court settlement or
      judicial order. -/
  | judicial
  /-- Art. 14(2)(b): enforcement powers already exercised or an administrative decision
      adopted. -/
  | administrative
  /-- Art. 14(2)(c): no intra-Union infringement after an appropriate investigation. -/
  | noInfringement
  /-- Art. 14(2)(d): the applicant has not provided the information of Art. 13(1). -/
  | insufficientInformation
  /-- Art. 14(2)(e): commitments accepted, with a time limit not yet passed. -/
  | commitmentsPending
  deriving DecidableEq, Repr

/-- Art. 14(1)(c) and 14(2)(a): where the parallel proceedings are. -/
structure ParallelProceedings where
  /-- In the Member State of the requested authority. -/
  inRequestedState : Bool
  /-- In the Member State of the applicant authority. -/
  inApplicantState : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2)(e): commitments accepted by the requested authority. -/
structure Commitments where
  /-- The commitments were accepted. -/
  accepted : Bool
  /-- The time limit for ceasing the infringement. -/
  timeLimit : Date
  /-- The trader implemented them. -/
  implemented : Bool
  deriving DecidableEq, Repr

/-- Art. 14(1): a ground for refusing a request for information is available on the facts. -/
def InfoRefusal.holds (p : ParallelProceedings) : InfoRefusal → Bool
  | .parallelProceedings => p.inRequestedState || p.inApplicantState
  | _ => true

/-- Art. 14(2), and its second subparagraph (Assumption 5): a ground for refusing a request for
    enforcement measures is available on `today`. -/
def EnforcementRefusal.holds (p : ParallelProceedings) (c : Commitments) (today : Date) :
    EnforcementRefusal → Bool
  | .judicial => p.inRequestedState
  | .commitmentsPending => c.accepted && decide (today ≤ c.timeLimit)
  | _ => true

/-- Art. 14(1): the requested authority may refuse the request for information. -/
def mayRefuseInformation (p : ParallelProceedings) (grounds : List InfoRefusal) : Bool :=
  grounds.any (·.holds p)

/-- Art. 14(2): the requested authority may refuse the request for enforcement measures. -/
def mayRefuseEnforcement (p : ParallelProceedings) (c : Commitments) (today : Date)
    (grounds : List EnforcementRefusal) : Bool :=
  grounds.any (·.holds p c today)

/-- Art. 14(2), second subparagraph: the trader failed to implement the commitments within the
    time limit. -/
def failedToImplement (c : Commitments) (today : Date) : Bool :=
  c.accepted && decide (c.timeLimit < today) && !c.implemented

/-- Art. 36(1) and (2): the applicant's Member State is liable for costs and losses only for
    enforcement measures under Art. 12 dismissed by a court as unfounded on the substance. -/
def applicantLiableForCosts (art12Measure dismissedAsUnfoundedOnSubstance : Bool) : Bool :=
  art12Measure && dismissedAsUnfoundedOnSubstance

/-- Art. 11(1): the default period ends no earlier than 30 days after receipt. -/
theorem informationDeadline_ge (hol : List Date) (received : Date) :
    received.toDays + 30 ≤ informationDeadline hol received none :=
  days_le_periodEnd hol received 30

/-- Art. 11(1): an agreed period replaces the 30 days. -/
theorem informationDeadline_agreed (hol : List Date) (received : Date) (n : Nat) :
    informationDeadline hol received (some n) = periodEnd hol received (.days n) := rfl

/-- Art. 11(1): the deadline never falls on a weekend or holiday (Regulation 1182/71). -/
theorem informationDeadline_working (hol : List Date) (received : Date) (o : Option Nat) :
    isWorkingDay hol (informationDeadline hol received o) = true :=
  periodEnd_isWorking hol received _

/-- Art. 14(2), second subparagraph: once the trader has failed to implement the commitments in
    time, ground (e) no longer allows a refusal. -/
theorem failed_commitments_no_refusal (p : ParallelProceedings) (c : Commitments) (today : Date)
    (h : failedToImplement c today = true) :
    mayRefuseEnforcement p c today [.commitmentsPending] = false := by
  unfold failedToImplement at h
  simp only [Bool.and_eq_true, decide_eq_true_eq] at h
  have hlt : c.timeLimit.toDays < today.toDays := h.1.2
  simp only [mayRefuseEnforcement, List.any_cons, List.any_nil, Bool.or_false,
    EnforcementRefusal.holds]
  have : ¬ (today.toDays ≤ c.timeLimit.toDays) := by omega
  have h' : decide (today ≤ c.timeLimit) = false := decide_eq_false this
  simp [h']

/-- Art. 14(1)(c) and 14(2)(a): proceedings that allow refusing enforcement also allow refusing
    information. -/
theorem judicial_implies_info (p : ParallelProceedings) (c : Commitments) (today : Date)
    (h : EnforcementRefusal.judicial.holds p c today = true) :
    InfoRefusal.parallelProceedings.holds p = true := by
  simp only [EnforcementRefusal.holds] at h
  simp [InfoRefusal.holds, h]

/-- Art. 14: without a ground, a request can never be refused. -/
theorem no_ground_no_refusal (p : ParallelProceedings) (c : Commitments) (today : Date) :
    mayRefuseInformation p [] = false ∧ mayRefuseEnforcement p c today [] = false :=
  ⟨rfl, rfl⟩

/-! ## Coordinated actions (Chapter IV, Arts. 15 to 23) -/

/-- Art. 15: matters under Chapter IV are decided by consensus of the authorities concerned. -/
def consensus (positions : List Bool) : Bool := positions.all id

/-- Art. 17: how the coordinated action was launched. -/
inductive Launch where
  /-- Art. 17(1): by agreement of the authorities concerned, on a reasonable suspicion of a
      widespread infringement. -/
  | byAuthorities
  /-- Art. 17(3): after a notification by the Commission of a suspected widespread infringement
      with a Union dimension. -/
  | afterCommissionNotice
  deriving DecidableEq, Repr

/-- Arts. 17(2) and (4): the coordinator. -/
inductive Coordinator where
  /-- A competent authority of the given Member State. -/
  | authority (m : MemberState)
  /-- The Commission. -/
  | commission
  deriving DecidableEq, Repr

/-- Art. 17(2) and (4): the coordinator is the authority designated by agreement, or the
    Commission if no agreement is reached; the Commission coordinates actions launched under
    Art. 17(3). -/
def coordinator (l : Launch) (agreed : Option MemberState) : Coordinator :=
  match l, agreed with
  | .afterCommissionNotice, _ => .commission
  | .byAuthorities, some m => .authority m
  | .byAuthorities, none => .commission

/-- Art. 17(3): the last day (day number) to notify the results of the investigations: 1 month
    from the Commission's notification. -/
def resultsDeadline (hol : List Date) (notified : Date) : Nat :=
  periodEnd hol notified (.months 1)

/-- Art. 18(1): the reasons to decline taking part in a coordinated action (closed list). -/
inductive DeclineReason where
  /-- Art. 18(1)(a): criminal investigation, judicial proceedings, judgment or settlement. -/
  | judicial
  /-- Art. 18(1)(b): enforcement powers already exercised or administrative decision. -/
  | administrative
  /-- Art. 18(1)(c): negligible impact in that Member State. -/
  | negligibleImpact
  /-- Art. 18(1)(d): the infringement has not occurred in that Member State. -/
  | notOccurred
  /-- Art. 18(1)(e): commitments accepted and implemented in that Member State. -/
  | commitmentsImplemented
  deriving DecidableEq, Repr

/-- Art. 18(1)(e): the reason holds only if the commitments were accepted and implemented. -/
def DeclineReason.holds (accepted implemented : Bool) : DeclineReason → Bool
  | .commitmentsImplemented => accepted && implemented
  | _ => true

/-- Art. 18(1): a competent authority may decline to take part. -/
def mayDecline (accepted implemented : Bool) (reasons : List DeclineReason) : Bool :=
  reasons.any (·.holds accepted implemented)

/-- Art. 17(5) and 18: an authority concerned joins the coordinated action unless it declines
    for a reason of Art. 18(1). -/
def mustJoin (concerned : Bool) (accepted implemented : Bool) (reasons : List DeclineReason) :
    Bool :=
  concerned && !mayDecline accepted implemented reasons

/-- Art. 19(4): who communicates the common position to the trader. -/
def communicatesCommonPosition (c : Coordinator) (otherwiseAgreed : Option Coordinator) :
    Coordinator :=
  otherwiseAgreed.getD c

/-- Art. 20(3): commitments proportionate and sufficient to bring about cessation shall be
    accepted, with a time limit for implementation. -/
def acceptCommitments (proportionate sufficient : Bool) : Bool := proportionate && sufficient

/-- Art. 21(1)(a) to (e): situations in which enforcement measures are in particular
    appropriate (an open list: "in particular"). -/
structure Art21Facts where
  /-- Art. 21(1)(a): immediate enforcement action is necessary. -/
  immediateActionNecessary : Bool := false
  /-- Art. 21(1)(b): cessation through the proposed commitments is unlikely. -/
  unlikelyToCease : Bool := false
  /-- Art. 21(1)(c): no commitments before the expiry of the time limit set. -/
  noCommitmentsInTime : Bool := false
  /-- Art. 21(1)(d): the commitments proposed are insufficient. -/
  insufficientCommitments : Bool := false
  /-- Art. 21(1)(e): the commitments were not implemented within the time limit of
      Art. 20(3). -/
  notImplemented : Bool := false
  deriving DecidableEq, Repr

/-- Art. 21(1): one of the listed situations is present. -/
def Art21Facts.listed (f : Art21Facts) : Bool :=
  f.immediateActionNecessary || f.unlikelyToCease || f.noCommitmentsInTime ||
    f.insufficientCommitments || f.notImplemented

/-- Art. 21(1), second subparagraph, and Art. 12(1): the procedure under which a penalty is
    imposed. -/
inductive PenaltyRoute where
  /-- Art. 12(1): mutual assistance. -/
  | mutualAssistance
  /-- Art. 21(1): coordinated action. -/
  | coordinatedAction
  deriving DecidableEq, Repr

/-- Art. 21(1): the penalty case for Art. 8b of Directive 93/13 and Art. 13 of Directive 2005/29,
    whose 4 % or EUR 2 million floors apply only to penalties imposed under Art. 21. -/
def fineCase (r : PenaltyRoute) (turnover : Option Nat) : EuLaw.Consumer.UnfairTerms.PenaltyCase :=
  ⟨r == .coordinatedAction, turnover⟩

/-- Art. 22(1): the coordinated action is closed if the infringement has ceased or been
    prohibited in every Member State concerned, or no infringement was committed. -/
def closes (concerned : List MemberState) (ceasedOrProhibited : StateSet) (noInfringement : Bool) :
    Bool :=
  noInfringement || concerned.all ceasedOrProhibited

/-- Art. 15: one dissenting authority blocks a decision. -/
theorem consensus_blocked (ps : List Bool) : consensus (false :: ps) = false := rfl

/-- Art. 17(2): failing agreement, the Commission is the coordinator. -/
theorem coordinator_default : coordinator .byAuthorities none = .commission := rfl

/-- Art. 17(4): after a Commission notification, the Commission coordinates whatever the
    authorities agree. -/
theorem coordinator_unionDimension (a : Option MemberState) :
    coordinator .afterCommissionNotice a = .commission := rfl

/-- Art. 18(1)(e): commitments not yet implemented are no reason to decline. -/
theorem decline_needs_implementation (accepted : Bool) :
    mayDecline accepted false [.commitmentsImplemented] = false := by
  cases accepted <;> rfl

/-- Art. 20(3): insufficient commitments are never accepted. -/
theorem insufficient_not_accepted (p : Bool) : acceptCommitments p false = false := by
  cases p <;> rfl

/-- Art. 21(1)(d): commitments not accepted for insufficiency fall in a listed situation. -/
theorem rejected_listed (f : Art21Facts) (h : f.insufficientCommitments = true) :
    f.listed = true := by
  simp [Art21Facts.listed, h]

/-- Art. 21(1) with Art. 8b(4) of Directive 93/13: a fine imposed in a coordinated action has a
    Union-law floor for the national maximum. -/
theorem art21_floor (t : Option Nat) :
    (EuLaw.Consumer.UnfairTerms.minimumMaximum (fineCase .coordinatedAction t)).isSome = true := by
  cases t <;> rfl

/-- Art. 12(1) with Art. 8b(4) of Directive 93/13: a fine imposed under mutual assistance has no
    such floor. -/
theorem art12_no_floor (t : Option Nat) :
    EuLaw.Consumer.UnfairTerms.minimumMaximum (fineCase .mutualAssistance t) = none := rfl

/-- Art. 22(1): a finding that no infringement was committed closes the action. -/
theorem closes_noInfringement (c : List MemberState) (s : StateSet) : closes c s true = true := rfl

/-- Art. 23(3): the EBA observes exactly for the acts excluded from Chapter III by Art. 2(10). -/
theorem eba_iff (a : AnnexAct) : ebaObserver a = !mutualAssistanceApplies a := by
  cases a <;> rfl

/-! ## Alerts and the database (Arts. 16, 26, 27 and 35) -/

/-- Art. 16(1) and Art. 26(1): a competent authority must issue an alert on a reasonable suspicion
    that an infringement covered is taking place on its territory and may affect consumers in
    other Member States. -/
def mustAlert (reasonableSuspicion onTerritory mayAffectOtherStates : Bool) : Bool :=
  reasonableSuspicion && onTerritory && mayAffectOtherStates

/-- Art. 27(3): competent authorities are not bound to act on an external alert. -/
def boundByExternalAlert : Bool := false

/-- Art. 35(3): the event from which the five-year storage limit runs. -/
inductive RetentionEvent where
  /-- Art. 35(3)(a): notification under Art. 12(2) that an intra-Union infringement ceased. -/
  | ceased (d : Date)
  /-- Art. 35(3)(b): notification of the closure under Art. 22(1). -/
  | closed (d : Date)
  /-- Art. 35(3)(c): entry of the information in the database, in all other cases. -/
  | entered (d : Date)
  deriving DecidableEq, Repr

/-- Art. 35(3): the day of the event. -/
def RetentionEvent.date : RetentionEvent → Date
  | .ceased d | .closed d | .entered d => d

/-- Art. 35(3): the last day (day number) on which data may still be stored (Assumption 6). -/
def retentionEnd (e : RetentionEvent) : Nat := Period.lastDay e.date (.years 5)

/-- Art. 35(3): stored data are compliant on `today` only within the five years. -/
def mayStore (e : RetentionEvent) (today : Date) : Bool := decide (today.toDays ≤ retentionEnd e)

/-- Art. 35(3): the storage limit never ends before the event. -/
theorem retention_at_least (e : RetentionEvent) (h : e.date.Valid) :
    e.date.toDays ≤ retentionEnd e := by
  unfold retentionEnd Period.lastDay
  exact Date.toDays_le_addMonths h 60

end EuLaw.Consumer.CPC
