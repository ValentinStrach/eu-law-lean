import EuLawLean.Regional.CPR2014
import EuLawLean.Regional.Funds2014
import EuLawLean.Regional.ESFPlus

/-!
# Regulation (EU) No 1304/2013: the European Social Fund 2014-2020 and the Youth Employment Initiative

Source: Regulation (EU) No 1304/2013 of the European Parliament and of the Council of
17 December 2013 on the European Social Fund and repealing Council Regulation (EC) No 1081/2006,
OJ L 347, 20.12.2013, p. 470, ELI <http://data.europa.eu/eli/reg/2013/1304/oj>. Version used:
consolidated text 02013R1304-20180802, retrieved from CELLAR on 11 December 2026
(<http://publications.europa.eu/resource/celex/02013R1304-20180802>).

## Legal status on 11 December 2026

* In force; CELLAR records two amending acts, both included in the consolidated text used:
  M1, Regulation (EU) 2015/779 (OJ L 126, 21.5.2015, p. 1: Art. 22a, additional initial
  pre-financing for the YEI) and M2, Regulation (EU, Euratom) 2018/1046 (OJ L 193, 30.7.2018,
  p. 1, the Omnibus: second subparagraph of Art. 13(2), Art. 14(-1), deletion of the paragraphs of
  Art. 14 that followed paragraph 1, new Annex I point (1)). No later amendment is recorded.
* Not spent and not repealed: Art. 40 of the ESF+ Regulation (EU) 2021/1057 keeps this Regulation
  governing the 2014-2020 programmes and operations under shared management (modelled in
  `ESFPlus.sharedManagementRules`, checked below). The life phases of the 2014-2020 programmes
  (eligibility to 31 December 2023, closure documents to 15 February 2026, legacy period) are
  those of `Funds2014.phase`, reused here.
* Pending proposals were not checked against their text; none is modelled.
* No judgment of the Court of Justice is linked to the act by CELLAR; none is cited.

## Corrections to the task brief (figures from memory; the text prevails)

* Art. 4(2) (at least 20 % to social inclusion, per Member State) and Art. 4(3) (80 %, 70 %, 60 %
  of the ESF allocation to each operational programme on up to five investment priorities, for
  more developed, transition and less developed regions) are confirmed. Art. 4(4) and Art. 17 take
  the Art. 11(1) axes and the YEI specific allocation out of the base.
* YEI eligible regions (Art. 16): not only "youth unemployment above 25 %". NUTS 2 regions with a
  rate for ages 15 to 24 of more than 25 % in 2012, and, in Member States whose youth
  unemployment rate increased by more than 30 % in 2012, regions above 20 %; for 2016-2020 the
  latest available annual data replace 2012; up to 10 % of the YEI funds may go to sub-regions
  outside the eligible regions, with the Commission's agreement.
* The amount of the YEI specific allocation is not in this Regulation: it is in CPR Arts. 91(1)
  and 92(5) (`CPR2014.yeiAllocation`, reused). "Matching" is Art. 22(1): the corresponding ESF
  support at least equals the YEI support for each priority axis.
* Art. 14 (simplified cost options) in force has only paragraph (-1), a reference to CPR
  Arts. 67, 68, 68a and 68b (reused from `CPR2014`), and paragraph 1, Commission reimbursement on
  standard scales of unit costs and lump sums defined by delegated act. The consolidated text marks
  the paragraphs that followed as deleted by 2018/1046.

## Checked figures and rules

* Art. 3(1): 19 investment priorities under thematic objectives 8 to 11; (d)(i) only in Cohesion
  Fund Member States or Member States with a less developed region. Art. 3(2): contributions to
  the other objectives (low-carbon economy, ICT, research, SMEs).
* Art. 4(2): "at least 20 %"; Art. 4(3): "at least 80 %", "70 %", "60 %", "up to five".
* Art. 5: output baselines at zero, cumulative targets for 2023 (`Funds2014.indicatorTargetYear`),
  Annex II for YEI operations under Art. 3(1)(a)(ii).
* Art. 6(2), (3): capacity-building duties in less developed and transition regions and Cohesion
  Fund Member States.
* Art. 10(1): partners from at least two Member States.
* Art. 11(2): plus ten percentage points, at most 100 %, for an axis wholly dedicated to social
  innovation or transnational cooperation.
* Art. 13: outside the programme area (two conditions, pro rata allocation), outside the Union
  "up to a limit of 3 %" for objectives (a) and (c) with monitoring committee agreement,
  infrastructure, land and real estate ineligible, contributions in kind up to the third party's
  cost.
* Art. 16: 25 %, 20 %, 30 %, 2012, under 25 (optionally under 30), 10 % for sub-regions.
* Art. 19(3): structured data "as from April 2015"; Art. 19(4): report submitted by 31 May 2016;
  Art. 19(6): at least two evaluations, by 31 December 2015 and 31 December 2018.
* Art. 21: the YEI allocation may be counted for the technical assistance limit (CPR Art. 119,
  `CPR2014.taAllowance`).
* Art. 22: matching, highest co-financing rate of the categories covered, no national
  co-financing for the YEI allocation, overall rate.
* Art. 22a: additional initial pre-financing paid in 2015 to bring it to 30 % of the YEI specific
  allocation, net of the Art. 134(1)(b) CPR amount; full reimbursement unless interim payment
  applications by 23 May 2016 carry a YEI Union contribution of at least 50 % of it.
* Art. 23: reimbursements split equally between the ESF and the YEI allocation until the latter is
  used up, then to the ESF; the ESF part split between categories in the Art. 22(2) ratio.
* Art. 24: delegation from 21 December 2013 to 31 December 2020 (`Funds2014.mayAdoptDelegated`,
  same dates), two-month objection period extendable by two months, revocation effective the day
  after publication or later.
* Art. 25: one government, one workers' and one employers' representative per Member State with an
  alternate each, for at most seven years; one representative from each organisation
  representing workers' or employers' organisations at Union level; opinions by absolute majority of the votes validly cast.
* Arts. 26, 27, 28, 29: transitional rules for Regulation 1081/2006, its repeal from
  1 January 2014, review by 31 December 2020, entry into force on the day after publication.
* Annex I: 16 output indicators for participants (14 plus the two sampled ones, homeless and
  rural), 4 for entities, 5 immediate and 4 longer-term result indicators. Annex II: 9 immediate
  (three groups times three outcomes) and 3 longer-term YEI result indicators. Markers `*`
  (personal data) and `**` (special categories).

## Assumptions

* Art. 3(2): the text names the objectives it contributes to but not their numbers; points (a) to
  (d) are mapped to CPR Art. 9 objectives 4, 2, 1 and 3 by their wording.
* Art. 16: "increased by more than 30 %" is read as a relative increase (the rate of the year
  over the rate of the year before), given as an input in basis points; the text does not say
  relative to which year.
* Art. 4(2): the base is all ESF resources of the Member State, including the ESF support matching
  the YEI (only the YEI specific allocation is excluded, Art. 17) and minus the Art. 11(1) axes
  (Art. 4(4)).
* Art. 4(3): for a programme covering several categories of region, the test is applied to the
  ESF allocation of each category separately; the Member State names the chosen priorities.
* Art. 13(3): the 3 % limit is read cumulatively over all expenditure outside the Union.
* Art. 21: "may be taken into account" is optional, so the Member State takes the higher of the
  two limits (counting the YEI can lower the CPR Art. 119(5) limit; see `counting_yei_can_lower`).
* Art. 22(3): the overall co-financing rate is the Union support (YEI plus ESF) over the total
  eligible expenditure (YEI plus ESF plus the national co-financing of the ESF part), in basis
  points, rounded down; the national co-financing is `esf * (100 - r) / r` at ESF rate `r`.
* Art. 22a(1): "30 %" is 30 % of the YEI specific allocation to the programme; only the amount paid
  under CPR Art. 134(1)(b) is deducted (paragraph 2 says so), and it is a parameter.
* Art. 22a(3): the YEI Union contribution of all interim payment applications submitted by
  23 May 2016 is summed.
* Art. 23: in an equal split of an odd amount, the extra unit goes to the ESF.
* Art. 25(4): the number of Union-level workers' and employers' organisations is not given by
  the text and is a parameter; their representatives are counted as members, alternates are not.
* Annex I: ISCED 0 falls under none of the three education indicators (literal reading).

## Not modelled

Arts. 1, 2 (subject matter and missions), 7, 8, 9 (horizontal principles and social innovation),
12 (territorial features), 15 (financial instruments), the qualitative parts of Arts. 6, 11(3),
18, 19 and 20, the contents of the delegated acts under Art. 14(1), the CRII+ derogations of the
CPR from thematic concentration (not checked against the CPR text for the ESF).

## Conventions

Amounts are natural numbers in one currency unit (euro in the reused CPR2014 module; every
function here is unit-free, so euro cents work too). Percentages are whole numbers compared by
cross-multiplication (`CPR2014.withinPct`); YEI rates and the overall co-financing rate are in
basis points.
-/

namespace EuLaw.Regional.ESF2014

open EuLaw.Time
open EuLaw.Regional

/-! ## Dates and status (Arts. 24, 26 to 29) -/

/-- Art. 29: published in OJ L 347 of 20 December 2013 with the other 2014-2020 cohesion
    Regulations (`Funds2014.publication`). -/
def publication : Date := Funds2014.publication

/-- Art. 29: entry into force on the day following publication, 21 December 2013
    (`Funds2014.entryIntoForce`, the same day). -/
def entryIntoForce : Date := Funds2014.entryIntoForce

/-- Art. 29: the dates are 20 and 21 December 2013. -/
theorem dates_art29 : publication = ⟨2013, 12, 20⟩ ∧ entryIntoForce = ⟨2013, 12, 21⟩ :=
  ⟨rfl, rfl⟩

/-- Art. 27: Regulation (EC) No 1081/2006 is repealed with effect from 1 January 2014. -/
def repealOf1081 : Date := ⟨2014, 1, 1⟩

/-- Art. 27: CELEX number of the repealed Regulation (EC) No 1081/2006. -/
def repealedAct : String := "32006R1081"

/-- Art. 26(1): assistance approved by the Commission under Regulation 1081/2006 (or other
    legislation applying to it on 31 December 2013) stays under that legislation until closure;
    other ESF assistance falls under this Regulation. -/
def governingAct (approvedUnder1081 : Bool) : String :=
  if approvedUnder1081 then repealedAct else "32013R1304"

/-- Art. 26(2): applications made or approved under Regulation 1081/2006 before 1 January 2014
    remain valid. -/
def applicationRemainsValid (madeOrApproved : Date) : Bool :=
  decide (madeOrApproved.key < repealOf1081.key)

/-- Art. 26(2): an application of 31 December 2013 stays valid, one of 1 January 2014 does not
    come under the rule. -/
theorem art26_boundary :
    applicationRemainsValid ⟨2013, 12, 31⟩ = true ∧ applicationRemainsValid ⟨2014, 1, 1⟩ = false :=
  ⟨rfl, rfl⟩

/-- Status (Art. 26 read with Art. 40 of Regulation (EU) 2021/1057): the 2014-2020 programmes stay
    under this Regulation; the ESF+ module records it. -/
theorem governs_2014_2020 :
    ESFPlus.sharedManagementRules .p2014_2020 =
      "Regulation (EU) No 1304/2013 and Regulation (EU) No 223/2014" := rfl

/-- Status (Art. 26 read with CPR Arts. 65, 138 and 45): the Regulation still has effects on a day
    under the 2014-2020 phases of `Funds2014.phase`. -/
def stillApplies (d : Date) : Bool := Funds2014.stillApplies d

/-- Art. 24(2): the Commission may adopt delegated acts under Art. 14(1) from 21 December 2013
    until 31 December 2020, the same window as the ERDF, Cohesion Fund and ETC Regulations. -/
def mayAdoptDelegated (d : Date) : Bool := Funds2014.mayAdoptDelegated d

/-- Art. 24(2): the reused window has exactly the dates of the text. -/
theorem delegation_window :
    Funds2014.delegationStart = ⟨2013, 12, 21⟩ ∧ Funds2014.delegationEnd = ⟨2020, 12, 31⟩ :=
  ⟨rfl, rfl⟩

/-- Art. 24(5): end of the objection period, two months from notification, extended by two months
    at the initiative of Parliament or Council. -/
def objectionEnd (notified : Date) (extended : Bool) : Date :=
  notified.addMonths (Funds2014.objectionPeriodMonths extended)

/-- Art. 24(5): a delegated act may enter into force on `today` if there is no objection and
    either the period has expired or both Parliament and Council informed the Commission that
    they will not object. -/
def delegatedActMayEnterIntoForce (notified today : Date) (extended objected bothWaived : Bool) :
    Bool :=
  !objected && (bothWaived || decide (objectionEnd notified extended < today))

/-- Art. 24(5): an objection always prevents entry into force. -/
theorem objection_blocks (n t : Date) (e w : Bool) :
    delegatedActMayEnterIntoForce n t e true w = false := rfl

/-- Art. 24(3): a revocation takes effect the day after its publication in the Official Journal or
    on a later date it specifies. -/
def revocationEffective (published : Date) (specified : Option Date) : Date :=
  match specified with
  | some d => if published.addDays 1 < d then d else published.addDays 1
  | none => published.addDays 1

/-- Art. 28: review by 31 December 2020 (`Funds2014.reviewDeadline`, the same date). -/
def reviewDeadline : Date := Funds2014.reviewDeadline

/-- Art. 28: the review date is 31 December 2020. -/
theorem reviewDeadline_eq : reviewDeadline = ⟨2020, 12, 31⟩ := rfl

/-! ## Investment priorities (Art. 3) -/

/-- Art. 3(1): the investment priorities, named by point: `a1` is Art. 3(1)(a)(i), and so on. -/
inductive IP where
  | a1 | a2 | a3 | a4 | a5 | a6 | a7
  | b1 | b2 | b3 | b4 | b5 | b6
  | c1 | c2 | c3 | c4
  | d1 | d2
  deriving DecidableEq, Repr

/-- Art. 3(1): all investment priorities. -/
def allIPs : List IP :=
  [.a1, .a2, .a3, .a4, .a5, .a6, .a7, .b1, .b2, .b3, .b4, .b5, .b6, .c1, .c2, .c3, .c4, .d1, .d2]

/-- Art. 3(1): there are 19 investment priorities. -/
theorem allIPs_length : allIPs.length = 19 := rfl

/-- Art. 3(1): the list is complete. -/
theorem mem_allIPs (ip : IP) : ip ∈ allIPs := by cases ip <;> decide

/-- Art. 3(1), first sentence: points (a), (b), (c), (d) correspond to thematic objectives 8, 9,
    10 and 11 of CPR Art. 9. -/
def IP.to : IP → Funds2014.TO
  | .a1 | .a2 | .a3 | .a4 | .a5 | .a6 | .a7 => .t8
  | .b1 | .b2 | .b3 | .b4 | .b5 | .b6 => .t9
  | .c1 | .c2 | .c3 | .c4 => .t10
  | .d1 | .d2 => .t11

/-- Art. 3(1): the ESF investment priorities only serve objectives 8 to 11. -/
theorem IP.to_esf (ip : IP) : ip.to ∈ [.t8, .t9, .t10, .t11] := by cases ip <;> decide

/-- Art. 3(1)(d)(i), second subparagraph: available only in Member States eligible for the Cohesion
    Fund or with at least one less developed region (CPR Art. 90(2)(a)). -/
def IP.available (ip : IP) (cfMemberState hasLessDeveloped : Bool) : Bool :=
  match ip with
  | .d1 => cfMemberState || hasLessDeveloped
  | _ => true

/-- Art. 3(1)(d)(i): unavailable in a Member State with neither. -/
theorem d1_restricted : IP.available .d1 false false = false ∧ IP.available .d2 false false = true :=
  ⟨rfl, rfl⟩

/-- Art. 3(2): the other thematic objectives the ESF contributes to, in the order of points (a) to
    (d): low-carbon economy (4), ICT (2), research (1), SME competitiveness (3); the numbers are an assumption (see the module docstring). -/
def secondaryTOs : List Funds2014.TO := [.t4, .t2, .t1, .t3]

/-! ## Thematic concentration (Arts. 4 and 17) -/

/-- An amount of ESF resources programmed under an investment priority, flagged when it belongs to
    an Art. 11(1) axis (social innovation, transnational cooperation) or to the YEI specific
    allocation (Art. 4(4), Art. 17). -/
structure Item where
  ip : IP
  amount : Nat
  art11Axis : Bool := false
  yeiSpecific : Bool := false
  deriving DecidableEq, Repr

/-- Art. 4(4), Art. 17: whether an item counts for thematic concentration. -/
def Item.counted (i : Item) : Bool := !i.art11Axis && !i.yeiSpecific

/-- Art. 4(2), (3) with Art. 4(4) and Art. 17: the base of the percentages. -/
def base (items : List Item) : Nat := ((items.filter Item.counted).map Item.amount).sum

/-- Art. 4(2): counted resources under a thematic objective. -/
def onTO (t : Funds2014.TO) (items : List Item) : Nat :=
  ((items.filter fun i => i.counted && i.ip.to == t).map Item.amount).sum

/-- Art. 4(3): counted resources under the chosen investment priorities. -/
def onIPs (chosen : List IP) (items : List Item) : Nat :=
  ((items.filter fun i => i.counted && chosen.contains i.ip).map Item.amount).sum

/-- Art. 4(2): at least 20 % of the ESF resources of a Member State to thematic objective 9
    (social inclusion, poverty, discrimination). -/
def socialInclusionMeets (items : List Item) : Bool :=
  decide (20 * base items ≤ 100 * onTO .t9 items)

/-- Art. 4(3): the minimum share by category of region. -/
def concentrationPct : CPR2014.Category → Nat
  | .moreDeveloped => 80
  | .transition => 70
  | .lessDeveloped => 60

/-- Art. 4(3): at least the category's share of the ESF allocation of the programme (for that
    category) on up to five investment priorities, `chosen` by the Member State. -/
def concentrationMeets (c : CPR2014.Category) (items : List Item) (chosen : List IP) : Bool :=
  decide (chosen.length ≤ 5) && decide chosen.Nodup &&
    decide (concentrationPct c * base items ≤ 100 * onIPs chosen items)

/-- Art. 4(3): the shares fall with the level of development. -/
theorem concentrationPct_order :
    concentrationPct .lessDeveloped < concentrationPct .transition ∧
      concentrationPct .transition < concentrationPct .moreDeveloped := by decide

/-- Art. 4(3): a programme concentrated enough for a more developed region is concentrated enough
    for any category. -/
theorem concentration_more_strict (c : CPR2014.Category) (items : List Item) (chosen : List IP)
    (h : concentrationMeets .moreDeveloped items chosen = true) :
    concentrationMeets c items chosen = true := by
  simp only [concentrationMeets, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨h1, h2⟩, h3⟩ := h
  refine ⟨⟨h1, h2⟩, ?_⟩
  cases c <;> simp only [concentrationPct] at h3 ⊢ <;> omega

/-- Art. 4(3), counterexample to "five priorities always suffice": seven equal priorities give
    5/7 (about 71 %) on the best five, which fails the 80 % test and passes the 70 % one. -/
theorem seven_equal :
    let items : List Item := [.a1, .a2, .a3, .a4, .a5, .a6, .a7].map fun ip => ⟨ip, 100, false, false⟩
    concentrationMeets .moreDeveloped items [.a1, .a2, .a3, .a4, .a5] = false ∧
      concentrationMeets .transition items [.a1, .a2, .a3, .a4, .a5] = true := by decide

/-- Art. 4(4): an Art. 11(1) item does not change the base. -/
theorem base_art11 (i : Item) (h : i.art11Axis = true) (items : List Item) :
    base (i :: items) = base items := by
  simp [base, Item.counted, h]

/-- Art. 17: the YEI specific allocation never counts for thematic concentration. -/
theorem yei_not_counted (i : Item) (h : i.yeiSpecific = true) : i.counted = false := by
  simp [Item.counted, h]

/-! ## Indicators (Art. 5, Annexes I and II) -/

/-- Annex I point (1): labour market status of a participant on entry. -/
inductive LabourStatus where
  /-- Unemployed, flagged when long-term unemployed. -/
  | unemployed (longTerm : Bool)
  /-- Inactive, flagged when in education or training. -/
  | inactive (inEducationOrTraining : Bool)
  /-- Employed, including self-employed. -/
  | employed
  deriving DecidableEq, Repr

/-- Annex I point (1): what is recorded on a participant. -/
structure Participant where
  status : LabourStatus
  age : Nat
  /-- Highest ISCED level attained (0 to 8). -/
  isced : Nat
  migrantOrMinority : Bool := false
  disability : Bool := false
  otherDisadvantaged : Bool := false
  homeless : Bool := false
  rural : Bool := false
  deriving DecidableEq, Repr

/-- Annex I point (1): the common output indicators for participants. -/
inductive OutputIndicator where
  | unemployed | longTermUnemployed | inactive | inactiveNotInEducation | employed
  | below25 | above54 | above54UnemployedOrInactive
  | isced1to2 | isced3to4 | isced5to8
  | migrantsMinorities | disabilities | otherDisadvantaged
  | homeless | rural
  deriving DecidableEq, Repr

/-- Annex I point (1): all of them. -/
def allOutputIndicators : List OutputIndicator :=
  [.unemployed, .longTermUnemployed, .inactive, .inactiveNotInEducation, .employed, .below25,
   .above54, .above54UnemployedOrInactive, .isced1to2, .isced3to4, .isced5to8,
   .migrantsMinorities, .disabilities, .otherDisadvantaged, .homeless, .rural]

/-- Annex I point (1): 14 indicators on entry plus two collected on a sample. -/
theorem allOutputIndicators_length : allOutputIndicators.length = 16 := rfl

/-- Annex I point (1): whether a participant is counted under an indicator. "Above 54 years of
    age" is 55 or more; ISCED 0 falls under none of the education indicators. -/
def OutputIndicator.counts (i : OutputIndicator) (p : Participant) : Bool :=
  match i with
  | .unemployed => match p.status with | .unemployed _ => true | _ => false
  | .longTermUnemployed => match p.status with | .unemployed lt => lt | _ => false
  | .inactive => match p.status with | .inactive _ => true | _ => false
  | .inactiveNotInEducation => match p.status with | .inactive e => !e | _ => false
  | .employed => match p.status with | .employed => true | _ => false
  | .below25 => decide (p.age < 25)
  | .above54 => decide (54 < p.age)
  | .above54UnemployedOrInactive =>
      decide (54 < p.age) &&
        (match p.status with | .unemployed _ => true | .inactive e => !e | .employed => false)
  | .isced1to2 => decide (1 ≤ p.isced) && decide (p.isced ≤ 2)
  | .isced3to4 => decide (3 ≤ p.isced) && decide (p.isced ≤ 4)
  | .isced5to8 => decide (5 ≤ p.isced) && decide (p.isced ≤ 8)
  | .migrantsMinorities => p.migrantOrMinority
  | .disabilities => p.disability
  | .otherDisadvantaged => p.otherDisadvantaged
  | .homeless => p.homeless
  | .rural => p.rural

/-- Annex I point (1), first part: each participant has exactly one of the three labour market
    statuses. -/
theorem status_exclusive (p : Participant) :
    ([OutputIndicator.unemployed, .inactive, .employed].filter fun i => i.counts p).length = 1 := by
  cases h : p.status <;> simp [OutputIndicator.counts, h]

/-- Annex I point (1): every long-term unemployed participant is also counted as unemployed. -/
theorem longTerm_unemployed (p : Participant)
    (h : OutputIndicator.longTermUnemployed.counts p = true) :
    OutputIndicator.unemployed.counts p = true := by
  revert h
  cases hs : p.status <;> simp [OutputIndicator.counts, hs]

/-- Annex I footnotes: `*` personal data, `**` special categories of data. -/
inductive DataClass where
  | personal
  | special
  deriving DecidableEq, Repr

/-- Annex I point (1): the marker of each output indicator. -/
def OutputIndicator.dataClass : OutputIndicator → DataClass
  | .migrantsMinorities | .disabilities | .otherDisadvantaged => .special
  | _ => .personal

/-- Annex I point (1): homeless and rural participants are reported on a representative sample. -/
def OutputIndicator.sampled : OutputIndicator → Bool
  | .homeless | .rural => true
  | _ => false

/-- Annex I point (1): number of participants counted under an indicator. -/
def tally (ps : List Participant) (i : OutputIndicator) : Nat := (ps.filter i.counts).length

/-- Helper for Annex I: an indicator implied by another one has a tally at least as large. -/
theorem tally_le (ps : List Participant) {i j : OutputIndicator}
    (h : ∀ p, i.counts p = true → j.counts p = true) : tally ps i ≤ tally ps j := by
  induction ps with
  | nil => simp [tally]
  | cons p ps ih =>
    simp only [tally, List.filter_cons] at ih ⊢
    by_cases hi : i.counts p = true
    · simp [hi, h p hi]; omega
    · by_cases hj : j.counts p = true
      · simp [hi, hj]; omega
      · simp [hi, hj]; omega

/-- Annex I point (1): long-term unemployed never exceed unemployed. -/
theorem tally_longTerm_le (ps : List Participant) :
    tally ps .longTermUnemployed ≤ tally ps .unemployed :=
  tally_le ps (longTerm_unemployed)

/-- Annex I point (2): common output indicators for entities. -/
inductive EntityIndicator where
  | socialPartnersOrNgos | womenInEmployment | publicAdministrations | smes
  deriving DecidableEq, Repr

/-- Annex I point (3): common immediate result indicators for participants. -/
inductive ImmediateResult where
  | inactiveJobSearching | inEducationTraining | gainingQualification | inEmployment
  | disadvantagedPositive
  deriving DecidableEq, Repr

/-- Annex I point (4): common longer-term result indicators (six months after leaving). -/
inductive LongerTermResult where
  | inEmployment | improvedSituation | above54InEmployment | disadvantagedInEmployment
  deriving DecidableEq, Repr

/-- Annex I points (2) to (4): 4, 5 and 4 indicators. -/
def annexICounts : Nat × Nat × Nat := (4, 5, 4)

/-- Annex II point (1): the three groups of YEI participants. -/
inductive YeiGroup where
  | unemployed | longTermUnemployed | inactiveNotInEducation
  deriving DecidableEq, Repr

/-- Annex II point (1): the three immediate outcomes. -/
inductive YeiOutcome where
  | completes | receivesOffer | educationQualificationOrEmployment
  deriving DecidableEq, Repr

/-- Annex II point (1): the nine immediate result indicators, one per group and outcome. -/
def yeiImmediate : List (YeiGroup × YeiOutcome) :=
  [.unemployed, .longTermUnemployed, .inactiveNotInEducation].flatMap fun g =>
    [.completes, .receivesOffer, .educationQualificationOrEmployment].map fun o => (g, o)

/-- Annex II point (1): nine indicators. -/
theorem yeiImmediate_length : yeiImmediate.length = 9 := rfl

/-- Annex II point (2): the longer-term YEI result indicators (six months after leaving). -/
inductive YeiLongerTerm where
  | educationTrainingApprenticeship | employment | selfEmployment
  deriving DecidableEq, Repr

/-- Art. 5(1): baselines of output indicators are set at zero. -/
def outputBaseline : Nat := 0

/-- Art. 5(1), (2): cumulative target values are set for 2023 (`Funds2014.indicatorTargetYear`). -/
def targetYear : Nat := Funds2014.indicatorTargetYear

/-- Art. 5(1): the target year is 2023. -/
theorem targetYear_eq : targetYear = 2023 := rfl

/-- Art. 5(2): the Annex II indicators are used for operations under Art. 3(1)(a)(ii) that
    implement the YEI. -/
def annexIIApplies (ip : IP) (yeiOperation : Bool) : Bool := ip == .a2 && yeiOperation

/-! ## Partners and transnational cooperation (Arts. 6 and 10) -/

/-- Art. 6(2), (3): the capacity-building duties for social partners and NGOs apply to programmes
    in less developed or transition regions (CPR Art. 90(2)(a), (b)) or in Cohesion Fund Member
    States. -/
def capacityBuildingDuty (c : CPR2014.Category) (cfMemberState : Bool) : Bool :=
  c != .moreDeveloped || cfMemberState

/-- Art. 10(1): transnational cooperation involves partners from at least two Member States. -/
def transnationalOk (partnerStates : List String) : Bool := decide (2 ≤ partnerStates.eraseDups.length)

/-- Art. 10(2): a Member State with a single ESF or multi-fund programme may exceptionally opt out
    in duly justified cases. -/
def mayOptOutOfTransnational (singleProgramme justified : Bool) : Bool := singleProgramme && justified

/-! ## Co-financing of social innovation axes (Art. 11) -/

/-- Art. 11(2): maximum co-financing rate (percent) of an ESF priority axis: the CPR Art. 120(3)
    cap (`CPR2014.maxRate`) plus ten percentage points, at most 100 %, where the whole axis is
    dedicated to social innovation, transnational cooperation or both. -/
def axisMaxRate (a : CPR2014.Area) (dedicated : Bool) : Nat :=
  if dedicated then min 100 (CPR2014.maxRate .esf a + 10) else CPR2014.maxRate .esf a

/-- Art. 11(2): on the CPR Art. 120(3) rate (`CPR2014.maxRate`, at most 85 %) the 100 % ceiling
    never binds; whether the bonus stacks with the CPR Art. 120(5) bonus (where the ceiling would
    bind) is not modelled. -/
theorem axisMaxRate_ceiling_idle (a : CPR2014.Area) :
    axisMaxRate a true = CPR2014.maxRate .esf a + 10 := by
  have h := (CPR2014.maxRate_bounds .esf a).2
  simp only [axisMaxRate, ↓reduceIte]
  omega

/-! ## Eligibility of expenditure (Art. 13) -/

/-- Art. 13(1): eligible expenditure may include financial resources contributed collectively by
    employers and workers. -/
def collectiveContributionsEligible : Bool := true

/-- Art. 13(2) first subparagraph: an operation outside the programme area but within the Union is
    eligible if it benefits the programme area and the management, control and audit obligations
    are met. -/
def outsideAreaEligible (withinUnion benefitsArea obligationsMet : Bool) : Bool :=
  withinUnion && benefitsArea && obligationsMet

/-- Art. 13(2) second subparagraph: allocation of an amount between areas pro rata to objective
    weights (also used for the Art. 23 split between categories of region). -/
def byRatio (amount : Nat) (weights : List Nat) : List Nat :=
  weights.map fun w => w * amount / weights.sum

/-- Art. 13(2), Art. 23: a pro rata allocation never exceeds the amount (rounding down). -/
theorem byRatio_within (amount : Nat) (ws : List Nat) : (byRatio amount ws).sum ≤ amount := by
  unfold byRatio
  refine Nat.le_trans (CPR2014.sum_map_div_le ws amount ws.sum) ?_
  rcases Nat.eq_zero_or_pos ws.sum with h | h
  · rw [h]; simp
  · rw [Nat.mul_div_cancel_left amount h]; exact Nat.le_refl _

/-- Art. 13(3): expenditure outside the Union is eligible up to 3 % of the ESF budget of the
    programme, for objectives under Art. 3(1)(a) or (c), with the monitoring committee's
    agreement. `outside` is the cumulative amount. -/
def outsideUnionEligible (outside budget : Nat) (ip : IP) (mcAgreed : Bool) : Bool :=
  CPR2014.withinPct outside budget 3 && (ip.to == .t8 || ip.to == .t10) && mcAgreed

/-- Art. 13(3): never for social inclusion or institutional capacity. -/
theorem outsideUnion_not_b (o b : Nat) (ip : IP) (m : Bool) (h : ip.to = .t9 ∨ ip.to = .t11) :
    outsideUnionEligible o b ip m = false := by
  rcases h with h | h <;> simp [outsideUnionEligible, h]

/-- Art. 13(4): kinds of purchase. -/
inductive Purchase where
  | infrastructure
  | land
  | realEstate
  | other
  deriving DecidableEq, Repr

/-- Art. 13(4): infrastructure, land and real estate are not eligible for the ESF, in addition to
    the CPR Art. 69(3) exclusions. -/
def purchaseEligible : Purchase → Bool
  | .other => true
  | _ => false

/-- Art. 13(4): stricter than CPR Art. 69(3)(b), which lets other Funds buy land up to 10 %. -/
theorem land_stricter : CPR2014.landOk 5 100 false = true ∧ purchaseEligible .land = false := by
  decide

/-- Art. 13(5): contributions in kind as allowances or salaries paid by a third party are eligible
    if they follow national rules and do not exceed the cost borne by the third party. -/
def inKindEligible (contribution thirdPartyCost : Nat) (nationalRules : Bool) : Bool :=
  nationalRules && decide (contribution ≤ thirdPartyCost)

/-! ## Simplified cost options (Art. 14) -/

/-- Art. 14(-1): the general rules on simplified cost options for the ESF are CPR Arts. 67, 68,
    68a and 68b (`CPR2014.scoMandatory`, `CPR2014.indirectMax`, `CPR2014.staffFlatMax`,
    `CPR2014.remainingFlatMax`). -/
def generalScoArticles : List String := ["67", "68", "68a", "68b"]

/-- Art. 14(1): a standard scale of unit costs or lump sum defined by the Commission in a delegated
    act (Art. 24), with the maximum amount the act sets. -/
structure CommissionSco where
  unitAmount : Nat
  maxAmount : Nat
  deriving DecidableEq, Repr

/-- Art. 14(1) second subparagraph: the unit amount respects the maximum of the delegated act. -/
def CommissionSco.valid (s : CommissionSco) : Bool := decide (s.unitAmount ≤ s.maxAmount)

/-- Art. 14(1) first subparagraph: Commission reimbursement for `units` units; the amount counts as
    public support paid to beneficiaries and as eligible expenditure. -/
def CommissionSco.reimbursement (s : CommissionSco) (units : Nat) : Nat := s.unitAmount * units

/-- Art. 14(1) third and fourth subparagraphs: what may be audited. -/
inductive AuditObject where
  | reimbursementConditions
  | memberStateAccounting
  | actualCosts
  deriving DecidableEq, Repr

/-- Art. 14(1): financial audit only verifies the conditions for reimbursement; the Member State's
    accounting practices and the resulting amounts are not audited. -/
def auditable : AuditObject → Bool
  | .reimbursementConditions => true
  | _ => false

/-! ## Youth Employment Initiative: eligibility and target group (Arts. 16 to 18) -/

/-- Art. 16 second subparagraph: data of a NUTS 2 region for the reference year, in basis points:
    youth unemployment rate (ages 15 to 24) of the region, and relative increase of the youth
    unemployment rate of its Member State. -/
structure RegionStats where
  youthRateBp : Nat
  msIncreaseBp : Nat
  deriving DecidableEq, Repr

/-- Art. 16 second subparagraph: eligible region: youth unemployment above 25 %, or above 20 % in a
    Member State whose youth unemployment rate increased by more than 30 %. -/
def eligibleRegion (r : RegionStats) : Bool :=
  decide (2500 < r.youthRateBp) || (decide (3000 < r.msIncreaseBp) && decide (2000 < r.youthRateBp))

/-- Art. 16 second and third subparagraphs: reference year, 2012 for 2014-2015, the latest
    available annual data for 2016-2020. -/
def referenceYear (from2016 : Bool) (latestAvailable : Nat) : Nat :=
  if from2016 then latestAvailable else 2012

/-- Art. 16: eligibility is monotone in the youth unemployment rate. -/
theorem eligibleRegion_mono (r : RegionStats) (k : Nat) (h : eligibleRegion r = true) :
    eligibleRegion { r with youthRateBp := r.youthRateBp + k } = true := by
  simp only [eligibleRegion, Bool.or_eq_true, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  omega

/-- Art. 16: the thresholds are strict ("more than"): exactly 25 % is not enough, and 24 % needs an
    increase of more than 30 %. -/
theorem eligibleRegion_strict :
    eligibleRegion ⟨2500, 0⟩ = false ∧ eligibleRegion ⟨2400, 3000⟩ = false ∧
      eligibleRegion ⟨2400, 3001⟩ = true := by decide

/-- Art. 16 first and fourth subparagraphs: where a young person resides. -/
inductive Residence where
  | eligibleRegion
  /-- A sub-region with high youth unemployment outside the eligible regions. -/
  | subRegion
  | elsewhere
  deriving DecidableEq, Repr

/-- Art. 16 first subparagraph: facts about a young person. -/
structure YoungPerson where
  age : Nat
  /-- Not in employment, education or training. -/
  neet : Bool
  unemployedOrInactive : Bool
  registered : Bool
  residence : Residence
  deriving DecidableEq, Repr

/-- Art. 16 first subparagraph: under 25, or under 30 where the Member State extends the group. -/
def ageLimit (extendedTo30 : Bool) : Nat := if extendedTo30 then 30 else 25

/-- Art. 16 first and fourth subparagraphs: target group of the YEI; registration as a job-seeker
    is irrelevant; sub-region residents count only if the Member State uses the 10 % option. -/
def inTargetGroup (p : YoungPerson) (extendedTo30 subRegionsUsed : Bool) : Bool :=
  decide (p.age < ageLimit extendedTo30) && p.neet && p.unemployedOrInactive &&
    (match p.residence with
     | .eligibleRegion => true
     | .subRegion => subRegionsUsed
     | .elsewhere => false)

/-- Art. 16: "whether or not registered as seeking work". -/
theorem registration_irrelevant (p : YoungPerson) (b e s : Bool) :
    inTargetGroup { p with registered := b } e s = inTargetGroup p e s := rfl

/-- Art. 16 fourth subparagraph: at most 10 % of the YEI funds for sub-regions, in agreement with
    the Commission. -/
def subRegionShareOk (subRegionFunds yeiFunds : Nat) (commissionAgrees : Bool) : Bool :=
  commissionAgrees && CPR2014.withinPct subRegionFunds yeiFunds 10

/-- Art. 18: forms of programming of the YEI. -/
inductive YeiForm where
  | dedicatedProgramme
  | dedicatedAxis
  | partOfAxes
  deriving DecidableEq, Repr

/-- Art. 18: one or more of the forms. -/
def arrangementValid (forms : List YeiForm) : Bool := !forms.isEmpty

/-! ## Monitoring, evaluation, information (Arts. 19 and 20) -/

/-- Art. 19(1): the monitoring committee examines the YEI at least once a year. -/
def committeeExaminationOk (perYear : Nat) : Bool := decide (1 ≤ perYear)

/-- Art. 19(3): structured YEI data are transmitted as from April 2015. -/
def structuredDataFrom : Date := ⟨2015, 4, 1⟩

/-- Art. 19(4): the annual implementation report submitted by 31 May 2016 presents the findings
    of the evaluations. -/
def air2016 : Date := ⟨2016, 5, 31⟩

/-- Art. 19(6): first evaluation completed by 31 December 2015. -/
def firstEvaluationDeadline : Date := ⟨2015, 12, 31⟩

/-- Art. 19(6): second evaluation completed by 31 December 2018. -/
def secondEvaluationDeadline : Date := ⟨2018, 12, 31⟩

/-- Art. 19(6): at least two evaluations, one by the first deadline and another by the second;
    for nested deadlines this is: one completed by the first and two by the second. -/
def evaluationsOk (completed : List Date) : Bool :=
  decide (1 ≤ (completed.filter fun d => decide (d.key ≤ firstEvaluationDeadline.key)).length) &&
    decide (2 ≤ (completed.filter fun d => decide (d.key ≤ secondEvaluationDeadline.key)).length)

/-- Art. 19: the dates are in order. -/
theorem art19_dates_ordered :
    structuredDataFrom.key < firstEvaluationDeadline.key ∧
      firstEvaluationDeadline.key < air2016.key ∧ air2016.key < secondEvaluationDeadline.key := by
  decide

/-- Art. 20: an operation document complies if it states the YEI support, and participants were
    informed of it. -/
def informationOk (participantsInformed documentsStateSupport : Bool) : Bool :=
  participantsInformed && documentsStateSupport

/-! ## Technical assistance (Art. 21) -/

/-- Art. 21: the CPR Art. 119 technical assistance limit (`CPR2014.taAllowance`), counting the YEI
    specific allocation or not. -/
def taLimit (funds yei : Nat) (countYei : Bool) : Nat :=
  CPR2014.taAllowance (if countYei then funds + yei else funds)

/-- Art. 21: the option is the Member State's ("may"), so it takes the better limit. -/
def bestTaLimit (funds yei : Nat) : Nat := max (taLimit funds yei false) (taLimit funds yei true)

/-- Art. 21 with CPR Art. 119(5): counting the YEI can lower the limit when the total crosses
    EUR 1 000 000 000, so the option matters. -/
theorem counting_yei_can_lower : taLimit 1000000000 1 true < taLimit 1000000000 1 false := by
  decide

/-! ## Financial support (Arts. 22, 22a, 23) -/

/-- Art. 22(1): YEI and corresponding ESF support fixed for a priority axis. -/
structure YeiAxis where
  yei : Nat
  esf : Nat
  deriving DecidableEq, Repr

/-- Art. 22(1): the ESF support at least matches the YEI support for each priority axis. -/
def matchingOk (a : YeiAxis) : Bool := decide (a.yei ≤ a.esf)

/-- Art. 22(1): every axis is matched. -/
def allMatched (axes : List YeiAxis) : Bool := axes.all matchingOk

/-- Art. 22(1): a witness of matching. -/
theorem matching_witness : allMatched [⟨100, 100⟩, ⟨50, 80⟩] = true ∧ matchingOk ⟨100, 99⟩ = false :=
  by decide

/-- Art. 22(3) first subparagraph: an axis covering regions of several categories takes the
    highest CPR Art. 120(3) rate among them for the ESF allocation. -/
def yeiAxisRate (areas : List CPR2014.Area) : Nat :=
  areas.foldr (fun a m => max (CPR2014.maxRate .esf a) m) 0

/-- Art. 22(3): the rate is at least the rate of each area covered. -/
theorem yeiAxisRate_ge (areas : List CPR2014.Area) (a : CPR2014.Area) (h : a ∈ areas) :
    CPR2014.maxRate .esf a ≤ yeiAxisRate areas := by
  induction areas with
  | nil => cases h
  | cons b bs ih =>
    show CPR2014.maxRate .esf a ≤ max (CPR2014.maxRate .esf b) (yeiAxisRate bs)
    rcases List.mem_cons.mp h with rfl | h'
    · omega
    · have := ih h'; omega

/-- Art. 22(3) second subparagraph: national co-financing of the ESF part at rate `r` percent,
    rounded down; the YEI specific allocation needs none. -/
def nationalCofinancing (esf r : Nat) : Nat := esf * (100 - r) / r

/-- Art. 22(3) third subparagraph: overall co-financing rate of the axis in basis points, Union
    support over total eligible expenditure, rounded down. -/
def overallRateBp (yei esf r : Nat) : Nat :=
  (yei + esf) * 10000 / (yei + esf + nationalCofinancing esf r)

/-- Art. 22(3): adding the YEI allocation (no national share) never lowers the Union share:
    `E / (E + N) ≤ (Y + E) / (Y + E + N)`, cross-multiplied. -/
theorem yei_raises_rate (Y E N : Nat) : E * (Y + E + N) ≤ (Y + E) * (E + N) := by
  have h : (Y + E) * (E + N) = E * (Y + E + N) + Y * N := by
    simp only [Nat.mul_add, Nat.mul_comm]
    omega
  omega

/-- Art. 22a(1): the additional initial pre-financing is paid in 2015. -/
def additionalPrefinancingYear : Nat := 2015

/-- Art. 22a(1), (2): additional initial pre-financing: 30 % of the YEI specific allocation of the
    programme minus what was paid from it under CPR Art. 134(1)(b). -/
def additionalPrefinancing (yeiAlloc paidUnderB : Nat) : Nat := yeiAlloc * 30 / 100 - paidUnderB

/-- Art. 22a(1), (2): together they reach 30 %. -/
theorem prefinancing_reaches_30 (alloc b : Nat) (h : b ≤ alloc * 30 / 100) :
    b + additionalPrefinancing alloc b = alloc * 30 / 100 := by
  unfold additionalPrefinancing; omega

/-- Art. 22a(3): deadline for the interim payment applications. -/
def art22aDeadline : Date := ⟨2016, 5, 23⟩

/-- Art. 22a(3): YEI Union contribution in interim payment applications submitted by the deadline;
    each application is (submission date, YEI Union contribution). -/
def contributionByDeadline (apps : List (Date × Nat)) : Nat :=
  ((apps.filter fun a => decide (a.1.key ≤ art22aDeadline.key)).map Prod.snd).sum

/-- Art. 22a(3): the Member State must reimburse unless that contribution is at least 50 % of the
    additional initial pre-financing. -/
def mustReimburse (additional : Nat) (apps : List (Date × Nat)) : Bool :=
  decide (2 * contributionByDeadline apps < additional)

/-- Art. 22a(3): the amount to reimburse, the whole additional pre-financing or nothing. -/
def reimbursement22a (additional : Nat) (apps : List (Date × Nat)) : Nat :=
  if mustReimburse additional apps then additional else 0

/-- Art. 22a(3): all or nothing. -/
theorem reimbursement_all_or_nothing (a : Nat) (apps : List (Date × Nat)) :
    reimbursement22a a apps = 0 ∨ reimbursement22a a apps = a := by
  unfold reimbursement22a; split <;> simp

/-- Art. 22a(3): a later application, after 23 May 2016, does not help. -/
theorem late_application_ignored (apps : List (Date × Nat)) (d : Date) (x : Nat)
    (hd : art22aDeadline.key < d.key) :
    contributionByDeadline (apps ++ [(d, x)]) = contributionByDeadline apps := by
  have h : ¬ d.key ≤ art22aDeadline.key := by omega
  simp [contributionByDeadline, List.filter_append, h]

/-- Art. 23 first paragraph: split of a reimbursement `r` given what remains of the YEI specific
    allocation: half each (the odd unit to the ESF) until the YEI is used up, then all to the ESF.
    Result: (ESF, YEI). -/
def split (r yeiRemaining : Nat) : Nat × Nat :=
  (r - min (r / 2) yeiRemaining, min (r / 2) yeiRemaining)

/-- Art. 23: the split preserves the amount. -/
theorem split_sum (r y : Nat) : (split r y).1 + (split r y).2 = r := by
  simp only [split]; omega

/-- Art. 23: the YEI part never exceeds what remains. -/
theorem split_yei_le (r y : Nat) : (split r y).2 ≤ y := by
  simp only [split]; omega

/-- Art. 23: the ESF part is never smaller than the YEI part. -/
theorem split_esf_ge (r y : Nat) : (split r y).2 ≤ (split r y).1 := by
  simp only [split]; omega

/-- Art. 23: once the YEI allocation is used up, everything goes to the ESF. -/
theorem split_exhausted (r : Nat) : split r 0 = (r, 0) := by
  simp [split]

/-- Art. 23: a sequence of reimbursements, starting from the YEI allocation still available. -/
def splitAll (yeiRemaining : Nat) : List Nat → List (Nat × Nat)
  | [] => []
  | r :: rs => split r yeiRemaining :: splitAll (yeiRemaining - (split r yeiRemaining).2) rs

/-- Art. 23: over any sequence, the YEI never pays more than its allocation. -/
theorem splitAll_yei_le (y : Nat) (rs : List Nat) : ((splitAll y rs).map Prod.snd).sum ≤ y := by
  induction rs generalizing y with
  | nil => simp [splitAll]
  | cons r rs ih =>
    simp only [splitAll, List.map_cons, List.sum_cons]
    have h1 := ih (y - (split r y).2)
    have h2 := split_yei_le r y
    omega

/-- Art. 23 second paragraph with Art. 22(2): the ESF part is split between categories of region
    in the ratio fixed by the Commission decision. -/
def esfByCategory (esfPart : Nat) (ratio : List Nat) : List Nat := byRatio esfPart ratio

/-! ## ESF Committee (Art. 25) -/

/-- Art. 25(3): per Member State, one government, one workers' and one employers' representative. -/
def membersPerState : Nat := 3

/-- Art. 25(3), (4): members for `n` Member States, plus one representative from each of the `u`
    organisations representing workers' or employers' organisations at Union level (alternates
    not counted). -/
def committeeMembers (n u : Nat) : Nat := membersPerState * n + u

/-- Art. 25(3): appointment for at most seven years. -/
def termOk (years : Nat) : Bool := decide (years ≤ 7)

/-- Art. 25(8): an opinion is adopted by an absolute majority of the votes validly cast. -/
def opinionAdopted (inFavour validlyCast : Nat) : Bool := decide (validlyCast < 2 * inFavour)

/-- Art. 25(8): a tie is not a majority. -/
theorem tie_not_adopted (k : Nat) : opinionAdopted k (2 * k) = false := by
  simp [opinionAdopted]

/-- Art. 25(6): matters on which the Committee must be consulted or which it endorses. -/
inductive CommitteeTask where
  /-- Art. 25(6)(a): draft Commission decisions on ESF programmes. -/
  | programmeDecisions
  /-- Art. 25(6)(b): planned use of technical assistance and other ESF strategy issues. -/
  | technicalAssistance
  /-- Art. 25(6)(c): list of common themes for transnational cooperation (Art. 10(3)). -/
  | transnationalThemes
  deriving DecidableEq, Repr

/-- Art. 25(6)(c) endorses; (a) and (b) are consultations. -/
def CommitteeTask.endorsement : CommitteeTask → Bool
  | .transnationalThemes => true
  | _ => false

end EuLaw.Regional.ESF2014
