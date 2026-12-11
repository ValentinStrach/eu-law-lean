import EuLawLean.Food.GeneralFoodLaw
import EuLawLean.Time.Calendar

/-!
# Salmonella and zoonoses control, Regulation (EC) No 2160/2003

Regulation (EC) No 2160/2003 of the European Parliament and of the Council of 17 November 2003
on the control of salmonella and other specified food-borne zoonotic agents (OJ L 325,
12.12.2003, p. 1), ELI <http://data.europa.eu/eli/reg/2003/2160/oj>.

Version used: consolidated version 02003R2160-20210421, retrieved from CELLAR. CELLAR records
nine amending acts, all earlier than that version: Regulations 1003/2005 (Annex I, column 4 for
breeding flocks of Gallus gallus), 1791/2006, 1237/2007 (Annex II, Part D replaced), 213/2009
(Annex II, Part C), 596/2009 (regulatory procedure with scrutiny), 517/2011, 1086/2011 (Annex
II, Part E, point 1 replaced), 517/2013 (Croatia) and 2016/429. Read in this run, besides the
consolidated text: the original text (OJ L 325, 12.12.2003), Regulation 1237/2007 (Art. 4,
dates of application of the new Part D) and Regulation 1086/2011 (Art. 3, application from
1 December 2011, and Row 1.28 of Annex I, Chapter 1, to Regulation 2073/2005 as inserted by
it). CELLAR lists Regulation (EU) 2016/429 as amending; the consolidated version used (dated
21 April 2021) postdates it and keeps all 18 articles. Pending proposals were not checked
against their text; none is modelled.

Checked figures and rules:
* Art. 1(2), (3), (4): scope; primary production for private domestic use and direct supply of
  small quantities by the producer to the final consumer or local retail are excluded (the
  latter is left to national rules).
* Art. 2(3)(a), (b): herd and flock; housed poultry sharing the same airspace are one flock.
* Art. 3(1): with more than one competent authority, a contact point is notified.
* Art. 4(1), (2): Community targets for the Annex I zoonoses in the Annex I populations; content
  (a) maximum percentage remaining positive and/or minimum percentage of reduction, (b) time
  limit, (c) epidemiological unit, (d) testing scheme. Art. 4(3): targets set before the column
  4 dates. Art. 4(4) and Art. 15: cost-benefit analysis, consultation of Member States and of
  EFSA. Art. 4(5): transitional period of three years from the column 5 date; for breeding
  flocks of Gallus gallus the five most frequent serotypes, for laying hens, broilers and
  turkeys Salmonella Enteritidis and Typhimurium.
* Art. 5(1) to (4), (7): national control programmes for each Annex I zoonosis, continuous, at
  least three consecutive years, the four contents of Art. 5(3), the three stages of Art. 5(4);
  submission within six months of the target, or on accession for Bulgaria, Romania and Croatia
  when that date has passed.
* Art. 6(1): the Commission has two months to request information, the Member State two months
  to reply, the Commission two months from the reply or, without a request, six months from
  submission. Art. 6(2): consideration for approval once conformity is established or at the
  Member State's request.
* Art. 7(2), (3): operator programmes form part of the national programme only once approved,
  separately for each Member State, and only if they comply with Annex II and the national
  objectives.
* Art. 8(2): the rules of Art. 8(1)(a) to (c) do not cover methods using substances or
  techniques covered by Union law on animal nutrition, food additives or veterinary medicinal
  products.
* Art. 9(1): from the column 5 date, flocks and herds of origin are tested before dispatch of
  live animals or hatching eggs; date and result in the health certificate. Art. 9(2), (3):
  destination criteria by authorisation; Finland and Sweden keep their special measures.
* Art. 10(1), (2), (4), (6): third-country listing needs an approved equivalent programme from
  the column 5 date; alternative guarantees no more favourable than intra-Community trade;
  testing before dispatch; products need equivalent guarantees. Art. 10(3): time periods.
* Art. 12(1) to (3): laboratories designated, EN/ISO quality assurance within 24 months of
  entry into force or of the addition of an agent;
  reference methods or validated equivalent alternatives.
* Art. 14(2): the period of Art. 5(6) of Decision 1999/468/EC is three months.
* Art. 16(1): report on financial arrangements within three years of entry into force.
* Art. 18: entry into force on publication (12 December 2003), application six months later
  (12 June 2004).
* Annex I: the six rows (all salmonella serotypes with public health significance; breeding
  flocks of Gallus gallus, laying hens, broilers, turkeys, herds of slaughter pigs, breeding
  herds of pigs; stage; targets 18, 24, 36, 48, 48 and 60 months after entry into force;
  testing 18 months later).
* Annex II, Part B: minimum sampling phases; every second week (breeding flocks) and every 15
  weeks (laying hens) during laying; broiler and turkey results known before slaughter; no
  immunological testing of vaccinated animals unless the vaccine does not interfere.
* Annex II, Part C: breeding flocks of Gallus gallus and breeding turkeys with S. Enteritidis or
  S. Typhimurium (including monophasic 1,4,[5],12:i:-, point 6): non-incubated eggs destroyed or
  treated, all birds slaughtered or destroyed, hatching eggs destroyed or treated.
* Annex II, Part D (as replaced by Regulation 1237/2007, applying from 1 November 2007 to flocks
  identified as the source of a food-borne outbreak and from 1 January 2009 at the latest to all
  others): table eggs only from commercial flocks under a national programme and not under
  official restriction; eggs from flocks of unknown status, suspected, infected with a target
  serotype or an outbreak source only treated, as Class B eggs, marked, kept out of packaging
  centres unless the authority is satisfied; lifting of restrictions after a negative
  confirmation (seven samples with 25 gram sub-samples, 300 birds, or 4 000 eggs in pools of at
  most 40) and verification that no antimicrobials were used.
* Annex II, Part E: original point 1, from 84 months after entry into force (12 December 2010),
  "Salmonella: absence in 25 grams"; point 1 as replaced by Regulation 1086/2011, from
  1 December 2011, Row 1.28 of Regulation 2073/2005 (S. Typhimurium including monophasic,
  S. Enteritidis; n = 5, c = 0; absence in 25 g; products placed on the market during their
  shelf-life). Point 3: meat for industrial heat treatment or another salmonella-eliminating
  treatment is exempt.

Case law (operative parts read on CELLAR):
* C-443/13 Reindl (13 November 2014): fresh poultry meat from Annex I populations must meet Row
  1.28 at all stages of distribution, including retail; national penalties on a distributor are
  not precluded, subject to proportionality (Art. 17(2) of Regulation 178/2002). Here:
  `meatCompliantAt` and `reindl_all_stages`.
* C-591/22 L. VOF (19 October 2023) interprets Regulation 200/2010 (an implementing act on
  breeding flocks), not this Regulation; not modelled.

Assumptions:
* Annex I, column 4 footnote: the dates may be postponed when prevalence data are missing; the
  postponement is an input in months (default zero).
* Art. 6(1): the Member State receives the Commission's request on the day it is made.
* Art. 9(1), 10(1): "at the latest" is read as the date from which testing is required; earlier
  national application is not modelled.
* Annex II, Part C, point 2: with an approved method the authority may require measures on the
  analysis alone; in every case a confirmation by the authority triggers them.
* Annex II, Part D: the target serotypes for laying hens are an input (the tests use
  S. Enteritidis and S. Typhimurium, Art. 4(5)). The original Part D, point 2 (any infection)
  is read as applying from the date of application of the Regulation; its point 1 (72 months,
  12 December 2009) never applied, being replaced from 1 January 2009 (`originalD1_never`).
* Annex II, Part D, point 4: counts are minima (at least seven samples, 300 birds, 4 000 eggs);
  sub-samples weigh 25 grams.
* Annex II, Part E: the original criterion is read as no Salmonella of any serotype in any
  25 gram test portion examined (at least one); Row 1.28 needs exactly n = 5 units of at least
  25 g, none positive. Treatment ("treated in a manner that guarantees destruction") is an
  input, not necessarily heat treatment.
-/

namespace EuLaw.Food.Zoonoses

open EuLaw.Time

/-! ## Art. 18: dates -/

/-- Art. 18, first paragraph: entry into force on the day of publication in OJ L 325 of
    12 December 2003. -/
def entryIntoForce : Date := ⟨2003, 12, 12⟩

/-- Art. 18, second paragraph: the Regulation applies six months after its entry into force. -/
def application : Date := entryIntoForce.addMonths 6

/-- Art. 18: the date of application is 12 June 2004. -/
theorem application_eq : application = ⟨2004, 6, 12⟩ := rfl

/-! ## Art. 1 and 2: scope and definitions -/

/-- Art. 1(3): kinds of primary production. -/
inductive PrimaryProduction where
  /-- Ordinary (commercial) primary production. -/
  | commercial
  /-- Art. 1(3)(a): for private domestic use. -/
  | privateDomestic
  /-- Art. 1(3)(b): direct supply of small quantities to the final consumer or local retail. -/
  | directSupplySmall
  deriving DecidableEq, Repr

/-- Art. 1(3): the Regulation does not apply to primary production for private domestic use or
    to direct supply of small quantities. -/
def inScope : PrimaryProduction → Bool
  | .commercial => true
  | _ => false

/-- Art. 1(4): direct supply of small quantities is governed by national rules. -/
def nationalRulesRequired : PrimaryProduction → Bool
  | .directSupplySmall => true
  | _ => false

/-- Art. 1(3), (4): an activity left to national rules is outside the Regulation. -/
theorem national_rules_out_of_scope (p : PrimaryProduction) (h : nationalRulesRequired p = true) :
    inScope p = false := by
  cases p <;> simp_all [nationalRulesRequired, inScope]

/-- Art. 2(3)(b): a group of poultry, as relevant to the flock definition. -/
structure PoultryGroup where
  /-- The premises or enclosure. -/
  premises : Nat
  /-- The health status (an identifier). -/
  healthStatus : Nat
  /-- Housed poultry. -/
  housed : Bool
  /-- The airspace (house) for housed poultry. -/
  airspace : Nat
  deriving DecidableEq, Repr

/-- Art. 2(3)(b): two groups belong to the same flock if they are kept on the same premises with
    the same health status, or if they are housed poultry sharing the same airspace. -/
def sameFlock (a b : PoultryGroup) : Bool :=
  (a.premises == b.premises && a.healthStatus == b.healthStatus) ||
  (a.housed && b.housed && a.premises == b.premises && a.airspace == b.airspace)

/-- Art. 3(1)(a): a contact point is notified when more than one competent authority is
    designated. -/
def contactPointNeeded (authorities : Nat) : Bool := authorities > 1

/-! ## Annex I: zoonoses and animal populations -/

/-- Annex I, column 1: the zoonosis (the only row content in force). -/
inductive Zoonosis where
  /-- All salmonella serotypes with public health significance. -/
  | salmonellaPublicHealth
  deriving DecidableEq, Repr

/-- Annex I, column 2: the animal populations. -/
inductive Population where
  | breedingGallus | layingHens | broilers | turkeys | slaughterPigs | breedingPigs
  deriving DecidableEq, Repr

/-- Annex I, column 3: the stage of the food chain. -/
inductive ChainStage where
  | primaryProduction | slaughter
  deriving DecidableEq, Repr

/-- Annex I: poultry populations (the first four rows). -/
def Population.isPoultry : Population → Bool
  | .breedingGallus | .layingHens | .broilers | .turkeys => true
  | _ => false

/-- Annex I, column 3. -/
def Population.stage : Population → ChainStage
  | .slaughterPigs => .slaughter
  | _ => .primaryProduction

/-- Annex I, column 4: months after entry into force by which the target must be established
    (18 for breeding flocks of Gallus gallus, as amended by Regulation 1003/2005). -/
def Population.targetMonths : Population → Nat
  | .breedingGallus => 18
  | .layingHens => 24
  | .broilers => 36
  | .turkeys => 48
  | .slaughterPigs => 48
  | .breedingPigs => 60

/-- Annex I, column 5: testing applies 18 months after the column 4 date, for every row. -/
def testingLagMonths : Nat := 18

/-- Annex I, one row of the table. -/
structure AnnexIRow where
  /-- Column 1. -/
  zoonosis : Zoonosis
  /-- Column 2. -/
  population : Population
  /-- Column 3. -/
  stage : ChainStage
  /-- Column 4, months after entry into force. -/
  targetMonths : Nat
  /-- Column 5, months after the column 4 date. -/
  testingMonthsAfter : Nat
  deriving DecidableEq, Repr

/-- Annex I: the table as transcribed. -/
def annexI : List AnnexIRow :=
  [⟨.salmonellaPublicHealth, .breedingGallus, .primaryProduction, 18, 18⟩,
   ⟨.salmonellaPublicHealth, .layingHens, .primaryProduction, 24, 18⟩,
   ⟨.salmonellaPublicHealth, .broilers, .primaryProduction, 36, 18⟩,
   ⟨.salmonellaPublicHealth, .turkeys, .primaryProduction, 48, 18⟩,
   ⟨.salmonellaPublicHealth, .slaughterPigs, .slaughter, 48, 18⟩,
   ⟨.salmonellaPublicHealth, .breedingPigs, .primaryProduction, 60, 18⟩]

/-- Annex I: the table agrees with the per-population functions. -/
theorem annexI_consistent :
    annexI.all (fun r => r.stage == r.population.stage &&
      r.targetMonths == r.population.targetMonths && r.testingMonthsAfter == testingLagMonths)
      = true := by decide

/-- Annex I: six rows, all for salmonella serotypes with public health significance. -/
theorem annexI_salmonella :
    annexI.length = 6 ∧ annexI.all (fun r => r.zoonosis == .salmonellaPublicHealth) = true := by
  decide

/-- Annex I, column 4 (with its footnote): date by which the target must be established,
    postponed by `postponement` months if comparable prevalence data were missing. -/
def targetDate (p : Population) (postponement : Nat := 0) : Date :=
  entryIntoForce.addMonths (p.targetMonths + postponement)

/-- Annex I, column 5: date from which testing must take place. -/
def testingDate (p : Population) (postponement : Nat := 0) : Date :=
  (targetDate p postponement).addMonths testingLagMonths

/-- Annex I, column 4 without postponement: 12 June 2005, 12 December 2005, 2006, 2007, 2007
    and 2008. -/
theorem targetDates :
    targetDate .breedingGallus = ⟨2005, 6, 12⟩ ∧ targetDate .layingHens = ⟨2005, 12, 12⟩ ∧
    targetDate .broilers = ⟨2006, 12, 12⟩ ∧ targetDate .turkeys = ⟨2007, 12, 12⟩ ∧
    targetDate .slaughterPigs = ⟨2007, 12, 12⟩ ∧ targetDate .breedingPigs = ⟨2008, 12, 12⟩ := by
  decide

/-- Annex I, column 5 without postponement: 12 December 2006, 12 June 2007, 2008, 2009, 2009
    and 2010. -/
theorem testingDates :
    testingDate .breedingGallus = ⟨2006, 12, 12⟩ ∧ testingDate .layingHens = ⟨2007, 6, 12⟩ ∧
    testingDate .broilers = ⟨2008, 6, 12⟩ ∧ testingDate .turkeys = ⟨2009, 6, 12⟩ ∧
    testingDate .slaughterPigs = ⟨2009, 6, 12⟩ ∧ testingDate .breedingPigs = ⟨2010, 6, 12⟩ := by
  decide

/-- Annex I: testing never starts before the target is due. -/
theorem target_before_testing (p : Population) (k : Nat) :
    (targetDate p k).toDays ≤ (testingDate p k).toDays :=
  Date.toDays_le_addMonths (Date.addMonths_valid (by decide) _) _

/-! ## Art. 4: Community targets -/

/-- Salmonella serotypes distinguished in Annex II and Regulation 2073/2005, Row 1.28. -/
inductive Serotype where
  | enteritidis | typhimurium
  /-- Monophasic Salmonella Typhimurium with antigenic formula 1,4,[5],12:i:-. -/
  | monophasicTyphimurium
  | infantis | virchow | hadar | other
  deriving DecidableEq, Repr

/-- Annex II, Part C, point 6 and Row 1.28, footnote 21: S. Enteritidis or S. Typhimurium,
    the latter including the monophasic variant 1,4,[5],12:i:-. -/
def Serotype.isEnteritidisOrTyphimurium : Serotype → Bool
  | .enteritidis | .typhimurium | .monophasicTyphimurium => true
  | _ => false

/-- Art. 4(2): the content of a Community target. -/
structure Target where
  /-- Art. 4(2)(a)(i): maximum percentage of epidemiological units remaining positive, in
      basis points. -/
  maxPositiveBp : Option Nat
  /-- Art. 4(2)(a)(ii): minimum percentage of reduction, in basis points. -/
  minReductionBp : Option Nat
  /-- Art. 4(2)(b): the time limit. -/
  deadline : Option Date
  /-- Art. 4(2)(c): epidemiological unit defined. -/
  unitDefined : Bool
  /-- Art. 4(2)(d): testing scheme defined. -/
  testingSchemeDefined : Bool
  deriving DecidableEq, Repr

/-- Art. 4(2): a target consists at least of a numerical expression ((a)(i) and/or (ii)), a
    time limit, the epidemiological unit and the testing scheme. -/
def Target.wellFormed (t : Target) : Bool :=
  (t.maxPositiveBp.isSome || t.minReductionBp.isSome) && t.deadline.isSome && t.unitDefined &&
  t.testingSchemeDefined

/-- Art. 4(3), (4) and Art. 15: the procedure before a target is set. -/
structure TargetProcedure where
  /-- Art. 4(4)(a): cost-benefit analysis. -/
  costBenefitAnalysis : Bool
  /-- Art. 4(4)(b): consultation of the Member States in the Committee. -/
  memberStatesConsulted : Bool
  /-- Art. 15: consultation of EFSA. -/
  efsaConsulted : Bool
  /-- Date on which the target is established. -/
  established : Date
  deriving DecidableEq, Repr

/-- Art. 4(3), (4) and Art. 15: a first target is properly set if the procedure was followed
    and it is established before the column 4 date. -/
def targetProperlySet (p : Population) (postponement : Nat) (t : Target) (pr : TargetProcedure) :
    Bool :=
  t.wellFormed && pr.costBenefitAnalysis && pr.memberStatesConsulted && pr.efsaConsulted &&
  decide (pr.established < targetDate p postponement)

/-- Art. 4(5): the serotypes covered during the transitional period. -/
inductive TransitionalCoverage where
  /-- Breeding flocks of Gallus gallus: the five most frequent serotypes in human salmonellosis. -/
  | fiveMostFrequent
  /-- Laying hens, broilers and turkeys: S. Enteritidis and S. Typhimurium. -/
  | enteritidisTyphimurium
  deriving DecidableEq, Repr

/-- Art. 4(5): transitional coverage for poultry; none for pigs. -/
def transitionalCoverage : Population → Option TransitionalCoverage
  | .breedingGallus => some .fiveMostFrequent
  | .layingHens | .broilers | .turkeys => some .enteritidisTyphimurium
  | _ => none

/-- Art. 4(5), third subparagraph: the transitional period lasts three years from the column 5
    date, for poultry. -/
def inTransitionalPeriod (p : Population) (d : Date) (postponement : Nat := 0) : Bool :=
  p.isPoultry && decide (testingDate p postponement ≤ d) &&
  decide (d < (testingDate p postponement).addMonths 36)

/-- Art. 4(5): pigs have no transitional period. -/
theorem pigs_no_transition (d : Date) (k : Nat) :
    inTransitionalPeriod .slaughterPigs d k = false ∧ inTransitionalPeriod .breedingPigs d k = false :=
  ⟨rfl, rfl⟩

/-! ## Art. 5 and 6: national control programmes -/

/-- Art. 5(4): stages of the food chain. -/
inductive ProgrammeStage where
  | feedProduction | primaryProduction | processing
  deriving DecidableEq, Repr

/-- Art. 5: a national control programme. -/
structure NationalProgramme where
  /-- Art. 5(2): continuous. -/
  continuous : Bool
  /-- Art. 5(2): consecutive years covered. -/
  years : Nat
  /-- Art. 5(3)(a): detection according to Annex II. -/
  detectionPerAnnexII : Bool
  /-- Art. 5(3)(b): responsibilities defined. -/
  responsibilitiesDefined : Bool
  /-- Art. 5(3)(c): control measures specified, including Annex II measures. -/
  controlMeasures : Bool
  /-- Art. 5(3)(d): progress can be evaluated and the programme reviewed. -/
  reviewable : Bool
  /-- Art. 5(4): stages covered. -/
  stages : List ProgrammeStage
  deriving DecidableEq, Repr

/-- Art. 5(2) to (4): the content requirements of a national control programme. -/
def NationalProgramme.compliant (p : NationalProgramme) : Bool :=
  p.continuous && decide (3 ≤ p.years) && p.detectionPerAnnexII && p.responsibilitiesDefined &&
  p.controlMeasures && p.reviewable &&
  [ProgrammeStage.feedProduction, .primaryProduction, .processing].all p.stages.contains

/-- Art. 5(2): a two-year programme never complies. -/
theorem two_years_not_compliant (p : NationalProgramme) (h : p.years < 3) :
    p.compliant = false := by
  simp [NationalProgramme.compliant]
  omega

/-- Art. 5(4): a programme without feed production never complies. -/
theorem feed_needed (p : NationalProgramme) (h : p.stages.contains .feedProduction = false) :
    p.compliant = false := by
  have hs : [ProgrammeStage.feedProduction, .primaryProduction, .processing].all p.stages.contains
      = false := by simp only [List.all_cons, h, Bool.false_and]
  simp only [NationalProgramme.compliant, hs, Bool.and_false]

/-- Art. 5(7): submission deadline, six months after the target is established; for a Member
    State acceding after that date (Bulgaria, Romania, Croatia), the date of accession. -/
def submissionDeadline (targetEstablished : Date) (accession : Option Date) : Date :=
  let base := targetEstablished.addMonths 6
  match accession with
  | some a => if base < a then a else base
  | none => base

/-- Art. 5(7): accession never brings the deadline forward. -/
theorem accession_never_earlier (t : Date) (a : Option Date) :
    (t.addMonths 6).toDays ≤ (submissionDeadline t a).toDays := by
  unfold submissionDeadline
  cases a with
  | none => exact Nat.le_refl _
  | some a =>
    simp only
    by_cases h : t.addMonths 6 < a
    · rw [ite_eq_left h]; exact Nat.le_of_lt h
    · rw [ite_eq_right h]; exact Nat.le_refl _

/-- Art. 6(1): the exchange after submission. -/
inductive Exchange where
  /-- No request for further information. -/
  | noRequest
  /-- A request made on `requested`, answered on `answered`. -/
  | request (requested answered : Date)
  deriving DecidableEq, Repr

/-- Art. 6(1): the Commission's request must come within two months of submission. -/
def requestTimely (submitted : Date) : Exchange → Bool
  | .noRequest => true
  | .request r _ => decide (submitted ≤ r) && decide (r ≤ submitted.addMonths 2)

/-- Art. 6(1): the Member State must answer within two months of receiving the request (taken
    to be the day it is made). -/
def answerTimely : Exchange → Bool
  | .noRequest => true
  | .request r a => decide (r ≤ a) && decide (a ≤ r.addMonths 2)

/-- Art. 6(1): deadline for the Commission to establish conformity: two months after the
    answer, or six months after submission without a request. -/
def assessmentDeadline (submitted : Date) : Exchange → Date
  | .noRequest => submitted.addMonths 6
  | .request _ a => a.addMonths 2

/-- Art. 6(1): the assessment deadline is never before submission (deadlines in order). -/
theorem submission_le_assessment (s : Date) (hs : s.Valid) (e : Exchange)
    (ha : ∀ r a, e = .request r a → a.Valid ∧ s.toDays ≤ a.toDays) :
    s.toDays ≤ (assessmentDeadline s e).toDays := by
  cases e with
  | noRequest => exact Date.toDays_le_addMonths hs 6
  | request r a =>
    obtain ⟨hv, hle⟩ := ha r a rfl
    exact Nat.le_trans hle (Date.toDays_le_addMonths hv 2)

/-- Art. 6(2): a programme is considered for approval when conformity is established or at the
    Member State's request. -/
def consideredForApproval (conformityEstablished memberStateRequest : Bool) : Bool :=
  conformityEstablished || memberStateRequest

/-! ## Art. 7: operators' control programmes -/

/-- Art. 7: an operator programme submitted for approval. -/
structure OperatorProgramme where
  /-- Art. 7(3): complies with Annex II. -/
  compliesAnnexII : Bool
  /-- Art. 7(3): complies with the objectives of the national programme. -/
  meetsNationalObjectives : Bool
  /-- Art. 7(2): Member States (identifiers) whose authority approved it. -/
  approvedIn : List Nat
  deriving DecidableEq, Repr

/-- Art. 7(3): the authority may approve only a programme complying with Annex II and with the
    objectives of the national programme. -/
def OperatorProgramme.mayApprove (p : OperatorProgramme) : Bool :=
  p.compliesAnnexII && p.meetsNationalObjectives

/-- Art. 7(2): the programme forms part of the national programme of a Member State only if
    approved there; approval is separate for each Member State. -/
def OperatorProgramme.partOfNational (p : OperatorProgramme) (ms : Nat) : Bool :=
  p.approvedIn.contains ms

/-! ## Art. 8: specific control methods -/

/-- Art. 8(2): a control method using substances or techniques covered by Union law on animal
    nutrition, food additives or veterinary medicinal products is outside Art. 8(1)(a) to (c). -/
def art8RulesApply (coveredByFeedAdditiveOrVetLaw : Bool) : Bool := !coveredByFeedAdditiveOrVetLaw

/-! ## Art. 9 and 10: trade -/

/-- Art. 9(1) and 10(4): a consignment of live animals or hatching eggs. -/
structure Consignment where
  /-- The Annex I population of the flock or herd of origin. -/
  population : Population
  /-- Date of dispatch from the food business of origin. -/
  dispatched : Date
  /-- Date of testing of the flock or herd, if tested. -/
  tested : Option Date
  /-- The certificate states the date and result of testing. -/
  certificateComplete : Bool
  deriving DecidableEq, Repr

/-- Art. 9(1), 10(4): from the column 5 date the flock or herd is tested before dispatch and the
    certificate states date and result. -/
def Consignment.testingCompliant (c : Consignment) (postponement : Nat := 0) : Bool :=
  if testingDate c.population postponement ≤ c.dispatched then
    match c.tested with
    | some t => decide (t ≤ c.dispatched) && c.certificateComplete
    | none => false
  else true

/-- Art. 9(1): an untested consignment dispatched after the column 5 date never complies. -/
theorem untested_fails (c : Consignment) (k : Nat) (h : testingDate c.population k ≤ c.dispatched)
    (hn : c.tested = none) : c.testingCompliant k = false := by
  unfold Consignment.testingCompliant
  rw [ite_eq_left h, hn]

/-- Art. 9(2), (3): the Member State of destination. -/
inductive Destination where
  /-- Art. 9(3): Finland or Sweden, special measures maintained. -/
  | finlandOrSweden
  /-- Another Member State, authorised or not under Art. 9(2). -/
  | other (authorised : Bool)
  deriving DecidableEq, Repr

/-- Art. 9(2), (3): may the destination require its national criteria for salmonella? -/
def mayRequireNationalCriteria : Destination → Bool
  | .finlandOrSweden => true
  | .other a => a

/-- Art. 10: a third country's programme for a species. -/
structure ThirdCountryProgramme where
  /-- Art. 10(1): submitted to the Commission. -/
  submitted : Bool
  /-- Art. 10(2): approved under Art. 14(2). -/
  approved : Bool
  /-- Art. 10(2): equivalence objectively demonstrated. -/
  equivalenceDemonstrated : Bool
  /-- Art. 10(2): alternative guarantees used. -/
  alternativeGuarantees : Bool
  /-- Art. 10(2): alternative guarantees more favourable than intra-Community trade. -/
  moreFavourable : Bool
  deriving DecidableEq, Repr

/-- Art. 10(1), (2): from the column 5 date, listing of a third country for live animals or
    hatching eggs requires an approved equivalent programme; alternative guarantees may not be
    more favourable than intra-Community trade. -/
def mayBeListed (p : Population) (d : Date) (tc : ThirdCountryProgramme) (k : Nat := 0) : Bool :=
  if testingDate p k ≤ d then
    tc.submitted && tc.approved && tc.equivalenceDemonstrated &&
    !(tc.alternativeGuarantees && tc.moreFavourable)
  else true

/-- Art. 10(2): more favourable alternative guarantees bar listing from the column 5 date. -/
theorem more_favourable_bars (p : Population) (d : Date) (tc : ThirdCountryProgramme) (k : Nat)
    (h : testingDate p k ≤ d) (ha : tc.alternativeGuarantees = true)
    (hm : tc.moreFavourable = true) : mayBeListed p d tc k = false := by
  unfold mayBeListed
  rw [ite_eq_left h, ha, hm]
  simp

/-- Art. 10(3): which time periods apply to a third country's programme. -/
inductive TradeFlow where
  | regular | establishingOrResuming
  deriving DecidableEq, Repr

/-- Art. 10(3): the Art. 5(7) submission period applies only with a regular trade flow (the
    Art. 6 periods apply in both cases). -/
def art5_7Applies : TradeFlow → Bool
  | .regular => true
  | .establishingOrResuming => false

/-! ## Art. 12, 14, 16: laboratories, committee, report -/

/-- Art. 12(1)(b): EN/ISO quality assurance within 24 months of entry into force or of the
    addition of a new agent to Annex I, column 1. -/
def qualityAssuranceDeadline (addedToAnnexI : Option Date) : Date :=
  match addedToAnnexI with
  | some a => a.addMonths 24
  | none => entryIntoForce.addMonths 24

/-- Art. 12(1)(b): for salmonella, 12 December 2005. -/
theorem qa_deadline_salmonella : qualityAssuranceDeadline none = ⟨2005, 12, 12⟩ := rfl

/-- Art. 12(1), (3): a laboratory test counts if the laboratory is designated, has quality
    assurance, and uses the reference method or a validated alternative with equivalent results
    or a method approved by the Commission. -/
def testAcceptable (designated qa referenceMethod validatedEquivalent commissionApproved : Bool) :
    Bool :=
  designated && qa && (referenceMethod || validatedEquivalent || commissionApproved)

/-- Art. 14(2): the period under Art. 5(6) of Decision 1999/468/EC, in months. -/
def councilPeriodMonths : Nat := 3

/-- Art. 16(1): the report on financial arrangements is due within three years of entry into
    force, by 12 December 2006. -/
def financialReportDue : Date := entryIntoForce.addMonths 36

/-- Art. 16(1): the report date. -/
theorem financialReportDue_eq : financialReportDue = ⟨2006, 12, 12⟩ := rfl

/-! ## Annex II, Part B: minimum sampling -/

/-- Annex II, Part B, column 3: phases of production. -/
inductive Phase where
  | dayOldChicks | fourWeekOld | twoWeeksBeforeLaying | layingPeriod | leavingForSlaughter
  deriving DecidableEq, Repr

/-- Annex II, Part B, point 1: phases which sampling must cover. -/
def samplingPhases : Population → List Phase
  | .breedingGallus => [.dayOldChicks, .fourWeekOld, .twoWeeksBeforeLaying, .layingPeriod]
  | .layingHens => [.dayOldChicks, .twoWeeksBeforeLaying, .layingPeriod]
  | _ => [.leavingForSlaughter]

/-- Annex II, Part B, point 1: interval between samples during laying, in days (every second
    week for breeding flocks, every 15 weeks for laying hens). -/
def layingIntervalDays : Population → Option Nat
  | .breedingGallus => some 14
  | .layingHens => some 105
  | _ => none

/-- Annex II, Part B, point 1: a laying-period sample is overdue. -/
def layingSampleOverdue (p : Population) (daysSinceLast : Nat) : Bool :=
  match layingIntervalDays p with
  | some k => decide (k < daysSinceLast)
  | none => false

/-- Annex II, Part B, footnote (*1): for broilers and turkeys results must be known before the
    birds leave for the slaughterhouse. -/
def resultsBeforeSlaughterRequired : Population → Bool
  | .broilers | .turkeys => true
  | _ => false

/-- Annex II, Part B, point 4: immunological testing of vaccinated animals only if the vaccine
    is proven not to interfere. -/
def immunologicalTestingAllowed (vaccinated vaccineNonInterfering : Bool) : Bool :=
  !vaccinated || vaccineNonInterfering

/-! ## Annex II, Part C: breeding flocks of Gallus gallus and breeding turkeys -/

/-- Annex II, Part C, points 1 and 2: a finding in a breeding flock. -/
structure BreedingFinding where
  /-- The serotype found. -/
  serotype : Serotype
  /-- Point 2(a): the authority approved the analytical method. -/
  methodApproved : Bool
  /-- Point 2(a): the authority requires measures on the analysis. -/
  authorityRequiresOnAnalysis : Bool
  /-- Point 2(b): the authority confirmed the suspicion. -/
  confirmed : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part C, points 1 and 2: the measures of points 3 to 5 are triggered. -/
def BreedingFinding.triggersMeasures (f : BreedingFinding) : Bool :=
  f.serotype.isEnteritidisOrTyphimurium &&
  ((f.methodApproved && f.authorityRequiresOnAnalysis) || f.confirmed)

/-- Annex II, Part C, points 3 and 5: what happens to eggs of a breeding flock. -/
inductive BreedingEggFate where
  | destroyed | treatedForHumanConsumption | incubatedOrSold
  deriving DecidableEq, Repr

/-- Annex II, Part C, points 3 and 5: once triggered, eggs are destroyed or treated. -/
def breedingEggFateAllowed (f : BreedingFinding) : BreedingEggFate → Bool
  | .incubatedOrSold => !f.triggersMeasures
  | _ => true

/-- Annex II, Part C, point 1: S. Infantis in a breeding flock does not trigger Part C. -/
theorem infantis_no_partC (m a c : Bool) :
    (BreedingFinding.mk .infantis m a c).triggersMeasures = false := rfl

/-! ## Annex II, Part D: laying hens and eggs -/

/-- Regulation 1237/2007, Art. 4: new Part D for flocks identified as outbreak source. -/
def partDOutbreakStart : Date := ⟨2007, 11, 1⟩

/-- Regulation 1237/2007, Art. 4: new Part D for all other flocks, at the latest. -/
def partDGeneralStart : Date := ⟨2009, 1, 1⟩

/-- Original Annex II, Part D, point 1: 72 months after entry into force. -/
def originalD1Start : Date := entryIntoForce.addMonths 72

/-- Annex II, Part D: a flock of laying hens. -/
structure LayerFlock where
  /-- Point 1: a commercial flock. -/
  commercial : Bool
  /-- Point 1: subject to a national control programme under Art. 5. -/
  underProgramme : Bool
  /-- Point 1: under official restriction. -/
  officialRestriction : Bool
  /-- Point 2: unknown health status. -/
  unknownStatus : Bool
  /-- Point 2: suspected of being infected. -/
  suspected : Bool
  /-- Point 2: infected, with the serotype found. -/
  infectedWith : Option Serotype
  /-- Point 2: identified as the source of infection in a human food-borne outbreak. -/
  outbreakSource : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part D, point 2 (as replaced by Regulation 1237/2007): flock whose eggs are
    restricted; `targets` are the serotypes with a reduction target. -/
def LayerFlock.restricted (targets : Serotype → Bool) (f : LayerFlock) : Bool :=
  f.unknownStatus || f.suspected || (f.infectedWith.map targets).getD false || f.outbreakSource

/-- Original Annex II, Part D, point 2: unknown status, suspected or infected (any serotype). -/
def LayerFlock.restrictedOriginal (f : LayerFlock) : Bool :=
  f.unknownStatus || f.suspected || f.infectedWith.isSome || f.outbreakSource

/-- Helper for Annex II, Part D, point 2: the amended restriction is narrower. -/
theorem restricted_imp_original (t : Serotype → Bool) (f : LayerFlock)
    (h : f.restricted t = true) : f.restrictedOriginal = true := by
  unfold LayerFlock.restricted at h
  unfold LayerFlock.restrictedOriginal
  cases hi : f.infectedWith <;> simp_all

/-- The version of Annex II, Part D applicable to a flock on a date. -/
inductive PartDVersion where
  | notYet | original | amended
  deriving DecidableEq, Repr

/-- Regulation 1237/2007, Art. 4 and Art. 18 of this Regulation: which Part D applies. -/
def partDVersion (d : Date) (f : LayerFlock) : PartDVersion :=
  if (f.outbreakSource && decide (partDOutbreakStart ≤ d)) || decide (partDGeneralStart ≤ d) then
    .amended
  else if application ≤ d then .original
  else .notYet

/-- Annex II, Part D: uses of eggs. -/
inductive EggUse where
  /-- Point 1: direct human consumption as table eggs. -/
  | tableEgg
  /-- Point 2: human consumption after a treatment destroying all salmonella of public health
      significance. -/
  | treated
  /-- Not for human consumption. -/
  | notForHumanConsumption
  deriving DecidableEq, Repr

/-- Annex II, Part D, points 1 and 2 (original and amended): may eggs of the flock be used so on
    the date? -/
def eggUseAllowed (targets : Serotype → Bool) (d : Date) (f : LayerFlock) : EggUse → Bool
  | .tableEgg =>
    match partDVersion d f with
    | .amended => f.commercial && f.underProgramme && !f.officialRestriction &&
        !f.restricted targets
    | .original =>
        (if originalD1Start ≤ d then f.commercial && f.underProgramme && !f.officialRestriction
         else true) && !f.restrictedOriginal
    | .notYet => true
  | _ => true

/-- Annex II, Part D, point 2: treated eggs and eggs not for human consumption are never barred
    by Part D. -/
theorem treated_allowed (t : Serotype → Bool) (d : Date) (f : LayerFlock) :
    eggUseAllowed t d f .treated = true ∧ eggUseAllowed t d f .notForHumanConsumption = true :=
  ⟨rfl, rfl⟩

/-- Original Annex II, Part D, point 1 never applied: it would have applied from 12 December
    2009, after the replacement took effect for all flocks on 1 January 2009. -/
theorem originalD1_never (d : Date) (f : LayerFlock) (h : partDVersion d f = .original) :
    d.toDays < originalD1Start.toDays := by
  unfold partDVersion at h
  by_cases hg : partDGeneralStart ≤ d
  · simp [hg] at h
  · have : partDGeneralStart.toDays < originalD1Start.toDays := by decide
    have hg' : ¬ partDGeneralStart.toDays ≤ d.toDays := hg
    omega

/-- Regulation 1237/2007, Art. 4: from 1 January 2009 the amended Part D applies to every flock. -/
theorem amended_from_2009 (d : Date) (f : LayerFlock) (h : partDGeneralStart ≤ d) :
    partDVersion d f = .amended := by
  unfold partDVersion
  have : decide (partDGeneralStart ≤ d) = true := decide_eq_true h
  rw [ite_eq_left (by simp [this])]

/-- Annex II, Part D, point 1 (amended): from 1 January 2009 table eggs need a commercial flock
    under a national programme, not under restriction. -/
theorem table_eggs_from_2009 (t : Serotype → Bool) (d : Date) (f : LayerFlock)
    (h : partDGeneralStart ≤ d) :
    eggUseAllowed t d f .tableEgg =
      (f.commercial && f.underProgramme && !f.officialRestriction && !f.restricted t) := by
  simp only [eggUseAllowed, amended_from_2009 d f h]

/-- Annex II, Part D, point 2: from the date of application, eggs of a restricted flock are
    never table eggs, whichever version applies. -/
theorem restricted_no_table_eggs (t : Serotype → Bool) (d : Date) (f : LayerFlock)
    (ha : application ≤ d) (h : f.restricted t = true) :
    eggUseAllowed t d f .tableEgg = false := by
  have ho := restricted_imp_original t f h
  unfold eggUseAllowed
  cases hv : partDVersion d f with
  | amended => simp [h]
  | original => simp [ho]
  | notYet =>
    unfold partDVersion at hv
    by_cases hc : (f.outbreakSource && decide (partDOutbreakStart ≤ d)) ||
        decide (partDGeneralStart ≤ d)
    · rw [ite_eq_left hc] at hv; cases hv
    · rw [ite_eq_right hc, ite_eq_left ha] at hv; cases hv

/-- Annex II, Part D, point 2(a) to (c): handling of eggs from restricted flocks. -/
structure RestrictedEggHandling where
  /-- Point 2(a): considered Class B eggs. -/
  classB : Bool
  /-- Point 2(b): marked to distinguish them from Class A eggs. -/
  marked : Bool
  /-- Point 2(c): admitted to a packaging centre. -/
  packagingCentre : Bool
  /-- Point 2(c): the authority is satisfied with cross-contamination measures. -/
  authoritySatisfied : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part D, point 2(a) to (c). -/
def RestrictedEggHandling.compliant (h : RestrictedEggHandling) : Bool :=
  h.classB && h.marked && (!h.packagingCentre || h.authoritySatisfied)

/-- Annex II, Part D, point 4(b): the confirmation protocols. -/
inductive ConfirmationProtocol where
  /-- Point (i): samples under Decision 2004/665/EC, sub-sample weight in grams, analysed
      separately. -/
  | samples (count subSampleGrams : Nat) (separately : Bool)
  /-- Point (ii): caeca and oviducts of a number of birds. -/
  | caecaOviducts (birds : Nat)
  /-- Point (iii): shell and content of a number of eggs, in pools of a maximum size. -/
  | eggs (count maxPool : Nat)
  deriving DecidableEq, Repr

/-- Annex II, Part D, point 4(b)(i) to (iii): seven samples with 25 gram sub-samples analysed
    separately, 300 birds, or 4 000 eggs in pools of at most 40. -/
def ConfirmationProtocol.valid : ConfirmationProtocol → Bool
  | .samples n g s => decide (7 ≤ n) && g == 25 && s
  | .caecaOviducts b => decide (300 ≤ b)
  | .eggs n p => decide (4000 ≤ n) && decide (p ≤ 40)

/-- Annex II, Part D, point 4: a request to lift the restrictions. -/
structure LiftingCase where
  /-- Point 4(a): not the source of infection according to the outbreak investigation. -/
  notOutbreakSource : Bool
  /-- Point 4(b): subject to a national control programme. -/
  underProgramme : Bool
  /-- Point 4(b): the protocol used by the authority. -/
  protocol : ConfirmationProtocol
  /-- Point 4(b): the target serotype was confirmed. -/
  confirmed : Bool
  /-- Point 4, last subparagraph: absence of antimicrobial use verified. -/
  noAntimicrobialsVerified : Bool
  deriving DecidableEq, Repr

/-- Annex II, Part D, point 4: the authority may lift the point 2 restrictions. -/
def LiftingCase.mayLift (c : LiftingCase) : Bool :=
  c.notOutbreakSource && c.underProgramme && c.protocol.valid && !c.confirmed &&
  c.noAntimicrobialsVerified

/-- Annex II, Part D, point 4(a): an outbreak-source flock is never released. -/
theorem outbreak_never_lifted (c : LiftingCase) (h : c.notOutbreakSource = false) :
    c.mayLift = false := by
  simp [LiftingCase.mayLift, h]

/-! ## Annex II, Part E: fresh poultry meat -/

/-- Original Annex II, Part E, point 1: 84 months after entry into force. -/
def originalEStart : Date := entryIntoForce.addMonths 84

/-- Original Annex II, Part E, point 1 applied from 12 December 2010. -/
theorem originalEStart_eq : originalEStart = ⟨2010, 12, 12⟩ := rfl

/-- Annex II, Part E, point 1 as replaced by Regulation 1086/2011 (Art. 3): from
    1 December 2011. -/
def row128Start : Date := ⟨2011, 12, 1⟩

/-- Annex II, Part E, point 1: which criterion applies. -/
inductive MeatCriterion where
  | notYet
  /-- Original text: "Salmonella: absence in 25 grams". -/
  | absenceAllSalmonella
  /-- Row 1.28 of Annex I, Chapter 1, to Regulation 2073/2005. -/
  | row128
  deriving DecidableEq, Repr

/-- Annex II, Part E, point 1 (original and amended): the criterion on a date. -/
def meatCriterion (d : Date) : MeatCriterion :=
  if row128Start ≤ d then .row128
  else if originalEStart ≤ d then .absenceAllSalmonella
  else .notYet

/-- Annex II, Part E, point 1: one sample unit (test portion) of fresh poultry meat. -/
structure SampleUnit where
  /-- Weight in grams. -/
  grams : Nat
  /-- Salmonella serotypes detected. -/
  found : List Serotype
  deriving DecidableEq, Repr

/-- Annex II, Part E, point 1 with Row 1.28 of Regulation 2073/2005: number of units n. -/
def row128N : Nat := 5

/-- Annex II, Part E, point 1 with Row 1.28 of Regulation 2073/2005: units allowed above the
    limit c. -/
def row128C : Nat := 0

/-- Annex II, Part E, point 1 with Row 1.28: a unit is positive if S. Enteritidis or
    S. Typhimurium (including the monophasic
    variant) is detected. -/
def SampleUnit.positiveRow128 (u : SampleUnit) : Bool :=
  u.found.any Serotype.isEnteritidisOrTyphimurium

/-- Original Annex II, Part E, point 1: no Salmonella of any serotype in any 25 gram portion. -/
def originalSatisfactory (us : List SampleUnit) : Bool :=
  !us.isEmpty && us.all (fun u => decide (25 ≤ u.grams) && u.found.isEmpty)

/-- Annex II, Part E, point 1 with Row 1.28 of Regulation 2073/2005: n = 5 units of at least
    25 g, at most c = 0 positive. -/
def row128Satisfactory (us : List SampleUnit) : Bool :=
  us.length == row128N && us.all (fun u => decide (25 ≤ u.grams)) &&
  decide ((us.filter SampleUnit.positiveRow128).length ≤ row128C)

/-- Annex II, Part E: a batch of fresh poultry meat. -/
structure PoultryMeatBatch where
  /-- The Annex I population of origin. -/
  population : Population
  /-- Point 3: destined for industrial heat treatment or another salmonella-eliminating
      treatment. -/
  forTreatment : Bool
  /-- The sample units examined. -/
  units : List SampleUnit
  deriving DecidableEq, Repr

/-- Annex II, Part E, points 1 and 3: the criterion covers fresh poultry meat from Annex I
    poultry populations not destined for treatment. -/
def PoultryMeatBatch.covered (b : PoultryMeatBatch) : Bool :=
  b.population.isPoultry && !b.forTreatment

/-- Annex II, Part E, point 1: is the criterion met? -/
def criterionMet : MeatCriterion → List SampleUnit → Bool
  | .notYet, _ => true
  | .absenceAllSalmonella, us => originalSatisfactory us
  | .row128, us => row128Satisfactory us

/-- Annex II, Part E: the batch complies on the date. -/
def meatCompliant (d : Date) (b : PoultryMeatBatch) : Bool :=
  !b.covered || criterionMet (meatCriterion d) b.units

/-- C-443/13 Reindl: the criterion applies at all stages of distribution, including retail; the
    stage (`GeneralFoodLaw.Stage`) does not change the outcome. -/
def meatCompliantAt (_stage : GeneralFoodLaw.Stage) (d : Date) (b : PoultryMeatBatch) : Bool :=
  meatCompliant d b

/-- C-443/13 Reindl: same result at retail as at processing. -/
theorem reindl_all_stages (d : Date) (b : PoultryMeatBatch) (s : GeneralFoodLaw.Stage) :
    meatCompliantAt s d b = meatCompliantAt .processing d b := rfl

/-- Annex II, Part E with Art. 14 of Regulation 178/2002: fresh poultry meat may be placed on
    the market only if safe and compliant with the criterion. -/
def mayBePlaced (a : GeneralFoodLaw.SafetyAssessment) (d : Date) (b : PoultryMeatBatch) : Bool :=
  GeneralFoodLaw.mayBePlacedOnMarket a && meatCompliant d b

/-- Annex II, Part E: before 12 December 2010 no criterion applies. -/
theorem no_criterion_before (d : Date) (b : PoultryMeatBatch) (h : d < originalEStart) :
    meatCompliant d b = true := by
  have h1 : ¬ row128Start ≤ d := by
    have : originalEStart.toDays < row128Start.toDays := by decide
    intro h2
    have h2' : row128Start.toDays ≤ d.toDays := h2
    have h' : d.toDays < originalEStart.toDays := h
    omega
  have h2 : ¬ originalEStart ≤ d := by
    intro h2
    have h2' : originalEStart.toDays ≤ d.toDays := h2
    have h' : d.toDays < originalEStart.toDays := h
    omega
  simp [meatCompliant, meatCriterion, h1, h2, criterionMet]

/-- Annex II, Part E: from 12 December 2010 some criterion always applies. -/
theorem criterion_from_2010 (d : Date) (h : originalEStart ≤ d) : meatCriterion d ≠ .notYet := by
  unfold meatCriterion
  by_cases h2 : row128Start ≤ d
  · rw [ite_eq_left h2]; decide
  · rw [ite_eq_right h2, ite_eq_left h]; decide

/-- Annex II, Part E, point 3: meat for treatment is never caught by the criterion. -/
theorem treatment_exempt (d : Date) (b : PoultryMeatBatch) (h : b.forTreatment = true) :
    meatCompliant d b = true := by
  simp [meatCompliant, PoultryMeatBatch.covered, h]

/-- Helper for Annex II, Part E: no unit with no Salmonella is positive under Row 1.28. -/
theorem filter_positive_nil (us : List SampleUnit) (h : ∀ u ∈ us, u.found = []) :
    us.filter SampleUnit.positiveRow128 = [] := by
  induction us with
  | nil => rfl
  | cons u us ih =>
    have hu : u.found = [] := h u (List.mem_cons_self ..)
    have hr : ∀ v ∈ us, v.found = [] := fun v hv => h v (List.mem_cons_of_mem _ hv)
    have hp : u.positiveRow128 = false := by simp [SampleUnit.positiveRow128, hu]
    simp [hp, ih hr]

/-- Annex II, Part E: five units meeting the original criterion meet Row 1.28 (the amended
    criterion is no stricter for the same sample). -/
theorem original_imp_row128 (us : List SampleUnit) (hl : us.length = 5)
    (h : originalSatisfactory us = true) : row128Satisfactory us = true := by
  unfold originalSatisfactory at h
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, List.isEmpty_iff] at h
  have hf : ∀ u ∈ us, u.found = [] := fun u hu => (h.2 u hu).2
  unfold row128Satisfactory
  rw [filter_positive_nil us hf]
  simp only [Bool.and_eq_true, List.all_eq_true, decide_eq_true_eq, beq_iff_eq]
  exact ⟨⟨by simp [hl, row128N], fun u hu => (h.2 u hu).1⟩, by simp [row128C]⟩

end EuLaw.Food.Zoonoses
