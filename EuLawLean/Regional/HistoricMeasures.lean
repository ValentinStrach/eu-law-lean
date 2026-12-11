import EuLawLean.Time.Calendar

/-!
# Historic ERDF measures: Friuli earthquake (Reg. 1506/76), Greek islands (Reg. 215/84) and
# textile zones (Reg. 219/84)

Sources (texts retrieved from CELLAR on 10 December 2026):

* Council Regulation (EEC) No 1506/76 of 21 June 1976 on the Community contribution towards
  repairing the infrastructural damage caused by the earthquake in May 1976 in the region of
  Friuli/Venezia Giulia, OJ L 168, 28.6.1976, p. 11,
  <http://publications.europa.eu/resource/celex/31976R1506>.
* Council Regulation (EEC) No 215/84 of 18 January 1984 instituting a specific Community measure
  contributing to the development of certain regions of Greece in the context of Community
  enlargement, OJ L 27, 31.1.1984, p. 5,
  <http://publications.europa.eu/resource/celex/31984R0215>.
* Council Regulation (EEC) No 219/84 of 18 January 1984 instituting a specific Community regional
  development measure contributing to overcoming constraints on the development of new economic
  activities in certain zones adversely affected by restructuring of the textile and clothing
  industry, OJ L 27, 31.1.1984, p. 22, as amended by Council Regulation (EEC) No 3636/85 of
  17 December 1985 (OJ L 350, 27.12.1985; consolidated version 01984R0219-19851228),
  <http://publications.europa.eu/resource/celex/31984R0219>.
* Referred-to acts: Council Regulation (EEC) No 724/75 (ERDF, Art. 13 "non-quota" specific
  measures), Council Regulation (EEC) No 2615/80 (French and Italian regions) as amended by
  Council Regulation (EEC) No 214/84 of 18 January 1984 (same OJ, p. 1), whose Arts. 4 to 6
  Reg. 215/84 makes applicable; Council Regulation (EEC) No 1787/84 (new ERDF Regulation);
  Council Regulations (EEC) No 2052/88 and No 4254/88 (1988 reform of the Structural Funds).

## Legal status on 10 December 2026

CELLAR flags all three acts "in force" (`resource_legal_in-force` 1, end of validity
9999-12-31) and lists no repealing act; the only amending act is Reg. 3636/85 (for 219/84). No
consolidated version exists for 1506/76 or 215/84. All three are nevertheless entirely spent:

* **Reg. 1506/76.** A one-off contribution "within the limit of the Budget appropriations for
  this purpose" (Art. 1). Applications could be submitted "not later than 31 December 1976"
  (Art. 4(2)), so no new assistance could be decided after that; the procedure was that of
  Reg. 724/75 applied "by analogy" (Art. 4(1)), and Reg. 724/75 was itself repealed by Art. 48
  of Reg. 1787/84 from 1 January 1985 (Art. 49). Nothing in the act runs beyond the
  completion of the 1976 to 1977 projects.
* **Regs. 215/84 and 219/84.** Specific Community measures under Art. 13 of Reg. 724/75,
  implemented by a special programme whose duration is "five years starting from the 60th day
  following the date on which this Regulation enters into force" (Art. 3(6) of each). Entry
  into force on the day after publication: 1 February 1984. Programme period: 1 April 1984 to
  31 March 1989. For the German zones added by Reg. 3636/85 (in force 28 December 1985,
  its Art. 3): 26 February 1986 to 25 February 1991. Their legal basis, Reg. 724/75, was
  repealed by Reg. 1787/84 (Art. 48) "subject to Art. 45", which kept the budget resources for
  specific measures already instituted; Reg. 1787/84 was repealed by Art. 14 of Reg. 4254/88
  (applying from its adoption, 19 December 1988) subject to Art. 15 of Reg. 2052/88, under
  which the reform "shall not affect multiannual operations approved ... before adoption of this
  Regulation". So the programmes could run to their end, the last one in February 1991, and
  were closed in the early 1990s. No later act expressly repeals 215/84 or 219/84: they are
  spent by expiry of their only operative content, not repealed.

The amounts of Community assistance are not in the acts: each programme's ceiling is "the
amount fixed by the Commission at the time when the programme is approved" (Art. 5(4) of
219/84 and of 2615/80 applied by 215/84), and the Friuli contribution is limited by the budget
appropriations. These Commission decisions are not modelled; the computable content is the set
of contribution rates, caps and dates, modelled below.

## Provisions modelled

Reg. 1506/76: Art. 2 (30 % below 10 million units of account, 10 % to 30 % from that amount,
alternative four-point interest subsidy), Art. 4(2) application deadline, Art. 4(3) expedited
procedure, Art. 5 entry into force.

Reg. 215/84: Art. 2 islands covered, Arts. 3(6) and 9 period, Art. 4(2) additional
operations, Art. 5 (rates of Reg. 2615/80 Art. 5 as amended by 214/84, plus Art. 5(2) rates and
5(3) no aggregation), Art. 6 (eligibility from the 12th month before entry into force; advances
of 2615/80 Art. 6(1)(c) as amended).

Reg. 219/84: Art. 2(2) Member States of the zones (with (g) Germany from 3636/85), Arts. 3(6)
and 8 period, Art. 5(1) rates, the degressive schemes, the feasibility-study cap of
ECU 120 000, the investment supplement up to 10 %, Art. 5(2) no aggregation, Art. 5(3) 20 % own
share of undertakings, Art. 6(1)(a) eligibility, Art. 6(1)(c) advances (60 % then 25 %).

## Arithmetic and assumptions

* Amounts are natural numbers of units of account or ECU; rates are whole percentages; shares
  are rounded down. "At least p % of x" is checked without division as `100 * a ≥ p * x`.
* A degressive aid lasting `n` years is a list of `n` years, each with its eligible expenditure
  and the rate applied. "Degressive" is read as non-increasing rates; "shall cover 70 % in the
  first year" as a first-year rate of exactly 70 %; "shall not exceed 55 % of the total
  expenditure over the three-year period" as aid over the period at most 55 % of expenditure
  over the period (computed on the rates, before rounding: `Σ e·r ≤ cap · Σ e`).
* Five-year programme periods: the 60th day following entry into force is the first day, and
  the period ends on the day before the same date five years later (the counting of Reg. (EEC,
  Euratom) No 1182/71 Art. 3(2)(c) for a period whose first day is given). The Art. 3(4)
  working-day extension is not applied: the duration is the span of an operation, not a time
  limit for an act. The 1984 programme ends on Friday 31 March 1989 and the German one on
  Monday 25 February 1991, both working days, so the point is moot.
* Reg. 215/84 Art. 6, "expenditure incurred as from the 12th month preceding the date of entry
  into force", is read as from 1 February 1983 (12 months before 1 February 1984).
* Reg. 215/84 refers to Reg. 2615/80 Arts. 4 to 6 without saying "as amended"; its recitals
  cite 2615/80 "as amended by Regulation (EEC) No 214/84" (adopted the same day, same OJ), so
  the amended version is used. The transitional rule added by 214/84 Art. 9 to 2615/80
  Art. 5(1)(d)(i) (Community-only investment aid for rural tourism until 16 October 1985) is
  not modelled.
* Investment aid (219/84 Art. 5(1)(c), 2615/80 Art. 5(1)(a)(ii) as amended): the Community
  bears 50 % of the public aid, plus the whole of an optional supplementary element of at most
  10 % of the investment cost ("borne by the Community for four years"). The four-year span of
  the supplement is noted, not modelled.
* Reg. 1506/76 Art. 2: the threshold applies to the investment, the rate to "the expenditure by
  the public authorities"; both are inputs. In the 10 % to 30 % band the rate is the
  Commission's choice (Art. 3: priority and contribution to recovery), an input here. The
  interest subsidy of "four points" is 4 percentage points a year on the loan principal; a loan
  rate below four points is reduced to zero (an assumption: the text does not say).
* Advances (219/84 Art. 6(1)(c)): the second advance of 25 % is due once "half this first
  tranche has been spent". The 214/84 wording for 2615/80 (applied to Greece) says "half of the
  first advance"; the two triggers differ and both are modelled.

Not modelled: the content of the special programmes and of their Annexes (lists of information),
the Fund Committee procedure, the annual reports, the Commission's approval decisions and
amounts, and the zones' sub-national lists of 219/84 Art. 2(2) (only the Member States).
-/

namespace EuLaw.Regional.HistoricMeasures

open EuLaw.Time

/-! ## Dates and status -/

/-- The reference date of the model. -/
def today : Date := ⟨2026, 12, 10⟩

/-- Reg. 1506/76 Art. 5: in force on the third day following publication (OJ L 168,
    28.6.1976). -/
def friuliEntryIntoForce : Date := ⟨1976, 7, 1⟩

/-- Reg. 1506/76 Art. 4(2): applications not later than 31 December 1976. -/
def friuliApplicationDeadline : Date := ⟨1976, 12, 31⟩

/-- Regs. 215/84 Art. 9 and 219/84 Art. 8: in force on the day following publication (OJ L 27,
    31.1.1984). -/
def entryIntoForce1984 : Date := ⟨1984, 2, 1⟩

/-- Reg. 3636/85 Art. 5: in force on the day following publication (OJ L 350, 27.12.1985). -/
def entryIntoForce3636 : Date := ⟨1985, 12, 28⟩

/-- Art. 3(6) of 215/84 and 219/84 (and Art. 3 of 3636/85): the programme starts on the 60th
    day following entry into force. -/
def programmeStart (eif : Date) : Date := eif.addDays 60

/-- Five years from the first day `start`: the last day is the day before the same date five
    years later. -/
def programmeLast (start : Date) : Date := Date.ofDays ((start.addMonths 60).toDays - 1)

/-- Whether a day falls in the five-year programme period of a measure in force from `eif`. -/
def inProgramme (eif d : Date) : Bool :=
  decide (programmeStart eif ≤ d) && decide (d ≤ programmeLast (programmeStart eif))

/-- Reg. 215/84 Art. 6: expenditure eligible from the 12th month preceding entry into force. -/
def greekEligibleFrom : Date := ⟨1983, 2, 1⟩

/-- Reg. 219/84 Art. 6(1)(a): expenditure eligible from entry into force; Reg. 3636/85 Art. 4:
    for the German programme, from the entry into force of 3636/85. -/
def textileEligibleFrom (german : Bool) : Date :=
  if german then entryIntoForce3636 else entryIntoForce1984

/-- Reg. 1787/84 Arts. 48 and 49: Reg. 724/75 (the Fund Regulation on which all three measures
    rest) repealed from 1 January 1985, subject to Art. 45 (budget resources for specific
    measures already instituted are kept). -/
def fundRegulation724Repealed : Date := ⟨1985, 1, 1⟩

/-- Reg. 4254/88 Arts. 14 and 15: Reg. 1787/84 repealed from the adoption of 4254/88,
    19 December 1988, subject to Art. 15 of Reg. 2052/88 (approved multiannual operations not
    affected). -/
def fundRegulation1787Repealed : Date := ⟨1988, 12, 19⟩

/-- The three measures (the German programme of 219/84 is a separate case). -/
inductive Measure where
  /-- Reg. 1506/76, Friuli earthquake. -/
  | friuli
  /-- Reg. 215/84, Greek islands. -/
  | greekIslands
  /-- Reg. 219/84, textile zones in BE, FR, IE, IT, UK, NL. -/
  | textile
  /-- Reg. 219/84 as amended by 3636/85, German textile zones. -/
  | textileGerman
  deriving DecidableEq, Repr

/-- The last day on which the act still had operative content: the application deadline for
    Friuli, the last day of the special programme otherwise. -/
def Measure.lastOperativeDay : Measure → Date
  | .friuli => friuliApplicationDeadline
  | .greekIslands | .textile => programmeLast (programmeStart entryIntoForce1984)
  | .textileGerman => programmeLast (programmeStart entryIntoForce3636)

/-- A measure is spent on day `d` once its last operative day has passed. -/
def Measure.spent (m : Measure) (d : Date) : Bool := decide (m.lastOperativeDay < d)

/-- Reg. 1506/76 Art. 4(2): an application is admissible from entry into force ("at any time")
    until 31 December 1976. -/
def friuliApplicationAdmissible (d : Date) : Bool :=
  decide (friuliEntryIntoForce ≤ d) && decide (d ≤ friuliApplicationDeadline)

/-! ## Reg. 1506/76: Friuli -/

/-- Art. 2: the threshold of 10 million units of account. -/
def friuliThreshold : Nat := 10000000

/-- Art. 2: whether a rate (in %) is allowed for an investment of the given amount: exactly
    30 % below the threshold, 10 % to 30 % from it. -/
def friuliRateAllowed (investment rate : Nat) : Bool :=
  if investment < friuliThreshold then rate == 30 else 10 ≤ rate && rate ≤ 30

/-- Art. 2: the Community contribution, a rate of the expenditure by the public authorities. -/
def friuliContribution (publicExpenditure rate : Nat) : Nat := publicExpenditure * rate / 100

/-- Art. 2, second sentence: the interest subsidy of four points, in basis points. -/
def friuliSubsidyBp : Nat := 400

/-- Art. 2: the yearly interest subsidy on a loan of the given principal (four points). -/
def friuliYearlySubsidy (principal : Nat) : Nat := principal * friuliSubsidyBp / 10000

/-- The loan rate (basis points) borne by the public authority after the subsidy. -/
def friuliSubsidisedRate (loanBp : Nat) : Nat := loanBp - friuliSubsidyBp

/-- Art. 4(3): by derogation from Art. 12 of Reg. 724/75, the Commission may decide without
    consulting the Fund Committee if it considers an expedited procedure called for; it must
    then inform the Committee. Returns whether the decision was regular. -/
def friuliDecisionRegular (expedited consulted informed : Bool) : Bool :=
  consulted || (expedited && informed)

/-! ## Degressive aids (219/84 Art. 5(1), 2615/80 Art. 5(1)) -/

/-- A degressive aid: number of years, first-year rate and (optional) cap on the period. -/
structure Degressive where
  years : Nat
  firstYearPct : Nat
  totalCapPct : Option Nat
  deriving DecidableEq, Repr

/-- Consultancy services: three years, 70 % in the first year, at most 55 % over the period. -/
def consultancyAid : Degressive := ⟨3, 70, some 55⟩
/-- Economic promotion: five years, 60 % in the first year, at most 50 % over the period. -/
def promotionAid : Degressive := ⟨5, 60, some 50⟩
/-- Common services and innovation information: same as consultancy. -/
def commonServicesAid : Degressive := ⟨3, 70, some 55⟩
/-- Transport services (215/84 Art. 5(2)(b), 2615/80 Art. 5(1)(d)(iv)): three years, 50 % in
    the first year, degressive, no cap on the period. -/
def transportServicesAid : Degressive := ⟨3, 50, none⟩

/-- Rates never increase from one year to the next. -/
def nonIncreasing : List Nat → Bool
  | a :: b :: t => decide (b ≤ a) && nonIncreasing (b :: t)
  | _ => true

/-- A plan is a list of years, each `(expenditure, rate in %)`. -/
abbrev Plan := List (Nat × Nat)

/-- Expenditure over the plan. -/
def Plan.expenditure (p : Plan) : Nat := (p.map (·.1)).foldr (· + ·) 0

/-- Aid over the plan, times 100 (no rounding). -/
def Plan.aid100 (p : Plan) : Nat := (p.map (fun x => x.1 * x.2)).foldr (· + ·) 0

/-- Whether a plan complies with a degressive scheme. -/
def Degressive.ok (s : Degressive) (p : Plan) : Bool :=
  p.length == s.years &&
  (match p with
    | [] => false
    | x :: _ => x.2 == s.firstYearPct) &&
  nonIncreasing (p.map (·.2)) &&
  (match s.totalCapPct with
    | none => true
    | some c => decide (p.aid100 ≤ c * p.expenditure))

/-! ## Reg. 219/84: textile and clothing zones -/

/-- Art. 2(2): the Member States in which zones are listed; (g) Germany added by 3636/85. -/
inductive TextileState where
  | belgium | france | ireland | italy | unitedKingdom | netherlands | germany
  deriving DecidableEq, Repr

/-- The programme start for the zones of a Member State. -/
def TextileState.entryIntoForce : TextileState → Date
  | .germany => entryIntoForce3636
  | _ => entryIntoForce1984

/-- Art. 5(1)(a) to (i): the operations of Art. 4 and their contribution rules. -/
inductive TextileOp where
  /-- (a) reclamation and conversion of run-down areas (Art. 4(1)). -/
  | reclamation
  /-- (b) sectoral analyses (Art. 4(2)). -/
  | sectoralAnalysis
  /-- (c) investment aid to SMUs (Art. 4(3)). -/
  | investment
  /-- (d) consultancy services (Art. 4(4)). -/
  | consultancy
  /-- (e) economic promotion (Art. 4(4)). -/
  | promotion
  /-- (f) common services (Art. 4(5)). -/
  | commonServices
  /-- (g) information on innovation (Art. 4(6)(a)). -/
  | innovationInfo
  /-- (h) feasibility studies for innovation (Art. 4(6)(b)). -/
  | feasibility
  /-- (i) risk-capital evaluation studies (Art. 4(7)). -/
  | riskCapital
  deriving DecidableEq, Repr

/-- All the operations. -/
def TextileOp.all : List TextileOp :=
  [.reclamation, .sectoralAnalysis, .investment, .consultancy, .promotion, .commonServices,
   .innovationInfo, .feasibility, .riskCapital]

/-- Art. 5(1): the Community rate, in % (the first-year rate for degressive aids). -/
def TextileOp.rate : TextileOp → Nat
  | .reclamation => 50
  | .sectoralAnalysis => 70
  | .investment => 50
  | .consultancy => 70
  | .promotion => 60
  | .commonServices => 70
  | .innovationInfo => 70
  | .feasibility => 70
  | .riskCapital => 70

/-- Art. 5(1): the degressive scheme, if any. -/
def TextileOp.degressive : TextileOp → Option Degressive
  | .consultancy => some consultancyAid
  | .promotion => some promotionAid
  | .commonServices | .innovationInfo => some commonServicesAid
  | _ => none

/-- Art. 5(2): aggregation of quota and non-quota aid excluded for (a) and (c). -/
def TextileOp.noAggregation : TextileOp → Bool
  | .reclamation | .investment => true
  | _ => false

/-- Art. 5(3): the 20 % own share of undertakings applies to (d), (f) and, where it directly
    benefits undertakings, (h). -/
def TextileOp.ownShareApplies (op : TextileOp) (directToUndertakings : Bool) : Bool :=
  match op with
  | .consultancy | .commonServices => true
  | .feasibility => directToUndertakings
  | _ => false

/-- Art. 5(1)(h): the cap per feasibility study, ECU 120 000. -/
def feasibilityCap : Nat := 120000

/-- Art. 5(1)(h): 70 % of the cost of a feasibility study, at most ECU 120 000. -/
def feasibilityAid (cost : Nat) : Nat := min (cost * 70 / 100) feasibilityCap

/-- Art. 5(1)(c): whether a supplementary element is within 10 % of the investment cost. -/
def supplementOk (supplement cost : Nat) : Bool := decide (supplement * 10 ≤ cost)

/-- Art. 5(1)(c): Community share of investment aid: 50 % of the public aid plus the whole
    supplementary element. -/
def investmentContribution (publicAid supplement : Nat) : Nat := publicAid / 2 + supplement

/-- Art. 5(3): public aid may not reduce the undertakings' share below 20 % of total
    expenditure: `public ≤ 80 % of total`. -/
def ownShareOk (total publicAid : Nat) : Bool := decide (5 * publicAid ≤ 4 * total)

/-- Art. 6(1)(c): cumulative advances on an annual tranche: 60 % from the start of operations,
    a further 25 % once half the tranche has been spent (219/84 wording); the balance only on
    certification of completion. -/
def advances219 (tranche spent : Nat) : Nat :=
  if 2 * spent ≥ tranche then tranche * 85 / 100 else tranche * 60 / 100

/-- 2615/80 Art. 6(1)(c) as amended by 214/84 (applied to Greece by 215/84 Art. 6): the second
    advance once half of the first advance (60 % of the tranche) has been spent. -/
def advances2615 (tranche spent : Nat) : Nat :=
  if 2 * spent ≥ tranche * 60 / 100 then tranche * 85 / 100 else tranche * 60 / 100

/-! ## Reg. 215/84: Greek islands -/

/-- Art. 2: the islands named in the exclusions; every other Greek island is `other`. -/
inductive Island where
  | salamina | aiyina | idhra | spetses | other
  deriving DecidableEq, Repr

/-- Art. 2: whether an island is covered for a kind of aid: all Greek islands except Salamína,
    and except Aíyina, Ídhra and Spétses for aid for industrial investment. -/
def islandCovered (i : Island) (industrialInvestment : Bool) : Bool :=
  match i with
  | .salamina => false
  | .aiyina | .idhra | .spetses => !industrialInvestment
  | .other => true

/-- Operations of 215/84: those of 2615/80 Art. 4 (as amended by 214/84), applied by Art. 4(1),
    and the additional ones of Art. 4(2). -/
inductive GreekOp where
  /-- 2615/80 Art. 5(1)(a)(i): sectoral analyses, 70 % of total expenditure. -/
  | sectoralAnalysis
  /-- 2615/80 Art. 5(1)(a)(ii): investment, 50 % of public aid plus supplement up to 10 %. -/
  | investment
  /-- 2615/80 Art. 5(1)(a)(iii): consultancy, degressive 70/55 over three years. -/
  | consultancy
  /-- 2615/80 Art. 5(1)(a)(iv): economic promotion, degressive 60/50 over five years. -/
  | promotion
  /-- 2615/80 Art. 5(1)(a)(v): common services, degressive 70/55. -/
  | commonServices
  /-- 2615/80 Art. 5(1)(a)(vi): communications infrastructure, 50 % of public expenditure. -/
  | smuInfrastructure
  /-- 2615/80 Art. 5(1)(a)(vii): information seminars, 70 % of organisation costs. -/
  | seminars
  /-- 2615/80 Art. 5(1)(a)(viii): risk-capital evaluation studies, 70 %. -/
  | riskCapital
  /-- 2615/80 Art. 5(1)(b)(i): information on innovation, degressive 70/55. -/
  | innovationInfo
  /-- 2615/80 Art. 5(1)(b)(ii): feasibility studies, 70 %, at most ECU 120 000. -/
  | feasibility
  /-- 2615/80 Art. 5(1)(c)(ii): craft industries, 70 % of public expenditure. -/
  | craft
  /-- 2615/80 Art. 5(1)(d)(i): rural tourism accommodation, 50 % of public aid (at most 30 % of
      the investment unless linked to agricultural activity). -/
  | tourismAccommodation
  /-- 2615/80 Art. 5(1)(d)(ii): tourism promotion bodies, degressive 70/55. -/
  | tourismPromotion
  /-- 2615/80 Art. 5(1)(d)(iii): tourism facilities and infrastructure, 50 %. -/
  | tourismFacilities
  /-- 2615/80 Art. 5(1)(d)(iv): tourist transport undertakings, 50 % first year, degressive. -/
  | tourismTransport
  /-- 215/84 Art. 5(2)(a): transport infrastructure for small or remote islands, 50 %. -/
  | transportInfrastructure
  /-- 215/84 Art. 5(2)(b): shipping lines or airlines, 50 % first year, three years degressive. -/
  | transportServices
  /-- 215/84 Art. 5(2)(c): water analysis and waste treatment plant, 50 %. -/
  | waterWaste
  /-- 215/84 Art. 5(2)(d): sea-water desalination plant, 50 %. -/
  | desalination
  deriving DecidableEq, Repr

/-- All the Greek operations. -/
def GreekOp.all : List GreekOp :=
  [.sectoralAnalysis, .investment, .consultancy, .promotion, .commonServices, .smuInfrastructure,
   .seminars, .riskCapital, .innovationInfo, .feasibility, .craft, .tourismAccommodation,
   .tourismPromotion, .tourismFacilities, .tourismTransport, .transportInfrastructure,
   .transportServices, .waterWaste, .desalination]

/-- The Community rate in % (first-year rate for degressive aids). -/
def GreekOp.rate : GreekOp → Nat
  | .sectoralAnalysis | .consultancy | .commonServices | .seminars | .riskCapital
  | .innovationInfo | .feasibility | .craft | .tourismPromotion => 70
  | .promotion => 60
  | _ => 50

/-- The degressive scheme, if any. -/
def GreekOp.degressive : GreekOp → Option Degressive
  | .consultancy | .commonServices | .innovationInfo | .tourismPromotion => some consultancyAid
  | .promotion => some promotionAid
  | .tourismTransport | .transportServices => some transportServicesAid
  | _ => none

/-- 2615/80 Art. 5(2) and 215/84 Art. 5(3): no aggregation of quota and non-quota aid for
    investment, SMU infrastructure, tourism accommodation and facilities, and for the
    215/84 transport infrastructure, water and waste, and desalination operations. -/
def GreekOp.noAggregation : GreekOp → Bool
  | .investment | .smuInfrastructure | .tourismAccommodation | .tourismFacilities
  | .transportInfrastructure | .waterWaste | .desalination => true
  | _ => false

/-- Whether an operation is one of the 215/84 Art. 4(2) additions (not in 2615/80). -/
def GreekOp.specificToGreece : GreekOp → Bool
  | .transportInfrastructure | .transportServices | .waterWaste | .desalination => true
  | _ => false

/-- 2615/80 Art. 5(1)(d)(i): Community share of aid to rural tourism accommodation: 50 % of
    the public aid, and, where the investment is not linked to agricultural activity, at most
    30 % of the investment cost. -/
def tourismAccommodationAid (publicAid cost : Nat) (agricultural : Bool) : Nat :=
  if agricultural then publicAid / 2 else min (publicAid / 2) (cost * 30 / 100)

/-! ## Theorems: the measures are spent -/

/-- The 1984 programmes (215/84 and 219/84) ran from 1 April 1984 to 31 March 1989. -/
theorem programme1984_dates :
    programmeStart entryIntoForce1984 = ⟨1984, 4, 1⟩ ∧
    programmeLast (programmeStart entryIntoForce1984) = ⟨1989, 3, 31⟩ := by decide

/-- The German textile programme (3636/85) ran from 26 February 1986 to 25 February 1991. -/
theorem programmeGerman_dates :
    programmeStart entryIntoForce3636 = ⟨1986, 2, 26⟩ ∧
    programmeLast (programmeStart entryIntoForce3636) = ⟨1991, 2, 25⟩ := by decide

/-- Every measure is spent on 10 December 2026. -/
theorem all_spent_today (m : Measure) : m.spent today = true := by
  cases m <;> decide

/-- A spent measure stays spent: from 10 December 2026 on, no day is in either programme
    period. -/
theorem not_inProgramme_after_today (d : Date) (h : today ≤ d) :
    inProgramme entryIntoForce1984 d = false ∧ inProgramme entryIntoForce3636 d = false := by
  have h1 : (programmeLast (programmeStart entryIntoForce1984)).toDays < today.toDays := by
    decide
  have h2 : (programmeLast (programmeStart entryIntoForce3636)).toDays < today.toDays := by
    decide
  have h' : today.toDays ≤ d.toDays := h
  simp only [inProgramme, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact ⟨Or.inr (fun h3 => by
          have : d.toDays ≤ _ := h3
          omega),
         Or.inr (fun h3 => by
          have : d.toDays ≤ _ := h3
          omega)⟩

/-- Reg. 1506/76 Art. 4(2): no application is admissible from 1 January 1977 on, in
    particular none today. -/
theorem friuli_closed (d : Date) (h : (⟨1977, 1, 1⟩ : Date) ≤ d) :
    friuliApplicationAdmissible d = false := by
  have h' : (⟨1977, 1, 1⟩ : Date).toDays ≤ d.toDays := h
  have h1 : friuliApplicationDeadline.toDays < (⟨1977, 1, 1⟩ : Date).toDays := by decide
  simp only [friuliApplicationAdmissible, Bool.and_eq_false_iff, decide_eq_false_iff_not]
  exact Or.inr (fun h3 => by
    have : d.toDays ≤ _ := h3
    omega)

/-- The 1984 programmes ended after the 1988 reform had repealed their legal basis: they rest on
    the transitional rules (Reg. 1787/84 Art. 45, Reg. 2052/88 Art. 15(1)). The German one ended
    more than two years after the repeal of Reg. 1787/84. -/
theorem programmes_outlived_legal_basis :
    fundRegulation724Repealed < programmeLast (programmeStart entryIntoForce1984) ∧
    fundRegulation1787Repealed < programmeLast (programmeStart entryIntoForce1984) ∧
    fundRegulation1787Repealed.addMonths 24 < programmeLast (programmeStart entryIntoForce3636) := by
  decide

/-- The Friuli application window closed before Reg. 724/75, applied to it by analogy, was
    repealed. -/
theorem friuli_closed_before_repeal : friuliApplicationDeadline < fundRegulation724Repealed := by
  decide

/-- Reg. 215/84 made expenditure retroactively eligible for exactly one year before entry into
    force (12 months, 365 days since 1983 is not a leap year); 219/84 did not. -/
theorem greek_retroactive_year :
    entryIntoForce1984.toDays - greekEligibleFrom.toDays = 365 ∧
    textileEligibleFrom false = entryIntoForce1984 := by decide

/-! ## Theorems: Reg. 1506/76 rates -/

/-- Art. 2: the Friuli rate never exceeds 30 %. -/
theorem friuliRate_le (inv r : Nat) (h : friuliRateAllowed inv r = true) : r ≤ 30 := by
  unfold friuliRateAllowed at h
  split at h
  · have := beq_iff_eq.mp h; omega
  · simp at h; omega

/-- Art. 2: below 10 million units of account the rate is exactly 30 %. -/
theorem friuliRate_small (inv r : Nat) (hi : inv < friuliThreshold) :
    friuliRateAllowed inv r = true ↔ r = 30 := by
  simp [friuliRateAllowed, hi]

/-- Art. 2: the contribution is monotone in public expenditure at a given rate. -/
theorem friuliContribution_mono (r : Nat) {a b : Nat} (h : a ≤ b) :
    friuliContribution a r ≤ friuliContribution b r :=
  Nat.div_le_div_right (Nat.mul_le_mul_right r h)

/-- Counterexample to monotonicity in the investment: the minimum guaranteed contribution drops
    at the threshold. A project of 9 999 999 units gets 30 % (2 999 999), one of 10 000 000 may
    get only 10 % (1 000 000). -/
theorem friuli_not_monotone :
    friuliRateAllowed 9999999 30 = true ∧ friuliRateAllowed 10000000 10 = true ∧
    friuliContribution 10000000 10 < friuliContribution 9999999 30 := by decide

/-- Art. 4(3): a decision taken without consulting the Fund Committee is regular only under the
    expedited procedure and with the Committee informed. -/
theorem friuli_unconsulted (e i : Bool) (h : friuliDecisionRegular e false i = true) :
    e = true ∧ i = true := by
  cases e <;> cases i <;> simp_all [friuliDecisionRegular]

/-! ## Theorems: degressive aids -/

/-- A flat 70 % for three years of equal expenditure breaches the 55 % cap on the period. -/
theorem flat70_not_ok (e : Nat) (he : 0 < e) :
    consultancyAid.ok [(e, 70), (e, 70), (e, 70)] = false := by
  simp [Degressive.ok, consultancyAid, nonIncreasing, Plan.aid100, Plan.expenditure]
  omega

/-- With equal yearly expenditure, a compliant 70/55 aid leaves at most 95 points for years two
    and three together (so the average after the first year is at most 47,5 %). -/
theorem consultancy_later_years (e r2 r3 : Nat) (he : 0 < e)
    (h : consultancyAid.ok [(e, 70), (e, r2), (e, r3)] = true) : r2 + r3 ≤ 95 := by
  simp [Degressive.ok, consultancyAid, nonIncreasing, Plan.aid100, Plan.expenditure] at h
  have h4 := h.2
  have : (r2 + r3) * e ≤ 95 * e := by
    rw [Nat.add_mul, Nat.mul_comm r2 e, Nat.mul_comm r3 e]
    omega
  exact Nat.le_of_mul_le_mul_right this he

/-- A compliant degressive plan starts at the first-year rate and never rises above it. -/
theorem degressive_first (s : Degressive) (x : Nat × Nat) (p : Plan)
    (h : s.ok (x :: p) = true) : x.2 = s.firstYearPct := by
  simp only [Degressive.ok, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.2

/-- Every rate of 219/84 is between 50 % and 70 %, so the Fund never pays the whole cost. -/
theorem textile_rates_bounded : TextileOp.all.all (fun op => 50 ≤ op.rate && op.rate ≤ 70) := by
  decide

/-- Every rate of 215/84 (inherited or specific) is between 50 % and 70 %. -/
theorem greek_rates_bounded : GreekOp.all.all (fun op => 50 ≤ op.rate && op.rate ≤ 70) := by
  decide

/-- The four Greek-specific operations of 215/84 Art. 5(2) are all at 50 %. -/
theorem greek_specific_50 :
    GreekOp.all.all (fun op => !op.specificToGreece || op.rate == 50) := by decide

/-! ## Theorems: caps and own share -/

/-- Art. 5(1)(h): a feasibility study never gets more than ECU 120 000. -/
theorem feasibilityAid_le_cap (c : Nat) : feasibilityAid c ≤ feasibilityCap := Nat.min_le_right _ _

/-- Art. 5(1)(h): the cap bites from a study cost of ECU 171 429. -/
theorem feasibility_cap_threshold :
    feasibilityAid 171428 < feasibilityCap ∧ feasibilityAid 171429 = feasibilityCap := by decide

/-- Art. 5(3): Fund aid at 70 % alone always leaves undertakings at least 20 %. -/
theorem seventy_leaves_own_share (t : Nat) : ownShareOk t (t * 70 / 100) = true := by
  simp only [ownShareOk, decide_eq_true_eq]
  omega

/-- Art. 5(3) bites when national aid is stacked: 70 % from the Fund plus 15 % national aid
    leaves undertakings 15 %, below the floor. -/
theorem stacked_aid_breaches : ownShareOk 100000 (70000 + 15000) = false := by decide

/-- Art. 5(1)(c): with a supplement within 10 % of the cost, the Community share of investment
    aid is at most half the public aid plus a tenth of the cost. -/
theorem investmentContribution_le (pa s c : Nat) (h : supplementOk s c = true) :
    investmentContribution pa s ≤ pa / 2 + c / 10 := by
  simp only [supplementOk, decide_eq_true_eq] at h
  simp only [investmentContribution]
  omega

/-- Art. 6(1)(c): advances on a tranche never exceed 85 % of it before the balance. -/
theorem advances219_le (t s : Nat) : advances219 t s ≤ t * 85 / 100 := by
  unfold advances219
  split
  · exact Nat.le_refl _
  · exact Nat.div_le_div_right (Nat.mul_le_mul_left t (by decide))

/-- The two triggers differ: having spent 40 % of a tranche releases the second advance under
    the 2615/80 wording (half of the 60 % advance) but not under the 219/84 wording (half of the
    tranche). -/
theorem advance_triggers_differ :
    advances2615 1000000 400000 = 850000 ∧ advances219 1000000 400000 = 600000 := by decide

/-- 2615/80 Art. 5(1)(d)(i): outside agriculture, aid to tourism accommodation is at most 30 %
    of the investment. -/
theorem tourismAccommodation_cap (pa c : Nat) :
    tourismAccommodationAid pa c false ≤ c * 30 / 100 := by
  simp only [tourismAccommodationAid]
  exact Nat.min_le_right _ _

/-- Reg. 215/84 Art. 2: Salamína is never covered; Aíyina, Ídhra and Spétses are covered except
    for industrial investment aid. -/
theorem islands_exclusions :
    (∀ b, islandCovered .salamina b = false) ∧
    islandCovered .idhra true = false ∧ islandCovered .idhra false = true := by
  refine ⟨fun b => ?_, rfl, rfl⟩
  rfl

/-! ## Reg. 1506/76 Arts. 1 and 3: budget limit and Commission decision -/

/-- Art. 1: the Community participates "within the limit of the Budget appropriations for this
    purpose": the contributions decided must not exceed the appropriations. -/
def friuliWithinAppropriations (appropriations : Nat) (contributions : List Nat) : Bool :=
  decide (contributions.foldl (· + ·) 0 ≤ appropriations)

/-- Art. 1: the purpose of an aided investment: reconstruction and improvement of economic and
    social infrastructures in Friuli/Venezia Giulia made necessary by the May 1976 earthquake. -/
structure FriuliProject where
  inRegion : Bool
  infrastructure : Bool
  neededBecauseOfEarthquake : Bool
  /-- Art. 3: priority score of the investment (higher is more urgent). -/
  priority : Nat
  /-- Art. 3: contribution towards expediting the economic recovery of the region. -/
  recoveryContribution : Nat
  deriving DecidableEq, Repr

def FriuliProject.eligible (p : FriuliProject) : Bool :=
  p.inRegion && p.infrastructure && p.neededBecauseOfEarthquake

/-- Art. 3: the Commission decides, having regard to the priority of the investment and its
    contribution to the recovery; the model ranks eligible projects by those two criteria, in
    that order. The weighing itself is the Commission's discretion; the ranking only fixes that
    no other criterion enters. -/
def FriuliProject.before (p q : FriuliProject) : Bool :=
  q.priority < p.priority ||
    (p.priority == q.priority && q.recoveryContribution < p.recoveryContribution)

/-- Art. 1: a project outside the region is never eligible. -/
theorem friuli_outside_region (p : FriuliProject) (h : p.inRegion = false) :
    p.eligible = false := by
  simp [FriuliProject.eligible, h]

/-- Art. 1: the empty programme respects any budget. -/
theorem friuli_nothing_within (a : Nat) : friuliWithinAppropriations a [] = true := by
  simp [friuliWithinAppropriations]

end EuLaw.Regional.HistoricMeasures
