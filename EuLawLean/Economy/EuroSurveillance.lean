import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71

/-!
# Euro area surveillance ("two-pack") and the Treaty bans on monetary financing and privileged access

This module models four acts of chapter 10 (economic and monetary policy):

* Regulation (EU) No 472/2013 on the strengthening of economic and budgetary surveillance of
  Member States in the euro area experiencing or threatened with serious difficulties with respect
  to their financial stability (OJ L 140, 27.5.2013, p. 1), CELEX 32013R0472;
* Regulation (EU) No 473/2013 on common provisions for monitoring and assessing draft budgetary
  plans and ensuring the correction of excessive deficit of the Member States in the euro area
  (OJ L 140, 27.5.2013, p. 11), CELEX 32013R0473;
* Council Regulation (EC) No 3603/93 specifying definitions for the application of the
  prohibitions referred to in Articles 104 and 104b(1) of the EC Treaty (now Articles 123 and
  125(1) TFEU) (OJ L 332, 31.12.1993, p. 1), CELEX 31993R3603;
* Council Regulation (EC) No 3604/93 specifying definitions for the application of the prohibition
  of privileged access referred to in Article 104a of the EC Treaty (now Article 124 TFEU)
  (OJ L 332, 31.12.1993, p. 4), CELEX 31993R3604.

## Status on 10 December 2026 (CELLAR, retrieved 10 December 2026)

All four acts are in force (`resource_legal_in-force` true, no end of validity).

* Regulations 472/2013 and 473/2013 had never been amended until two acts of 25 November 2026,
  published in OJ L on 8 December 2026:
  * Regulation (EU) 2026/2669 amending Regulation (EU) No 472/2013;
  * Regulation (EU) 2026/2668 amending Regulations (EU) No 1173/2011 and (EU) No 473/2013
    (alignment with the 2024 economic governance reform: Regulation (EU) 2024/1263, Council
    Regulation (EU) 2024/1264 and Council Directive (EU) 2024/1265).

  Both enter into force on the twentieth day following publication (Art. 2 and Art. 3), that is
  on 28 December 2026. On 10 December 2026 the original texts therefore still apply, and the
  amended texts apply from 28 December 2026. Both versions are modelled (`Version`, `versionAt`).
  Directive (EU) 2024/1265 did not amend Regulation 473/2013 itself: it amended Directive
  2011/85/EU, whose Art. 8a (independent fiscal institutions) the amended Art. 2(1)(a) and Art. 5
  of Regulation 473/2013 now refer to. Regulation (EU) 2024/1263 repealed Regulation (EC)
  No 1466/97 (Art. 37, from 30 April 2024) without a correlation clause, so until 28 December 2026
  the provisions of Regulations 472/2013 and 473/2013 built on stability programmes and the
  medium-term objective (e.g. Art. 4(1) and Art. 5(1)(a) of 473/2013, Art. 10(1) and Art. 12 of
  472/2013) are largely empty; Art. 32 of Regulation 2024/1263 governs its interaction with
  adjustment programmes. The 2026 amendments delete or rewrite them.
* Regulations 3603/93 and 3604/93 have never been amended (only a corrigendum to 3604/93). They
  still give the binding definitions for Articles 123, 124 and 125(1) TFEU (the ECB applies them
  in its convergence reports and in monitoring national central banks). Several provisions are
  spent: Art. 1(1)(b)(i) and Art. 1(2) of 3603/93 (claims existing on 1 January 1994 and their
  conversion, the United Kingdom "ways and means" facility), Art. 2(1) (stage two of EMU), the
  15 % coin limit for Germany until 31 December 1996 (Art. 6, second paragraph), and the
  Luxembourg Monetary Institute (replaced by the Banque centrale du Luxembourg in 1998). The
  directives cited in Art. 4 of 3604/93 and Directive 80/723/EEC are repealed; references are read
  through the correlation tables of their successors (Regulation (EU) No 575/2013, Directive
  2009/138/EC, Directive 2009/65/EC, Directive 2014/65/EU, Directive 2006/111/EC). Regulation
  (EEC) No 1969/88 cited in Art. 7 of 3603/93 was replaced by Council Regulation (EC) No 332/2002
  (medium-term financial assistance for non-euro balances of payments).

## Modelled provisions

Regulation 472/2013 (both versions): scope (Art. 1(1)(b), lenders); mandatory enhanced
surveillance for precautionary assistance (Art. 2(3), (4) original; Art. 2(3) amended: only if new
policy measures are required); six-monthly prolongation (Art. 2(1)); when a macroeconomic
adjustment programme is required (Art. 7(1), 7(12)); quarterly monitoring (Arts. 3(5), 7(4));
consistency rules during a programme (Arts. 10 to 13, with Art. 13 of Regulation 473/2013);
post-programme surveillance until 75 % of the assistance from Member States, the EFSM, the ESM
or the EFSF is repaid (Art. 14(1)); the reverse qualified majority (Art. 14(1), (4)); the 2026
five-year specific assessment, suspension and re-assessment triggers (Art. 14(2a), (2b)); voting
of euro area members without the Member State concerned with the qualified majority of
Art. 238(3)(a) TFEU, including the blocking minority rule (Art. 15).

Regulation 473/2013 (both versions): common budgetary timeline (Art. 4: medium-term plans by
30 April in the original version, draft central government budget public by 15 October, budget
adopted by 31 December); draft budgetary plans by 15 October and their content (Art. 6, original
8 items and amended 10 items, the 0.1 % of GDP detail threshold); Commission opinion by
30 November, and the exceptional procedure (consultation within one week, opinion within two
weeks, revised plan within three weeks, new opinion within three weeks) computed with
Regulation 1182/71 (Art. 7); debt issuance reporting (Art. 8); reporting in the excessive deficit
procedure, six-monthly or quarterly (Art. 10); the original Art. 11 recommendation on risk of
non-compliance; independent bodies (Art. 2(1)(a), Art. 5); review reports (Art. 16); the original
delegation periods (Art. 14).

Regulation 3603/93: public sector (Art. 3, Art. 8(2)), public undertaking (Art. 8(1)), overdraft
and other credit facilities (Art. 1(1)), purchases for foreign exchange reserve management
(Art. 2(2)), intraday credit (Art. 4), cheque float (Art. 5), coin holdings below 10 % (Art. 6),
IMF and medium-term financial assistance obligations (Art. 7), the Art. 123(2) TFEU exception for
publicly owned credit institutions, and the secondary market safeguards of the Court of Justice
(Gauweiler, C-62/14, EU:C:2015:400, paras 102 to 111; Weiss, C-493/17, EU:C:2018:1000, paras 106
to 144) as a simplified checklist.

Regulation 3604/93: measure establishing privileged access (Art. 1(1)), its exceptions
(Art. 1(2)), prudential considerations (Art. 2), public undertaking (Art. 3), financial
institutions (Art. 4).

Not modelled: the content of the economic dialogue (Art. 15 of 473/2013, Arts. 3(8), 3(9) of
472/2013), the confidentiality rules, the debt sustainability analysis itself, the macroeconomic
imbalance and excessive deficit procedures (other modules or acts). Amounts are in whole units
(EUR million) and population in thousands, with exact Nat arithmetic.
-/

namespace EuLaw.Economy.EuroSurveillance

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Versions -/

/-- The text of Regulations 472/2013 and 473/2013 that applies: the original 2013 text, or the
    text as amended by Regulations (EU) 2026/2669 and 2026/2668. -/
inductive Version where
  | original
  | amended2026
  deriving DecidableEq, Repr

/-- Regulations (EU) 2026/2668 and 2026/2669, published on 8 December 2026, enter into force on
    the twentieth day following publication: 28 December 2026. -/
def amendmentDate : Date := ⟨2026, 12, 28⟩

/-- The version applicable on a date. -/
def versionAt (d : Date) : Version :=
  if amendmentDate ≤ d then .amended2026 else .original

/-- Art. 20 of Regulation 472/2013 and Art. 18 of Regulation 473/2013: entry into force on the
    third day following publication on 27 May 2013, i.e. on 30 May 2013. -/
def twoPackInForce : Date := ⟨2013, 5, 30⟩

/-! ## Regulation 472/2013: lenders and enhanced surveillance -/

/-- Sources of financial assistance named in Art. 1(1)(b). -/
inductive Lender where
  | memberState
  | thirdCountry
  | efsm
  | esm
  | efsf
  | imf
  | otherIFI
  deriving DecidableEq, Repr

/-- Art. 1(1)(b) and Art. 2(3): lenders whose assistance brings a Member State within scope. The
    2026 amendment drops the EFSF, which cannot engage in new programmes since 1 July 2013
    (recital 7 of Regulation 2026/2669). -/
def Lender.inScope : Version → Lender → Bool
  | .original, _ => true
  | .amended2026, l => l != .efsf

/-- Art. 7(1): requests for assistance from these lenders require a draft macroeconomic adjustment
    programme (another international financial institution is not listed). -/
def Lender.art7 : Version → Lender → Bool
  | v, l => l != .otherIFI && l.inScope v

/-- Art. 14(1): assistance counted for post-programme surveillance (Member States, EFSM, ESM,
    EFSF; not the IMF, third countries or other institutions). The EFSF stays in Art. 14(1) after
    2026 because its loans are still being repaid. -/
def Lender.countsForPPS : Lender → Bool
  | .memberState | .efsm | .esm | .efsf => true
  | _ => false

/-- A precautionary facility (Art. 2(3), (4)). -/
structure PrecautionaryFacility where
  lender : Lender
  /-- A credit line (as opposed to other precautionary instruments). -/
  creditLine : Bool
  /-- Its provision requires the adoption of new policy measures. -/
  newPolicyMeasures : Bool
  /-- It has been drawn. -/
  drawn : Bool
  deriving DecidableEq, Repr

/-- Art. 2(3), (4): the Commission must subject the Member State to enhanced surveillance.
    Original: always, except for an undrawn credit line not conditional on new policy measures.
    Amended (2026): only where the assistance requires the adoption of new policy measures,
    "including where that financial assistance has not yet been drawn" (recital 9). -/
def mandatoryEnhancedSurveillance (v : Version) (f : PrecautionaryFacility) : Bool :=
  f.lender.inScope v &&
    match v with
    | .original => !(f.creditLine && !f.newPolicyMeasures && !f.drawn)
    | .amended2026 => f.newPolicyMeasures

/-- Art. 2(1), third subparagraph: every six months the Commission decides whether to prolong
    enhanced surveillance; the `k`-th decision falls `6 k` months after the initial decision. -/
def prolongationDecision (start : Date) (k : Nat) : Date := start.addMonths (6 * k)

/-- Art. 3(5) (enhanced surveillance) and Art. 7(4) (adjustment programme): the Commission reports
    every quarter (three months); the `k`-th assessment. -/
def quarterlyAssessment (start : Date) (k : Nat) : Date := start.addMonths (3 * k)

/-! ## Regulation 472/2013: macroeconomic adjustment programmes and consistency -/

/-- The kind of assistance requested (Art. 7(1), 7(12)). -/
inductive AssistanceKind where
  /-- A full programme loan. -/
  | programme
  /-- Precautionary assistance. -/
  | precautionary
  /-- A loan for the recapitalisation of financial institutions. -/
  | bankRecapitalisation
  /-- A new ESM instrument for which the ESM rules do not provide for an adjustment programme. -/
  | esmWithoutProgramme
  deriving DecidableEq, Repr

/-- Art. 7(1) and 7(12): a draft macroeconomic adjustment programme is required. For the
    instruments in Art. 7(12) the Council instead approves the main policy requirements by
    decision (third subparagraph). -/
def adjustmentProgrammeRequired (v : Version) (l : Lender) (k : AssistanceKind) : Bool :=
  l.art7 v && k == .programme

/-- Art. 7(12), third subparagraph: Council decision on the main policy requirements of ESM
    conditionality (only ESM in the amended version; ESM or EFSF in the original). -/
def councilDecisionOnConditionality (v : Version) (l : Lender) (k : AssistanceKind) : Bool :=
  (l == .esm || (v == .original && l == .efsf)) && k != .programme

/-- Article numbers of Regulation 473/2013 that exist in a version (Arts. 9, 11, 12, 14 and 17
    are deleted by Regulation 2026/2668). -/
def reg473Exists (v : Version) (art : Nat) : Bool :=
  1 ≤ art && art ≤ 18 &&
    match v with
    | .original => true
    | .amended2026 => !([9, 11, 12, 14, 17].contains art)

/-- Art. 13 of Regulation 472/2013: during a programme only Arts. 1 to 5 and 13 to 18 of
    Regulation 473/2013 apply. -/
def reg472Art13Allows (art : Nat) : Bool := (1 ≤ art && art ≤ 5) || (13 ≤ art && art ≤ 18)

/-- Art. 13 of Regulation 473/2013: articles disapplied for a Member State under a programme
    (original: Arts. 6 to 12; amended: Arts. 6, 7, 8 and 10). -/
def reg473Art13Excludes (v : Version) (art : Nat) : Bool :=
  match v with
  | .original => 6 ≤ art && art ≤ 12
  | .amended2026 => [6, 7, 8, 10].contains art

/-- Whether an article of Regulation 473/2013 applies to a Member State, given whether it is under
    a macroeconomic adjustment programme. -/
def reg473Applies (v : Version) (underProgramme : Bool) (art : Nat) : Bool :=
  reg473Exists v art && (!underProgramme || (reg472Art13Allows art && !reg473Art13Excludes v art))

/-- Art. 11: Regulation 1176/2011 (macroeconomic imbalances) does not apply during a programme. -/
def mipApplies (underProgramme : Bool) : Bool := !underProgramme

/-- Art. 12 (original only, deleted in 2026): exemption from the European Semester monitoring
    during a programme. -/
def semesterExempt (v : Version) (underProgramme : Bool) : Bool :=
  v == .original && underProgramme

/-! ## Regulation 472/2013: post-programme surveillance (Art. 14) -/

/-- A loan received under a programme: amounts in EUR million. -/
structure Loan where
  lender : Lender
  disbursed : Nat
  repaid : Nat
  deriving DecidableEq, Repr

/-- Assistance counted in Art. 14(1). -/
def ppsReceived : List Loan → Nat
  | [] => 0
  | l :: ls => (if l.lender.countsForPPS then l.disbursed else 0) + ppsReceived ls

/-- Repayments counted in Art. 14(1) (capped at the disbursed amount of each loan). -/
def ppsRepaid : List Loan → Nat
  | [] => 0
  | l :: ls => (if l.lender.countsForPPS then min l.repaid l.disbursed else 0) + ppsRepaid ls

/-- Art. 14(1): a Member State is under post-programme surveillance "as long as a minimum of 75 %
    of the financial assistance received ... has not been repaid", i.e. while repayments are below
    75 % of the assistance received. -/
def underPPSAmounts (received repaid : Nat) : Bool := repaid * 4 < received * 3

/-- Art. 14(1) on a list of loans. -/
def underPPS (loans : List Loan) : Bool := underPPSAmounts (ppsReceived loans) (ppsRepaid loans)

/-- Art. 14(1), second and third sentences, and Art. 14(4) (original): reverse qualified
    majority. The Commission proposal is deemed adopted unless the Council rejects it by qualified
    majority within 10 days of its adoption (period computed under Regulation 1182/71). -/
def deemedAdopted (hol : List Date) (proposal : Date) (rejection : Option Date) : Bool :=
  match rejection with
  | none => true
  | some r => periodEnd hol proposal (.days 10) < r.toDays

/-- Art. 14(2a) (2026): the specific assessment may be carried out five years after post-programme
    surveillance starts. -/
def specificAssessmentFrom (ppsStart : Date) : Date := ppsStart.addMonths 60

/-- Art. 14(2a), second subparagraph (2026): the Commission may suspend the Art. 14(1a)
    assessments for five years if it finds no material risk to repayment, after an EFC opinion. -/
def suspensionEnd (decision : Date) : Date := decision.addMonths 60

/-- The circumstances listed in Art. 14(2a), first subparagraph, points (a) to (e). -/
structure RepaymentRisk where
  /-- (a) general government debt above 90 % of GDP. -/
  debtAbove90 : Bool
  /-- (b) an excessive deficit has been found under Art. 126(6) TFEU. -/
  excessiveDeficit : Bool
  deriving DecidableEq, Repr

/-- Art. 14(2b) (2026): a new specific assessment is required (a) on expiry of the suspension,
    (b) if circumstance (a) or (b) changes (in either direction), or (c) if the debt
    sustainability analysis, the borrowing conditions or financial stability materially worsen. -/
def newAssessmentRequired (atSuspension now : RepaymentRisk) (expired materiallyWorse : Bool) :
    Bool :=
  expired || atSuspension.debtAbove90 != now.debtAbove90 ||
    atSuspension.excessiveDeficit != now.excessiveDeficit || materiallyWorse

/-- Art. 14(3) (original) and Art. 14(1b) (2026): the Commission communicates its assessment every
    six months, unless (2026 only) the assessments are suspended under Art. 14(2a). -/
def ppsAssessmentDue (v : Version) (suspended : Bool) : Bool :=
  match v with
  | .original => true
  | .amended2026 => !suspended

/-! ## Regulation 472/2013: voting (Art. 15, Art. 238(3)(a) TFEU) -/

/-- A Council member taking part in the vote: population (thousands) and vote. -/
structure Voter where
  state : String
  population : Nat
  yes : Bool
  deriving DecidableEq, Repr

/-- Art. 15, first paragraph: only euro area members vote, without the Member State concerned. -/
def eligibleVoters (euroArea : List Voter) (concerned : String) : List Voter :=
  euroArea.filter (fun v => v.state != concerned)

/-- Number of members voting in favour. -/
def yesCount : List Voter → Nat
  | [] => 0
  | v :: vs => (if v.yes then 1 else 0) + yesCount vs

/-- Population of the members voting in favour. -/
def yesPop : List Voter → Nat
  | [] => 0
  | v :: vs => (if v.yes then v.population else 0) + yesPop vs

/-- Total population of the participating members. -/
def totalPop : List Voter → Nat
  | [] => 0
  | v :: vs => v.population + totalPop vs

/-- Insert into a list sorted in decreasing order. -/
def insertDesc (x : Nat) : List Nat → List Nat
  | [] => [x]
  | y :: ys => if x ≥ y then x :: y :: ys else y :: insertDesc x ys

/-- Sort in decreasing order. -/
def sortDesc : List Nat → List Nat
  | [] => []
  | x :: xs => insertDesc x (sortDesc xs)

/-- Number of the largest members needed to exceed `35 %` of `total`, adding from `acc`. -/
def countOver35 (total : Nat) : Nat → List Nat → Nat
  | _, [] => 0
  | acc, p :: ps => if (acc + p) * 100 > 35 * total then 1 else 1 + countOver35 total (acc + p) ps

/-- Art. 238(3)(a) TFEU: the minimum number of members representing more than 35 % of the
    population of the participating Member States. -/
def minMembersOver35 (vs : List Voter) : Nat :=
  countOver35 (totalPop vs) 0 (sortDesc (vs.map (·.population)))

/-- Art. 238(3)(a) TFEU, as applied by Art. 15, second paragraph: at least 55 % of the
    participating members comprising at least 65 % of their population; a blocking minority must
    include at least the minimum number of members representing more than 35 % of the population,
    plus one member, failing which the qualified majority is deemed attained. Abstentions count as
    votes not in favour. -/
def qualifiedMajority (vs : List Voter) : Bool :=
  let n := vs.length
  let y := yesCount vs
  y * 100 ≥ 55 * n &&
    (yesPop vs * 100 ≥ 65 * totalPop vs || n - y < minMembersOver35 vs + 1)

/-! ## Regulation 473/2013: common budgetary timeline (Art. 4) and draft budgetary plans -/

/-- Art. 4(1) (original only): national medium-term fiscal plans public preferably by 15 April,
    no later than 30 April. Deleted by Regulation 2026/2668. -/
def mediumTermPlanDeadline (v : Version) (year : Nat) : Option Date :=
  match v with
  | .original => some ⟨year, 4, 30⟩
  | .amended2026 => none

/-- Art. 4(2): draft central government budget public by 15 October. Art. 6(1): draft budgetary
    plan submitted to the Commission and the Eurogroup by 15 October. -/
def draftBudgetDeadline (year : Nat) : Date := ⟨year, 10, 15⟩

/-- Art. 4(3): budget adopted (or fixed upon) and public by 31 December. -/
def budgetAdoptionDeadline (year : Nat) : Date := ⟨year, 12, 31⟩

/-- A Member State's budgetary cycle for the budget of year `year + 1`. -/
structure BudgetCycle where
  year : Nat
  draftPublished : Date
  dbpSubmitted : Date
  /-- Date of adoption and publication; `none` if not adopted. -/
  adopted : Option Date
  /-- Reversionary budget procedures are in place (Art. 4(3), second sentence). -/
  reversionaryProcedure : Bool
  deriving DecidableEq, Repr

/-- Breaches of the common budgetary timeline (Arts. 4(2), 4(3), 6(1)). -/
inductive TimelineBreach where
  | lateDraftBudget
  | lateDraftBudgetaryPlan
  | budgetNotAdoptedInTime
  | noReversionaryProcedure
  deriving DecidableEq, Repr

/-- All breaches in a cycle. -/
def timelineBreaches (c : BudgetCycle) : List TimelineBreach :=
  let late := match c.adopted with
    | some d => decide (budgetAdoptionDeadline c.year < d)
    | none => true
  (if draftBudgetDeadline c.year < c.draftPublished then [.lateDraftBudget] else []) ++
  (if draftBudgetDeadline c.year < c.dbpSubmitted then [.lateDraftBudgetaryPlan] else []) ++
  (if late then [.budgetNotAdoptedInTime] else []) ++
  (if c.reversionaryProcedure then [] else [.noReversionaryProcedure])

/-- Art. 6(3): items of the draft budgetary plan. -/
inductive DbpItem where
  /-- Original (a): targeted budget balance by subsector. Amended (g): balance and debt. -/
  | budgetBalance
  /-- Original (b), amended (d): unchanged-policy projections, including gross fixed capital
      formation. -/
  | unchangedPolicyProjections
  /-- Original (c): targeted expenditure and revenue (expenditure benchmark). -/
  | targetedExpenditureRevenue
  /-- Original (d), amended (h): expenditure by function (amended: including defence). -/
  | expenditureByFunction
  /-- Original (e), amended (b): description and quantification of measures. -/
  | measures
  /-- Original (f), amended (e): macroeconomic assumptions. -/
  | macroAssumptions
  /-- Original (g): methodology annex; amended (i): assumptions and methodologies for measures. -/
  | methodology
  /-- Original (h), amended (j): how reforms and investment address the CSRs. -/
  | reformsAndCSRs
  /-- Amended (a): growth rate of net expenditure and its components. -/
  | netExpenditureGrowth
  /-- Amended (c): Union programmes matched by Union funds and national co-financing. -/
  | unionProgrammes
  /-- Amended (f): revenue and expenditure projections consistent with (a) to (e). -/
  | revenueExpenditureProjections
  deriving DecidableEq, Repr

/-- Art. 6(3): the required items in each version. -/
def dbpItems : Version → List DbpItem
  | .original =>
    [.budgetBalance, .unchangedPolicyProjections, .targetedExpenditureRevenue,
     .expenditureByFunction, .measures, .macroAssumptions, .methodology, .reformsAndCSRs]
  | .amended2026 =>
    [.netExpenditureGrowth, .measures, .unionProgrammes, .unchangedPolicyProjections,
     .macroAssumptions, .revenueExpenditureProjections, .budgetBalance, .expenditureByFunction,
     .methodology, .reformsAndCSRs]

/-- Items missing from a submitted plan. -/
def missingItems (v : Version) (submitted : List DbpItem) : List DbpItem :=
  (dbpItems v).filter (fun i => !submitted.contains i)

/-- Art. 6(3), second subparagraph: the description of measures may be less detailed for measures
    with a budgetary impact estimated below 0.1 % of GDP. -/
def lessDetailAllowed (impact gdp : Nat) : Bool := impact * 1000 < gdp

/-- Art. 6(3) (amended): the plan covers the budget year and the previous one; original: only the
    forthcoming year. -/
def dbpYearsCovered : Version → Nat
  | .original => 1
  | .amended2026 => 2

/-! ## Regulation 473/2013: assessment of draft budgetary plans (Art. 7) -/

/-- Art. 7(1): opinion as soon as possible and in any event by 30 November. -/
def opinionDeadline (year : Nat) : Date := ⟨year, 11, 30⟩

/-- Art. 7(2): consultation of the Member State within one week of submission. -/
def consultationEnd (hol : List Date) (submitted : Date) : Nat :=
  periodEnd hol submitted (.weeks 1)

/-- Art. 7(2): in the exceptional case, opinion within two weeks of submission. -/
def seriousOpinionEnd (hol : List Date) (submitted : Date) : Nat :=
  periodEnd hol submitted (.weeks 2)

/-- Art. 7(2): revised plan within three weeks of the date of the opinion. -/
def revisedPlanEnd (hol : List Date) (opinion : Date) : Nat :=
  periodEnd hol opinion (.weeks 3)

/-- Art. 7(2), third subparagraph: new opinion within three weeks of the revised plan. -/
def newOpinionEnd (hol : List Date) (revised : Date) : Nat :=
  periodEnd hol revised (.weeks 3)

/-- Art. 7(2): the ground for the exceptional procedure. Original: particularly serious
    non-compliance with the SGP obligations. Amended: with the net expenditure path set under
    Regulation 2024/1263 or, in an excessive deficit procedure, the corrective net expenditure
    path. -/
inductive SeriousNonCompliance where
  | sgpObligations
  | netExpenditurePath
  | correctiveNetExpenditurePath
  deriving DecidableEq, Repr

/-- Whether a ground can trigger Art. 7(2) in a version. -/
def SeriousNonCompliance.valid : Version → SeriousNonCompliance → Bool
  | .original, .sgpObligations => true
  | .original, _ => false
  | .amended2026, .sgpObligations => false
  | .amended2026, _ => true

/-- Art. 8(1): recipients of ex ante reports on debt issuance plans (the 2026 amendment drops the
    Eurogroup). -/
def debtIssuanceRecipients : Version → List String
  | .original => ["Commission", "Eurogroup"]
  | .amended2026 => ["Commission"]

/-! ## Regulation 473/2013: excessive deficit procedure (Arts. 9 to 12) -/

/-- The EDP step the Member State is at. -/
inductive EdpStep where
  /-- Recommendation under Art. 126(7) TFEU. -/
  | recommendation
  /-- Notice under Art. 126(9) TFEU. -/
  | notice
  deriving DecidableEq, Repr

/-- Months between reports: six after a recommendation, three after a notice (Art. 10(4), (5)
    original; Art. 10(1), (2) amended). -/
def EdpStep.interval : EdpStep → Nat
  | .recommendation => 6
  | .notice => 3

/-- The `k`-th follow-up report (k ≥ 1), counted from the first report on effective action under
    Art. 3(4a) (now 3(5)) or Art. 5(1a) of Regulation 1467/97. Original: "for the first time six
    (three) months after" that report "and thereafter on a six-monthly (quarterly) basis";
    amended: "every six months (every quarter) starting from the submission of the first report".
    Both readings give the same dates. -/
def followUpReport (first : Date) (s : EdpStep) (k : Nat) : Date :=
  first.addMonths (s.interval * k)

/-- Follow-up reports due strictly before the abrogation of the excessive deficit decision
    (at most `bound` reports are listed). -/
def reportsBefore (first abrogation : Date) (s : EdpStep) (bound : Nat) : List Date :=
  ((List.range bound).map (· + 1)).filterMap fun k =>
    let d := followUpReport first s k
    if d < abrogation then some d else none

/-- Art. 10(1): original: reporting applies on a request from the Commission; amended: it applies
    by operation of the Regulation once the Council addresses the recommendation or notice. -/
def edpReportingApplies (v : Version) (commissionRequest : Bool) : Bool :=
  match v with
  | .original => commissionRequest
  | .amended2026 => true

/-- Art. 9 (original only): an economic partnership programme after an Art. 126(6) decision. -/
def economicPartnershipProgrammeRequired (v : Version) (excessiveDeficitDecision : Bool) : Bool :=
  v == .original && excessiveDeficitDecision

/-- Art. 11(2) (original only): the Commission addresses a recommendation where compliance with the
    correction deadline is at risk. Deleted in 2026 (recital 26 of Regulation 2026/2668). -/
def riskRecommendation (v : Version) (riskOfNonCompliance : Bool) : Bool :=
  v == .original && riskOfNonCompliance

/-! ## Regulation 473/2013: independent bodies, delegation, reports -/

/-- Art. 2(1)(a) (original): the features of an independent body. The amended text refers instead
    to the independent fiscal institutions of Art. 8a of Directive 2011/85/EU. -/
structure IndependentBody where
  structurallyIndependentOrAutonomous : Bool
  statutoryRegime : Bool
  noInstructions : Bool
  communicatesPublicly : Bool
  meritNomination : Bool
  adequateResources : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1)(a) (original): all features are required. -/
def IndependentBody.qualifies (b : IndependentBody) : Bool :=
  b.structurallyIndependentOrAutonomous && b.statutoryRegime && b.noInstructions &&
    b.communicatesPublicly && b.meritNomination && b.adequateResources

/-- Art. 14(2) (original): the delegation for Art. 10(3) runs for three years from 30 May 2013 and
    is tacitly extended for identical periods; end of the `k`-th period (k ≥ 1). The delegation is
    deleted by Regulation 2026/2668. -/
def delegationPeriodEnd (k : Nat) : Date := twoPackInForce.addMonths (36 * k)

/-- Art. 16 of Regulation 473/2013 and Art. 19 of Regulation 472/2013: the `k`-th review report.
    473/2013 original: by 14 December 2014 and every five years; amended: by 31 December 2030 and
    every five years. 472/2013 (unchanged): by 1 January 2014 and every five years. -/
def reg473Report (v : Version) (k : Nat) : Date :=
  match v with
  | .original => ⟨2014 + 5 * k, 12, 14⟩
  | .amended2026 => ⟨2030 + 5 * k, 12, 31⟩

/-- Art. 19 of Regulation 472/2013: report dates. -/
def reg472Report (k : Nat) : Date := ⟨2014 + 5 * k, 1, 1⟩

/-! ## Regulation 3603/93 and 3604/93: public sector and public undertakings -/

/-- State holdings in an undertaking (Art. 8(1) of 3603/93, Art. 3(1) of 3604/93). -/
structure StateHolding where
  capitalHeld : Nat
  capitalTotal : Nat
  votesHeld : Nat
  votesTotal : Nat
  appointees : Nat
  boardSize : Nat
  /-- Dominant influence established otherwise (ownership, participation or governing rules). -/
  otherDominantInfluence : Bool
  deriving DecidableEq, Repr

/-- The presumption of dominant influence: major part of the subscribed capital, majority of the
    votes, or power to appoint more than half of a body. -/
def StateHolding.presumedDominant (h : StateHolding) : Bool :=
  h.capitalHeld * 2 > h.capitalTotal || h.votesHeld * 2 > h.votesTotal ||
    h.appointees * 2 > h.boardSize

/-- Art. 8(1) of 3603/93 and Art. 3(1) of 3604/93: public undertaking. -/
def StateHolding.publicUndertaking (h : StateHolding) : Bool :=
  h.presumedDominant || h.otherDominantInfluence

/-- Counterparties (Art. 3 and 8 of 3603/93, Art. 1(1) and 3 of 3604/93). -/
inductive Entity where
  | unionBody
  | centralGovernment
  | regionalOrLocalAuthority
  | publicLawBody
  | undertaking (h : StateHolding)
  /-- The ECB or a national central bank (not public sector: Art. 8(2) of 3603/93). -/
  | centralBank
  | privateEntity
  deriving DecidableEq, Repr

/-- The public sector. -/
def Entity.publicSector : Entity → Bool
  | .unionBody | .centralGovernment | .regionalOrLocalAuthority | .publicLawBody => true
  | .undertaking h => h.publicUndertaking
  | .centralBank | .privateEntity => false

/-! ## Regulation 3603/93: monetary financing (Art. 123 TFEU) -/

/-- The Court of Justice's safeguards for secondary market purchases (Gauweiler, C-62/14,
    paras 102 to 111; Weiss, C-493/17, paras 106 to 144), as a checklist. The Court makes an
    overall assessment; this conjunction is a simplification. -/
structure SecondaryMarketSafeguards where
  /-- Operators cannot know with certainty that the ESCB will buy (no prior announcement). -/
  noCertaintyForOperators : Bool
  /-- A minimum period (blackout) between issue and purchase, allowing a market price to form. -/
  blackoutPeriod : Bool
  /-- Limits per issue and issuer, and eligibility criteria. -/
  purchaseLimits : Bool
  /-- Member States' incentive to pursue sound budgetary policy is not removed. -/
  preservesFiscalIncentive : Bool
  deriving DecidableEq, Repr

/-- All safeguards met. -/
def SecondaryMarketSafeguards.ok (s : SecondaryMarketSafeguards) : Bool :=
  s.noCertaintyForOperators && s.blackoutPeriod && s.purchaseLimits && s.preservesFiscalIncentive

/-- An operation of the ECB or a national central bank with a counterparty. -/
inductive Operation where
  /-- Art. 1(1)(a): provision of funds resulting or likely to result in a debit balance. -/
  | overdraft
  /-- Art. 1(1)(b)(iii): any transaction resulting or likely to result in a claim. -/
  | otherCredit
  /-- Art. 1(1)(b)(ii) and Art. 7: financing of obligations vis-a-vis third parties; `imfOrMtfa`
      marks obligations to the IMF or under the medium-term financial assistance facility. -/
  | thirdPartyObligation (imfOrMtfa : Bool)
  /-- Art. 4: intraday credit; `sameDay` (limited to the day) and `extensionPossible`. -/
  | intraday (sameDay extensionPossible : Bool)
  /-- Art. 5: cheque collection credited before the drawee bank is debited. -/
  | chequeCollection (normalPeriodElapsed floatExceptionalSmallAveraging : Bool)
  /-- Art. 6: holding of coins issued by and credited to the public sector (EUR million). -/
  | coinHolding (holdings circulation : Nat)
  /-- Direct purchase of debt instruments from the issuer. Art. 2(2): `fxReservesOnly`, whether
      the buyer is the ECB or a euro area national central bank (`buyerInEuro`), whether the
      issuing Member State has the euro, and whether it is the buyer's own Member State. -/
  | primaryPurchase (fxReservesOnly buyerInEuro issuerInEuro sameState : Bool)
  /-- Purchase on the secondary market. -/
  | secondaryPurchase (s : SecondaryMarketSafeguards)
  /-- Art. 123(2) TFEU: supply of reserves to a publicly owned credit institution, treated like a
      private one. -/
  | reserveSupplyToPublicCreditInstitution (sameTreatmentAsPrivate : Bool)
  deriving DecidableEq, Repr

/-- Art. 6: coin holdings are not a credit facility while below 10 % of coins in circulation. -/
def coinsAllowed (holdings circulation : Nat) : Bool := holdings * 10 < circulation

/-- Art. 2(2): purchases for the sole purpose of managing foreign exchange reserves that are not
    "direct purchases": by a non-euro national central bank from another Member State, or by the
    ECB or a euro area national central bank from a non-euro Member State. -/
def fxReserveExempt (fxReservesOnly buyerInEuro issuerInEuro sameState : Bool) : Bool :=
  fxReservesOnly && ((!buyerInEuro && !sameState) || (buyerInEuro && !issuerInEuro))

/-- Art. 123(1) TFEU as specified by Regulation 3603/93: the operation of the ECB or a national
    central bank with the counterparty is prohibited. -/
def monetaryFinancing (counterparty : Entity) : Operation → Bool
  | .overdraft => counterparty.publicSector
  | .otherCredit => counterparty.publicSector
  | .thirdPartyObligation imf => counterparty.publicSector && !imf
  | .intraday sameDay ext => counterparty.publicSector && !(sameDay && !ext)
  | .chequeCollection elapsed small => counterparty.publicSector && !(elapsed && small)
  | .coinHolding h c => counterparty.publicSector && !coinsAllowed h c
  | .primaryPurchase fx b i s => counterparty.publicSector && !fxReserveExempt fx b i s
  | .secondaryPurchase s => counterparty.publicSector && !s.ok
  | .reserveSupplyToPublicCreditInstitution same => counterparty.publicSector && !same

/-! ## Regulation 3604/93: privileged access (Art. 124 TFEU) -/

/-- Art. 4: kinds of institution. -/
inductive InstitutionKind where
  | creditInstitution
  | insurance
  | lifeAssurance
  | ucits
  | investmentFirm
  /-- Similar activities, or principal activity of acquiring holdings of financial assets or
      transforming financial claims (holding and factoring companies, pension funds, ...). -/
  | similar
  | centralBank
  /-- Post office financial services: in the general government sector, or acting mainly as the
      government's financial agent. -/
  | postOffice (generalGovernment mainlyGovernmentAgent : Bool)
  /-- Institutions in the general government sector, or whose liabilities are wholly public
      debt. -/
  | generalGovernmentInstitution
  deriving DecidableEq, Repr

/-- Art. 4: financial institutions (paragraph 1, minus the exclusions of paragraph 2). -/
def InstitutionKind.financial : InstitutionKind → Bool
  | .creditInstitution | .insurance | .lifeAssurance | .ucits | .investmentFirm | .similar => true
  | .postOffice gg agent => !(gg || agent)
  | .centralBank | .generalGovernmentInstitution => false

/-- Art. 1(2): measures that do not establish privileged access, with their conditions. -/
inductive Art1Exception where
  /-- Social housing funding on terms identical to those for private borrowers. -/
  | socialHousing (identicalTerms : Bool)
  /-- Centralisation of funds with a public credit institution, part of a network or savings
      arrangement on 1 January 1994, used under market principles. -/
  | centralisation (partOfNetworkIn1994 marketUse : Bool)
  /-- Financing of disaster repair, not more favourable for the public sector. -/
  | disasterRepair (notMoreFavourable : Bool)
  deriving DecidableEq, Repr

/-- Whether the exception's conditions are met. -/
def Art1Exception.applies : Art1Exception → Bool
  | .socialHousing t => t
  | .centralisation n m => n && m
  | .disasterRepair f => f

/-- A national (or Union) measure examined under Art. 124 TFEU. -/
structure Measure where
  /-- A law, regulation or other binding instrument adopted in the exercise of public authority
      (commitments freely made in contracts are not covered). -/
  bindingPublicAct : Bool
  /-- Obliges financial institutions to acquire or hold liabilities of the public sector. -/
  obligesToHold : Bool
  /-- Confers tax advantages benefiting only financial institutions, or non-market financial
      advantages, to encourage acquiring or holding such liabilities. -/
  advantageToHold : Bool
  /-- The liabilities concerned are those of the public sector (Art. 1(1), Art. 3). -/
  issuer : Entity
  /-- The institutions targeted. -/
  target : InstitutionKind
  exception : Option Art1Exception
  /-- Art. 2: based on or consistent with Union law. -/
  consistentWithUnionLaw : Bool
  /-- Art. 2: designed to promote the soundness of financial institutions, to strengthen financial
      stability and protect customers. -/
  promotesSoundness : Bool
  deriving DecidableEq, Repr

/-- Art. 2: prudential considerations. -/
def Measure.prudential (m : Measure) : Bool := m.consistentWithUnionLaw && m.promotesSoundness

/-- Art. 1: the measure establishes privileged access. -/
def Measure.privilegedAccess (m : Measure) : Bool :=
  m.bindingPublicAct && (m.obligesToHold || m.advantageToHold) && m.issuer.publicSector &&
    m.target.financial && !(m.exception.map (·.applies)).getD false

/-- Art. 124 TFEU: prohibited, "not based on prudential considerations". -/
def Measure.prohibited (m : Measure) : Bool := m.privilegedAccess && !m.prudential

/-! ## Theorems: versions -/

/-- On 10 December 2026 the original texts still apply. -/
theorem original_on_10_december_2026 : versionAt ⟨2026, 12, 10⟩ = .original := by decide

/-- From 28 December 2026 the 2026 amendments apply. -/
theorem amended_from_28_december_2026 : versionAt ⟨2026, 12, 28⟩ = .amended2026 := by decide

/-! ## Theorems: Regulation 472/2013 -/

/-- The 2026 amendment narrows mandatory enhanced surveillance: whatever is mandatory under the
    amended text was already mandatory under the original one. -/
theorem enhanced_amended_implies_original (f : PrecautionaryFacility) :
    mandatoryEnhancedSurveillance .amended2026 f = true →
      mandatoryEnhancedSurveillance .original f = true := by
  cases f with
  | mk l c n d =>
    cases l <;> cases c <;> cases n <;> cases d <;> decide

/-- Counterexample: a drawn credit line not conditional on new policy measures triggered enhanced
    surveillance under the original text but no longer does. -/
theorem drawn_unconditional_line_changes :
    mandatoryEnhancedSurveillance .original ⟨.esm, true, false, true⟩ = true ∧
      mandatoryEnhancedSurveillance .amended2026 ⟨.esm, true, false, true⟩ = false := by decide

/-- Under both texts, an undrawn credit line that requires new policy measures triggers enhanced
    surveillance (recital 9 of Regulation 2026/2669). -/
theorem undrawn_conditional_line (v : Version) (l : Lender) (hl : l ≠ .efsf) :
    mandatoryEnhancedSurveillance v ⟨l, true, true, false⟩ = true := by
  cases v <;> cases l <;> simp_all [mandatoryEnhancedSurveillance, Lender.inScope]

/-- Art. 7(12): precautionary assistance never requires an adjustment programme. -/
theorem precautionary_no_programme (v : Version) (l : Lender) :
    adjustmentProgrammeRequired v l .precautionary = false := by
  simp [adjustmentProgrammeRequired]

/-- From 28 December 2026 a new EFSF programme falls outside Art. 7(1). -/
theorem efsf_no_programme_after_2026 :
    adjustmentProgrammeRequired .amended2026 .efsf .programme = false := by decide

/-- Art. 13 of 472/2013 and Art. 13 of 473/2013 agree: during a programme the draft budgetary plan
    (Art. 6), the Commission opinion (Art. 7) and the EDP reporting (Art. 10) do not apply in
    either version. -/
theorem programme_disapplies_dbp (v : Version) :
    reg473Applies v true 6 = false ∧ reg473Applies v true 7 = false ∧
      reg473Applies v true 10 = false := by
  cases v <;> decide

/-- The common budgetary timeline (Art. 4) and independent bodies (Art. 5) keep applying during a
    programme. -/
theorem programme_keeps_timeline (v : Version) :
    reg473Applies v true 4 = true ∧ reg473Applies v true 5 = true := by
  cases v <;> decide

/-- Without a programme every existing article applies. -/
theorem no_programme_all_apply (v : Version) (art : Nat) :
    reg473Applies v false art = reg473Exists v art := by
  simp [reg473Applies]

/-- Arithmetic form of Art. 14(1): under surveillance iff repayments are below 75 %. -/
theorem underPPSAmounts_iff (received repaid : Nat) :
    underPPSAmounts received repaid = true ↔ repaid * 4 < received * 3 := by
  simp [underPPSAmounts]

/-- Art. 14(1): repaying more can only end post-programme surveillance, never restart it. -/
theorem pps_monotone {received r₁ r₂ : Nat} (h : r₁ ≤ r₂) :
    underPPSAmounts received r₂ = true → underPPSAmounts received r₁ = true := by
  simp only [underPPSAmounts, decide_eq_true_eq]
  omega

/-- Art. 14(1): repaying exactly 75 % ends post-programme surveillance. -/
theorem pps_ends_at_75 (received : Nat) :
    underPPSAmounts (4 * received) (3 * received) = false := by
  simp only [underPPSAmounts, decide_eq_false_iff_not]
  omega

/-- A Member State that received nothing counted by Art. 14(1) is never under it. -/
theorem pps_nothing_received (repaid : Nat) : underPPSAmounts 0 repaid = false := by
  simp [underPPSAmounts]

/-- IMF loans do not count for Art. 14(1): adding one changes nothing. -/
theorem pps_ignores_imf (loans : List Loan) (d r : Nat) :
    underPPS (⟨.imf, d, r⟩ :: loans) = underPPS loans := by
  simp [underPPS, ppsReceived, ppsRepaid, Lender.countsForPPS]

/-- Art. 14(2b)(b): the debt ratio falling below 90 % also triggers a new specific assessment
    ("change", not only worsening). -/
theorem debt_improvement_triggers :
    newAssessmentRequired ⟨true, false⟩ ⟨false, false⟩ false false = true := by decide

/-- Art. 14(2b): with no expiry, no change in (a) or (b) and no material worsening, the
    suspension continues. -/
theorem suspension_continues (s : RepaymentRisk) :
    newAssessmentRequired s s false false = false := by
  cases s with
  | mk a b => cases a <;> cases b <;> decide

/-- Reverse qualified majority: a rejection after the 10-day period does not prevent adoption. -/
theorem late_rejection_ineffective (hol : List Date) (p r : Date)
    (h : periodEnd hol p (.days 10) < r.toDays) : deemedAdopted hol p (some r) = true := by
  simp [deemedAdopted, h]

/-- Number of yes votes when everyone votes yes. -/
theorem yesCount_all (vs : List Voter) (h : ∀ v ∈ vs, v.yes = true) :
    yesCount vs = vs.length := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp [yesCount, h v (by simp), ih (fun w hw => h w (by simp [hw]))]
    omega

/-- Population voting yes when everyone votes yes. -/
theorem yesPop_all (vs : List Voter) (h : ∀ v ∈ vs, v.yes = true) :
    yesPop vs = totalPop vs := by
  induction vs with
  | nil => rfl
  | cons v vs ih =>
    simp [yesPop, totalPop, h v (by simp), ih (fun w hw => h w (by simp [hw]))]

/-- A unanimous vote is a qualified majority. -/
theorem unanimous_qmv (vs : List Voter) (h : ∀ v ∈ vs, v.yes = true) :
    qualifiedMajority vs = true := by
  simp only [qualifiedMajority, yesCount_all vs h, yesPop_all vs h]
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq]
  omega

/-- Nobody voting yes is never a qualified majority (with at least one voter). -/
theorem no_yes_no_qmv (vs : List Voter) (hn : vs ≠ []) (h : yesCount vs = 0) :
    qualifiedMajority vs = false := by
  have : 0 < vs.length := List.length_pos_iff.mpr hn
  simp only [qualifiedMajority, h, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  left
  omega

/-- Art. 15: the Member State concerned never votes. -/
theorem concerned_does_not_vote (euro : List Voter) (s : String) :
    ∀ v ∈ eligibleVoters euro s, v.state ≠ s := by
  intro v hv
  simp [eligibleVoters] at hv
  exact hv.2

/-! ## Theorems: Regulation 473/2013 -/

/-- The exceptional opinion deadline (two weeks) never precedes the end of the consultation
    (one week). -/
theorem consultation_before_opinion (hol : List Date) (d : Date) :
    consultationEnd hol d ≤ seriousOpinionEnd hol d := by
  unfold consultationEnd seriousOpinionEnd periodEnd
  simp only [Period.twoDaysOrMore, Period.lastDay]
  have := nextWorkingDay_mono hol (show d.toDays + 7 * 1 ≤ d.toDays + 7 * 2 by omega)
  simp only [show decide (1 ≥ 1) = true from rfl, show decide (2 ≥ 1) = true from rfl, ite_true]
  omega

/-- Art. 7(2): the exceptional opinion deadline is at least 14 days after submission. -/
theorem serious_opinion_at_least_14_days (hol : List Date) (d : Date) :
    d.toDays + 14 ≤ seriousOpinionEnd hol d :=
  lastDay_le_periodEnd hol d (.weeks 2)

/-- Every amended draft budgetary plan item list contains the measures and the macroeconomic
    assumptions (both versions). -/
theorem dbp_core_items (v : Version) :
    (dbpItems v).contains .measures = true ∧ (dbpItems v).contains .macroAssumptions = true := by
  cases v <;> decide

/-- The 2026 amendment replaces the expenditure benchmark item by the net expenditure growth. -/
theorem dbp_net_expenditure :
    (dbpItems .original).contains .netExpenditureGrowth = false ∧
      (dbpItems .amended2026).contains .netExpenditureGrowth = true ∧
      (dbpItems .amended2026).contains .targetedExpenditureRevenue = false := by decide

/-- A complete plan has no missing items. -/
theorem complete_plan (v : Version) : missingItems v (dbpItems v) = [] := by
  cases v <;> decide

/-- Art. 6(3): the 0.1 % threshold is strict. -/
theorem less_detail_strict (gdp : Nat) : lessDetailAllowed gdp (1000 * gdp) = false := by
  simp only [lessDetailAllowed, decide_eq_false_iff_not]
  omega

/-- Art. 6(3): a smaller measure keeps the lighter description. -/
theorem less_detail_mono {a b gdp : Nat} (h : a ≤ b) :
    lessDetailAllowed b gdp = true → lessDetailAllowed a gdp = true := by
  unfold lessDetailAllowed
  intro hb
  simp only [decide_eq_true_eq] at hb ⊢
  exact Nat.lt_of_le_of_lt (Nat.mul_le_mul_right 1000 h) hb

/-- Art. 10: every second quarterly report falls on a six-monthly report date. -/
theorem quarterly_refines_six_monthly (first : Date) (k : Nat) :
    followUpReport first .notice (2 * k) = followUpReport first .recommendation k := by
  simp only [followUpReport, EdpStep.interval]
  rw [show 3 * (2 * k) = 6 * k by omega]

/-- The 2026 text has no economic partnership programme and no risk recommendation. -/
theorem amended_drops_epp_and_art11 (b : Bool) :
    economicPartnershipProgrammeRequired .amended2026 b = false ∧
      riskRecommendation .amended2026 b = false := by
  cases b <;> decide

/-- An independent body lacking any feature does not qualify (original Art. 2(1)(a)). -/
theorem instructed_body_not_independent (b : IndependentBody) (h : b.noInstructions = false) :
    b.qualifies = false := by
  simp [IndependentBody.qualifies, h]

/-! ## Theorems: Regulations 3603/93 and 3604/93 -/

/-- The presumption needs more than half: exactly 50 % of capital, votes and appointments is not
    enough. -/
theorem half_not_presumed (n : Nat) :
    StateHolding.presumedDominant ⟨n, 2 * n, n, 2 * n, n, 2 * n, false⟩ = false := by
  simp only [StateHolding.presumedDominant, Bool.or_eq_false_iff, decide_eq_false_iff_not]
  omega

/-- Art. 8(2) of 3603/93: central banks are not public sector, so no operation between central
    banks is monetary financing. -/
theorem central_bank_counterparty_allowed (op : Operation) :
    monetaryFinancing .centralBank op = false := by
  cases op <;> simp [monetaryFinancing, Entity.publicSector]

/-- Article 123(1) TFEU: an overdraft to a central government is always prohibited. -/
theorem overdraft_government_prohibited : monetaryFinancing .centralGovernment .overdraft = true :=
  by decide

/-- Art. 2(2): the Eurosystem buying debt of a euro area Member State directly from it is never
    exempt, even for foreign reserve management. -/
theorem eurosystem_primary_euro_debt (fx same : Bool) :
    monetaryFinancing .centralGovernment (.primaryPurchase fx true true same) = true := by
  cases fx <;> cases same <;> decide

/-- Art. 6: coin holdings of exactly 10 % of coins in circulation are a credit facility. -/
theorem coins_ten_percent_prohibited (c : Nat) :
    coinsAllowed c (10 * c) = false := by
  simp only [coinsAllowed, decide_eq_false_iff_not]
  omega

/-- Art. 4: intraday credit that can be extended overnight is prohibited. -/
theorem intraday_extension_prohibited (s : Bool) :
    monetaryFinancing .centralGovernment (.intraday s true) = true := by
  cases s <;> decide

/-- Secondary market purchases meeting all safeguards are not prohibited (Gauweiler, Weiss). -/
theorem safeguarded_secondary_purchase (e : Entity) :
    monetaryFinancing e (.secondaryPurchase ⟨true, true, true, true⟩) = false := by
  simp [monetaryFinancing, SecondaryMarketSafeguards.ok]

/-- Art. 1(1) of 3604/93: a contractual commitment freely made (not a binding public act) never
    establishes privileged access. -/
theorem contract_not_privileged (m : Measure) (h : m.bindingPublicAct = false) :
    m.prohibited = false := by
  simp [Measure.prohibited, Measure.privilegedAccess, h]

/-- Art. 124 TFEU and Art. 2 of 3604/93: a measure based on prudential considerations is not
    prohibited, even if it establishes privileged access. -/
theorem prudential_not_prohibited (m : Measure) (h : m.prudential = true) :
    m.prohibited = false := by
  simp [Measure.prohibited, h]

/-- Art. 3(2) of 3604/93: obligations to hold claims on central banks (e.g. minimum reserves) are
    not privileged access, since central banks are not public sector. -/
theorem central_bank_liabilities_not_privileged (m : Measure) (h : m.issuer = .centralBank) :
    m.privilegedAccess = false := by
  simp [Measure.privilegedAccess, h, Entity.publicSector]

/-- Art. 4(2): an obligation imposed on a general government institution is outside Art. 124. -/
theorem general_government_not_financial (m : Measure)
    (h : m.target = .generalGovernmentInstitution) : m.prohibited = false := by
  simp [Measure.prohibited, Measure.privilegedAccess, h, InstitutionKind.financial]

/-- Art. 9 of Regulation 3603/93 and Art. 5 of Regulation 3604/93: both enter into force on
    1 January 1994, the start of the second stage of economic and monetary union. -/
def reg3603_3604InForce : Date := ⟨1994, 1, 1⟩

/-- Art. 9 of 3603/93 and Art. 5 of 3604/93: whether the two Regulations apply on a date. -/
def reg3603_3604Apply (d : Date) : Bool := decide (reg3603_3604InForce ≤ d)

/-- Art. 9 of 3603/93 and Art. 5 of 3604/93: they did not yet apply on 31 December 1993 and
    apply from 1 January 1994. -/
theorem reg3603_3604_dates :
    reg3603_3604Apply ⟨1993, 12, 31⟩ = false ∧ reg3603_3604Apply ⟨1994, 1, 1⟩ = true := by
  decide

end EuLaw.Economy.EuroSurveillance
