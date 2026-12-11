import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Chemicals.Biocides
import EuLawLean.Chemicals.Registration

/-!
# Regulation (EC) No 648/2004 on detergents

ELI <http://data.europa.eu/eli/reg/2004/648/oj>. Source: consolidated version
02004R0648-20150601 (1 June 2015, the latest consolidated version on CELLAR on
11 December 2026), retrieved from <http://publications.europa.eu/resource/celex/02004R0648-20150601>.
It includes the five amending acts recorded by CELLAR: Commission Regulation (EC) No 907/2006
(Annexes III and VII), Regulation (EC) No 1336/2008 (CLP alignment, "mixture"), Regulation (EC)
No 219/2009 (Art. 12, committee procedure), Commission Regulation (EC) No 551/2009
(Annexes V and VI) and Regulation (EU) No 259/2012 (phosphates: Art. 4a, Annex VIa, Art. 14(2)
to (5), Art. 16, Annex VII B, delegated acts in Arts. 13 and 13a). The corrigenda
32004R0648R(02) to R(04) (2016 and 2017) postdate the consolidation but concern the German,
Italian, Latvian, Romanian and Dutch versions only; the English text is unaffected.

## Status on 11 December 2026: repealed with effect from 23 September 2029

A CELLAR query of the acts linked to 32004R0648 on 11 December 2026 returns Regulation (EU)
2026/405 of 11 February 2026 on detergents and surfactants (OJ L, 2026/405, 2.3.2026), whose
Art. 35 repeals Regulation 648/2004 with effect from 23 September 2029. Read in this run:
Art. 37 (entry into force on the twentieth day following publication, so 22 March 2026;
application from 23 September 2029 except its Art. 4(3) and (4)) and Art. 36 (transitional
provisions). The new substantive rules (its Annexes, the digital product passport, the
biodegradability of films and of other organic substances) are not modelled here. Until
22 September 2029 Regulation 648/2004 remains the applicable law.

## Checked figures and rules

* Art. 2(1a) and (1b): consumer laundry detergents and consumer automatic dishwasher detergents
  are placed on the market for use by non-professionals (public laundrettes included).
  Art. 2(10): a distributor who changes neither characteristics, labelling nor packaging is not
  a manufacturer, except where he acts as an importer.
* Art. 3(1): surfactants that are active substances (Directive 98/8/EC) used as disinfectants
  are exempt from Annexes II, III, IV and VIII if (a) listed in Annex I or IA, (b) constituents
  of authorised biocidal products or (c) constituents of products under the transitional
  measures or the 10-year work programme. Art. 3(2): manufacturers are established within the
  Community.
* Art. 4 and Annex III: surfactants meeting the ultimate aerobic biodegradation criteria may be
  placed on the market without further limitation relating to biodegradability. Annex III,
  point A: at least 60 % mineralisation within 28 days in one of six tests (EN ISO 14593:1999,
  CO2 headspace, the reference method; modified Sturm; closed bottle; manometric respirometry;
  MITI; ISO 10708:1997), pre-adaptation not used, the 10-day window not applied. Annex III,
  point B: for the two DOC die-away methods the pass mark is at least 70 % within 28 days, and
  they may be used only if appropriately justified, confirmed case by case under Art. 5.
  Art. 4(2): if the level is lower, only manufacturers of industrial or institutional detergents
  (or of surfactants for them) may ask for a derogation. Art. 4(3) and Annex II: no derogation
  where primary biodegradability is below 80 %.
* Art. 4a and Annex VIa: consumer laundry detergents are not placed on the market from
  30 June 2013 if the total phosphorus content is equal to or greater than 0,5 g in the
  recommended quantity for the main cycle (standard load, hard water, "normally soiled" for
  heavy-duty and "lightly soiled" for delicate-fabric detergents); consumer automatic
  dishwasher detergents from 1 January 2017 if it is equal to or greater than 0,3 g in the
  standard dosage. The limits are therefore strict: 0,5 g exactly is not allowed.
* Art. 5: application to the competent authority and to the Commission, fee not exceeding the
  processing cost (5(1)); technical file (5(2), a Boolean input); evaluation within six months of the complete application, request for
  further information within three months of receipt, application invalid if the information is
  not provided within 12 months, in which case Art. 6(2) does not apply (5(3)); Commission
  decision within 12 months of the evaluation, 18 months in the case of Art. 5(4) and (6) of
  Decision 1999/468/EC (5(4)); derogations may include a phase-out period (5(5)); Annex V lists
  them (5(6)).
* Annex V (as replaced by Regulation 551/2009): one entry, alcohols, Guerbet, C16-20,
  ethoxylated, n-butyl ether (7-8EO), CAS 147993-59-7, for bottle washing, cleaning-in-place and
  metal cleaning until 27 June 2019. Annex VI is empty.
* Art. 6(1): criteria (low-dispersive use; specific industrial or institutional applications
  only; small risk compared to socio-economic benefits). Art. 6(2): while a request is pending,
  a surfactant already in use on 8 October 2005 may be maintained if the request was made within
  two years of that date. Art. 6(3): refusal within 12 (or 18) months; transitional period of at
  most two years from the decision.
* Art. 9(1) and (3): test results held at the disposal of the authorities; ingredient data
  sheet to medical personnel on request, without delay and free of charge.
* Art. 11(2) to (4) and Annex VII: label items; Annex VII A weight bands (less than 5 %; 5 % or
  over but less than 15 %; 15 % or over but less than 30 %; 30 % and more) for eighteen listed
  constituents added above 0,2 % by weight; enzymes, disinfectants, optical brighteners,
  perfumes and preservation agents listed whatever their concentration; allergenic fragrances
  above 0,01 %; website address of the ingredient list; equivalent data sheets suffice for
  industrial and institutional detergents not made available to the general public. Annex VII B:
  standard loads of 4,5 kg (heavy-duty) and 2,5 kg (light-duty), medium hardness
  2,5 mmol CaCO3/l, dishwasher of 12 place settings; a detergent is heavy-duty unless the claims
  predominantly promote fabric care. Annex VII C: data sheet bands 10 % or more; 1 % or over but
  less than 10 %; 0,1 % or over but less than 1 %; less than 0,1 %. Annex VII D: website list,
  not required for industrial or institutional detergents with a technical or safety data sheet.
* Art. 13a: delegation for five years from 19 April 2012, tacitly extended; objection period
  of two months, extended by two months.
* Art. 14(1): no national restriction of compliant detergents on grounds dealt with in the
  Regulation. Art. 14(2) to (4): national phosphate rules for detergents not covered by Annex VIa; national
  rules in force on 19 March 2012 may remain until the Annex VIa date (reported by
  30 September 2012); from 19 March 2012 until 31 December 2016 Member States may adopt rules
  implementing point 2 of Annex VIa.
* Art. 15(2): safeguard decision within ninety days.
* Art. 16: assessment by 31 December 2014, proposal by 1 July 2015; unless Parliament and
  Council decide otherwise by 31 December 2016, point 2 of Annex VIa applies from its date.
  The consolidated text (and no later amending act) shows that no such decision was taken.
* Art. 17: Directives 73/404, 73/405, 82/242, 82/243, 86/94 and Recommendation 89/542 repealed
  with effect from 8 October 2005. Art. 19: entry into force on 8 October 2005.
* Art. 18: Member States lay down penalties. In C-184/08 Commission v Luxembourg (24 March 2009)
  the Court declared that Luxembourg failed to fulfil its obligations under Art. 18 by failing to
  adopt, within the prescribed period, sanctions in accordance with that article.
* In C-592/18 Darie BV (19 December 2019, a ruling on Regulation 528/2012) the Court observed,
  in its grounds (para. 48), that a product can be both a detergent within Art. 2(1) of this
  Regulation and a biocidal product; this is why the Art. 3(1) exemption reuses the Biocides
  product-types here.

## Units

Biodegradation levels in basis points of a percent (60 % = 6000). Concentrations by weight in
mg/kg (1 % = 10 000, 0,2 % = 2 000, 0,01 % = 100). Phosphorus in milligrams (0,5 g = 500).
Fees in cents.

## Assumptions

* Art. 4(1) is read a contrario: a surfactant that fails Annex III, is not exempt under Art. 3(1)
  and has no derogation (granted, or pending under Art. 6(2)) may not be placed on the market.
  Art. 4(2) is read as excluding consumer detergents from the derogation route.
* Annex III: a test passes if the level reached on a day not later than day 28 meets the pass
  mark; a pre-adapted test does not count; a point B test counts only if justified (input).
* Art. 3(1): the Directive 98/8 statuses (a) to (c) are one input; "used as disinfectants" is
  read as use in a product-type of main group 1 of Annex V to Regulation 528/2012 (module
  `Biocides`).
* "Until D" (Annex V, Art. 36(2) of Regulation 2026/405) is read as up to and including D; "from
  D" and "as of D" as from D included. Art. 14(3) rules "remain in force until" the Annex VIa date,
  that date excluded.
* Art. 5(3): the 12 months for the further information run from the request; an unanswered
  request leaves the application valid until they expire. Art. 6(2): "within
  two years from" 8 October 2005 is computed under Art. 3(2)(c) of Regulation 1182/71 and ends
  on 8 October 2007. Art. 15(2): the ninety days run from the Member State's information.
  Deadlines use Regulation 1182/71 with a holiday list as input.
* Art. 14(3): the reporting by 30 September 2012 is a separate duty, not a condition for the
  national rule to remain in force.
* Annex VII A: a constituent is "added" if its concentration is positive.
* Art. 3(1) "any other relevant Community legislation" is illustrated with REACH registration
  (module `REACH.Registration`); classification and labelling under CLP (Arts. 9(1) and 11(1),
  "without prejudice") is not recomputed here.

Pending proposals were not checked against their text; none is modelled.

Not modelled: Arts. 1, 7, 8, 10, 12 and 13 (objectives, testing standards, laboratories,
control measures, committee, adaptation of Annexes); the test methods of Annexes II, IV and
VIII; the substantive rules of Regulation 2026/405.
-/

namespace EuLaw.Chemicals.Detergents

open EuLaw.Time EuLaw.Time.Reg1182_71

/-! ## Dates -/

/-- Art. 19: the Regulation entered into force on 8 October 2005. -/
def entryIntoForce : Date := ⟨2005, 10, 8⟩

/-- Art. 17(1) and (2): Directives 73/404, 73/405, 82/242, 82/243, 86/94 and Recommendation
    89/542 are repealed with effect from 8 October 2005. -/
def oldDirectivesRepealed : Date := ⟨2005, 10, 8⟩

/-- Arts. 17 and 19: the old Directives were repealed on the day this Regulation entered into
    force, so there is no gap. -/
theorem art17_no_gap : oldDirectivesRepealed = entryIntoForce := rfl

/-- Regulation (EU) 2026/405, Art. 37: publication in the Official Journal (OJ L, 2026/405,
    2.3.2026), the starting point of its entry into force. -/
def reg2026_405Published : Date := ⟨2026, 3, 2⟩

/-- Regulation (EU) 2026/405, Art. 37: entry into force on 22 March 2026. -/
def reg2026_405InForce : Date := ⟨2026, 3, 22⟩

/-- Regulation (EU) 2026/405, Art. 37: "the twentieth day following that of its publication",
    computed with the Official Journal module. -/
theorem reg2026_405_inForce :
    EuLaw.Institutions.OfficialJournal.entryIntoForce reg2026_405Published none
      = reg2026_405InForce := by decide

/-- Regulation (EU) 2026/405, Art. 35: Regulation 648/2004 is repealed with effect from
    23 September 2029 (also the date of application of Regulation 2026/405, Art. 37). -/
def repealDate : Date := ⟨2029, 9, 23⟩

/-- Regulation (EU) 2026/405, Art. 36(2): end of the one-year transitional period. -/
def transitionalEnd : Date := ⟨2030, 9, 23⟩

/-- Arts. 19 and 17 here, Art. 35 of Regulation 2026/405: Regulation 648/2004 applies on `d`. -/
def applicable (d : Date) : Bool := decide (entryIntoForce ≤ d) && decide (d < repealDate)

/-- The regime governing a placing on the market, by date (Art. 17, Art. 19; Arts. 35 to 37 of
    Regulation 2026/405). -/
inductive Regime where
  /-- Directives 73/404/EEC and others, repealed by Art. 17. -/
  | oldDirectives
  /-- This Regulation. -/
  | reg648
  /-- Regulation (EU) 2026/405 (with the transitional rule of its Art. 36(2)). -/
  | reg2026_405
  deriving DecidableEq, Repr

/-- Art. 19 and Art. 35 of Regulation 2026/405: the regime governing a placing on `d`. -/
def regimeOn (d : Date) : Regime :=
  if d < entryIntoForce then .oldDirectives
  else if d < repealDate then .reg648
  else .reg2026_405

/-- Arts. 19 and 35 of Regulation 2026/405: `applicable` coincides with the `reg648` regime. -/
theorem applicable_iff_regime (d : Date) : applicable d = true ↔ regimeOn d = .reg648 := by
  have e1 : entryIntoForce ≤ d ↔ ¬ d < entryIntoForce := by
    show entryIntoForce.toDays ≤ d.toDays ↔ ¬ d.toDays < entryIntoForce.toDays
    omega
  unfold applicable regimeOn
  by_cases h1 : d < entryIntoForce <;> by_cases h2 : d < repealDate <;> simp [e1, h1, h2]

/-- Regulation 2026/405, Art. 36: whether a detergent or surfactant compliant with Regulation
    648/2004 as applicable on 22 September 2029 (`compliant`), placed on the market on `placed`,
    may be made available on `d`. (1) Placed before 23 September 2029: indefinitely.
    (2) Placed after 22 September 2029 and before 23 September 2030: until 23 September 2030. -/
def mayBeMadeAvailable (compliant : Bool) (placed d : Date) : Bool :=
  compliant &&
    (decide (placed < repealDate) ||
      (decide (placed < transitionalEnd) && decide (d ≤ transitionalEnd)))

/-- Regulation 2026/405, Art. 36(1): stock placed before the repeal stays available for ever. -/
theorem stock_indefinite (placed d : Date) (h : placed < repealDate) :
    mayBeMadeAvailable true placed d = true := by
  simp [mayBeMadeAvailable, h]

/-- Regulation 2026/405, Art. 36(2): products placed from 23 September 2029 under the old rules
    are no longer available after 23 September 2030. -/
theorem transitional_ends (c : Bool) (placed d : Date) (hp : ¬ placed < repealDate)
    (hd : ¬ d ≤ transitionalEnd) : mayBeMadeAvailable c placed d = false := by
  simp [mayBeMadeAvailable, hp, hd]

/-! ## Manufacturer (Arts. 2(10) and 3(2)) -/

/-- Art. 2(10): roles in the supply chain. -/
inductive Role where
  | producer
  | importer
  /-- A packager working for his own account. -/
  | ownAccountPackager
  /-- A person changing the characteristics of the product. -/
  | changesCharacteristics
  /-- A person creating or changing the labelling. -/
  | changesLabelling
  /-- A distributor; `changes` says whether he changes characteristics, labelling or packaging. -/
  | distributor (changes : Bool)
  deriving DecidableEq, Repr

/-- Art. 2(10): who is deemed a manufacturer. A distributor acting as an importer has the
    `importer` role. -/
def isManufacturer : Role → Bool
  | .distributor changes => changes
  | _ => true

/-- Art. 2(10): a pure distributor is not a manufacturer. -/
theorem pure_distributor (r : Role) (h : r = .distributor false) : isManufacturer r = false := by
  subst h; rfl

/-! ## Biodegradability (Art. 4, Annexes II and III) -/

/-- Annex III: the ultimate biodegradability test methods (points A.1 to A.6 and B.1, B.2). -/
inductive UltimateMethod where
  /-- A.1, EN ISO 14593:1999, CO2 headspace test (reference method). -/
  | isoCO2Headspace
  /-- A.2, Directive 67/548 Annex V.C.4-C, modified Sturm. -/
  | modifiedSturm
  /-- A.3, Annex V.C.4-E, closed bottle. -/
  | closedBottle
  /-- A.4, Annex V.C.4-D, manometric respirometry. -/
  | manometricRespirometry
  /-- A.5, Annex V.C.4-F, MITI. -/
  | miti
  /-- A.6, ISO 10708:1997, two-phase closed bottle. -/
  | iso10708
  /-- B.1, Annex V.C.4-A, DOC die-away. -/
  | docDieAway
  /-- B.2, Annex V.C.4-B, modified OECD screening (DOC die-away). -/
  | modifiedOecdScreening
  deriving DecidableEq, Repr

/-- Annex III, point B: the two DOC die-away methods. -/
def UltimateMethod.partB : UltimateMethod → Bool
  | .docDieAway | .modifiedOecdScreening => true
  | _ => false

/-- Annex III, point A: the reference method is EN ISO 14593:1999. -/
def UltimateMethod.isReference (m : UltimateMethod) : Bool := m == .isoCO2Headspace

/-- Annex III: pass mark in basis points, at least 60 % (point A) or at least 70 % (point B). -/
def passMarkBp (m : UltimateMethod) : Nat := if m.partB then 7000 else 6000

/-- Annex III: the test window, 28 days. -/
def testWindowDays : Nat := 28

/-- Annex III: one ultimate biodegradation test result. -/
structure UltimateTest where
  method : UltimateMethod
  /-- Mineralisation level reached, in basis points (60 % = 6000). -/
  levelBp : Nat
  /-- Day on which that level was reached. -/
  days : Nat
  /-- Pre-adaptation was used (not allowed). -/
  preAdapted : Bool := false
  /-- Point B only: the choice of the method was appropriately justified and confirmed. -/
  justified : Bool := false
  deriving DecidableEq, Repr

/-- Annex III: the test shows ultimate biodegradability. -/
def UltimateTest.passes (t : UltimateTest) : Bool :=
  !t.preAdapted && decide (t.days ≤ testWindowDays) && decide (passMarkBp t.method ≤ t.levelBp)
    && (!t.method.partB || t.justified)

/-- Annex III, point A: for a point A method, a valid test passes exactly at 60 % or more. -/
theorem passes_partA_iff (t : UltimateTest) (hA : t.method.partB = false)
    (hp : t.preAdapted = false) (hd : t.days ≤ 28) : t.passes = true ↔ 6000 ≤ t.levelBp := by
  simp [UltimateTest.passes, passMarkBp, testWindowDays, hA, hp, hd]

/-- Annex III, point B: for a justified point B method, a valid test passes exactly at 70 %. -/
theorem passes_partB_iff (t : UltimateTest) (hB : t.method.partB = true)
    (hj : t.justified = true) (hp : t.preAdapted = false) (hd : t.days ≤ 28) :
    t.passes = true ↔ 7000 ≤ t.levelBp := by
  simp [UltimateTest.passes, passMarkBp, testWindowDays, hB, hj, hp, hd]

/-- Annex III: a higher mineralisation level never turns a pass into a failure. -/
theorem passes_mono (t : UltimateTest) (k : Nat) (h : t.passes = true) :
    ({ t with levelBp := t.levelBp + k } : UltimateTest).passes = true := by
  simp only [UltimateTest.passes, Bool.and_eq_true, decide_eq_true_eq] at h ⊢
  obtain ⟨⟨⟨h1, h2⟩, h3⟩, h4⟩ := h
  exact ⟨⟨⟨h1, h2⟩, by omega⟩, h4⟩

/-- Annex III: pre-adaptation is not to be used, so a pre-adapted test never passes. -/
theorem preAdapted_fails (t : UltimateTest) (h : t.preAdapted = true) : t.passes = false := by
  simp [UltimateTest.passes, h]

/-- Annex III: a level reached after day 28 does not count. -/
theorem late_fails (t : UltimateTest) (h : 28 < t.days) : t.passes = false := by
  have : ¬ t.days ≤ testWindowDays := by unfold testWindowDays; omega
  simp [UltimateTest.passes, this]

/-- Annex III: the pass mark is never below 60 %. -/
theorem passMark_ge (m : UltimateMethod) : 6000 ≤ passMarkBp m := by
  unfold passMarkBp; split <;> omega

/-- Annex III: no test passes below 60 %, whatever the method. -/
theorem below_sixty_fails (t : UltimateTest) (h : t.levelBp < 6000) : t.passes = false := by
  have := passMark_ge t.method
  have : ¬ passMarkBp t.method ≤ t.levelBp := by omega
  simp [UltimateTest.passes, this]

/-- Annex III (counterexample to a single threshold): 65 % passes in the reference test but
    fails in a justified DOC die-away test. -/
theorem partB_stricter :
    UltimateTest.passes ⟨.isoCO2Headspace, 6500, 28, false, false⟩ = true ∧
    UltimateTest.passes ⟨.docDieAway, 6500, 28, false, true⟩ = false := by decide

/-- Annex II: pass mark for primary biodegradability, at least 80 %. -/
def primaryPassMarkBp : Nat := 8000

/-- Annex II: primary biodegradability is met. -/
def primaryPasses (levelBp : Nat) : Bool := decide (primaryPassMarkBp ≤ levelBp)

/-! ## Disinfectant exemption (Art. 3(1)) -/

/-- Art. 3(1)(a) to (c): status of an active substance under Directive 98/8/EC. -/
inductive BiocideStatus where
  /-- (a) listed in Annex I or IA. -/
  | listed
  /-- (b) constituent of a biocidal product authorised under Art. 15(1) or (2). -/
  | authorisedProduct
  /-- (c) constituent of a product under the transitional measures or the work programme. -/
  | transitional
  /-- None of these. -/
  | none
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4: the facts about one surfactant of a detergent. -/
structure Surfactant where
  /-- Annex III results held under Art. 9(1). -/
  ultimateTests : List UltimateTest
  /-- Annex II primary biodegradability, basis points. -/
  primaryBp : Nat
  /-- Art. 3(1): an active substance within the meaning of Directive 98/8/EC. -/
  activeSubstance : Bool := false
  /-- Art. 3(1): product-type of the biocidal use, if any (Annex V to Regulation 528/2012). -/
  biocidalUse : Option Biocides.ProductType := none
  /-- Art. 3(1)(a) to (c). -/
  biocideStatus : BiocideStatus := .none
  /-- Art. 4(2): used only in industrial or institutional detergents (Art. 2(12)). -/
  industrialOrInstitutional : Bool := false
  deriving Repr

/-- Art. 3(1): the surfactant is exempt from Annexes II, III, IV and VIII as a disinfectant. -/
def Surfactant.exemptDisinfectant (s : Surfactant) : Bool :=
  s.activeSubstance &&
    (match s.biocidalUse with
     | some pt => pt.mainGroup == .disinfectants
     | none => false) &&
    s.biocideStatus != .none

/-- Annex III and Art. 9(1): one passing result suffices. -/
def Surfactant.ultimatePass (s : Surfactant) : Bool := s.ultimateTests.any (·.passes)

/-- Art. 4: the outcome for a surfactant. -/
inductive Art4Status where
  /-- Art. 3(1): exempt disinfectant (labelled as a disinfectant under Annex VII A). -/
  | exemptDisinfectant
  /-- Art. 4(1): passes Annex III, no further limitation relating to biodegradability. -/
  | free
  /-- Art. 4(2): fails Annex III, derogation may be requested. -/
  | derogationRoute
  /-- Art. 4(3): primary biodegradability below Annex II, no derogation. -/
  | noDerogation
  /-- Art. 4(2): fails Annex III in a detergent that is not industrial or institutional. -/
  | barred
  deriving DecidableEq, Repr

/-- Arts. 3(1) and 4: classification of a surfactant. -/
def art4Status (s : Surfactant) : Art4Status :=
  if s.exemptDisinfectant then .exemptDisinfectant
  else if s.ultimatePass then .free
  else if !primaryPasses s.primaryBp then .noDerogation
  else if !s.industrialOrInstitutional then .barred
  else .derogationRoute

/-- Art. 4(3): below 80 % primary biodegradability, a non-exempt failing surfactant cannot get
    a derogation. -/
theorem art4_3 (s : Surfactant) (he : s.exemptDisinfectant = false)
    (hu : s.ultimatePass = false) (hp : s.primaryBp < 8000) :
    art4Status s = .noDerogation := by
  have h8 : ¬ 8000 ≤ s.primaryBp := by omega
  have : primaryPasses s.primaryBp = false := by
    simp [primaryPasses, primaryPassMarkBp, h8]
  simp [art4Status, he, hu, this]

/-- Art. 4(1): a surfactant passing Annex III is free (unless already exempt). -/
theorem art4_1 (s : Surfactant) (hu : s.ultimatePass = true) :
    art4Status s = .free ∨ art4Status s = .exemptDisinfectant := by
  unfold art4Status
  by_cases he : s.exemptDisinfectant <;> simp [he, hu]

/-! ## Derogations (Arts. 5 and 6, Annexes V and VI) -/

/-- Art. 6(2): requests for surfactants in use on 8 October 2005 must be made within two years
    of that date (Art. 3(2)(c) of Regulation 1182/71: 8 October 2007). -/
def derogationRequestDeadline : Date := ⟨2007, 10, 8⟩

/-- Art. 6(2): the deadline is two years from entry into force, as computed by Regulation
    1182/71. -/
theorem derogationRequestDeadline_eq :
    Date.ofDays ((Period.years 2).lastDay entryIntoForce) = derogationRequestDeadline := by
  decide

/-- Art. 6(1): the criteria for granting a derogation. -/
structure Art6Criteria where
  /-- Use in low-dispersive rather than wide-dispersive applications. -/
  lowDispersive : Bool
  /-- Use in specific industrial and/or institutional applications only. -/
  specificIIOnly : Bool
  /-- Risk from volume and pattern of use small compared to socio-economic benefits. -/
  riskSmall : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1): all three criteria favour a derogation (the decision itself is taken by the
    Commission under Art. 12(2) and is an input). -/
def Art6Criteria.allMet (c : Art6Criteria) : Bool := c.lowDispersive && c.specificIIOnly && c.riskSmall

/-- Art. 5(1): a Member State fee, in cents, does not exceed the cost of processing. -/
def feeLawful (feeCents costCents : Nat) : Bool := decide (feeCents ≤ costCents)

/-- Art. 5(3): the competent authority asks for further information within three months of
    receiving the application. -/
def infoRequestDeadline (hol : List Date) (received : Date) : Date :=
  periodEndDate hol received (.months 3)

/-- Art. 5(3): evaluation and information of the Commission within six months of receiving the
    complete application (the period starts once the dossier is complete). -/
def evaluationDeadline (hol : List Date) (complete : Date) : Date :=
  periodEndDate hol complete (.months 6)

/-- Art. 5(3): the further information must be provided within 12 months (of the request). -/
def infoSupplyDeadline (hol : List Date) (requested : Date) : Date :=
  periodEndDate hol requested (.months 12)

/-- Art. 5(3): the application is valid unless requested information was not supplied within
    12 months; an invalid application loses the benefit of Art. 6(2). -/
def applicationValid (hol : List Date) (requested : Option Date) (supplied : Option Date)
    (asOf : Date) : Bool :=
  match requested, supplied with
  | none, _ => true
  | some r, none => decide (asOf ≤ infoSupplyDeadline hol r)
  | some r, some s => decide (s ≤ infoSupplyDeadline hol r)

/-- Art. 5(1) and (2): the application is sent to the competent authority and to the Commission
    with a technical file (Annex III results and the Annex II and IV information). -/
def applicationComplete (toAuthority toCommission technicalFile : Bool) : Bool :=
  toAuthority && toCommission && technicalFile

/-- Arts. 5(4) and 6(3): the Commission decides (grants or refuses) within 12 months of the
    Member State's evaluation, or 18 months in the case of Art. 5(4) and (6) of Decision
    1999/468/EC (`referral`). -/
def commissionDeadline (hol : List Date) (evaluationReceived : Date) (referral : Bool) : Date :=
  periodEndDate hol evaluationReceived (.months (if referral then 18 else 12))

/-- Art. 15(2): a safeguard decision is taken within ninety days. -/
def safeguardDeadline (hol : List Date) (informed : Date) : Date :=
  periodEndDate hol informed (.days 90)

/-- Helper for Arts. 5 and 6: a period in months ends on or after its start. -/
theorem le_periodEndDate_months (hol : List Date) {d : Date} (hd : d.Valid) (n : Nat) :
    d ≤ periodEndDate hol d (.months n) := by
  show d.toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2]
  have h1 := lastDay_le_periodEnd hol d (.months n)
  have h2 := Date.toDays_le_addMonths hd n
  simp only [Period.lastDay] at h1
  omega

/-- Helper for Arts. 5, 6 and 15: a later start never brings a deadline forward. -/
theorem periodEndDate_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) (p : Period) : periodEndDate hol a p ≤ periodEndDate hol b p := by
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact periodEnd_mono ha hb h hol p

/-- Art. 5(3): the evaluation deadline is not before the complete application. -/
theorem evaluation_after_complete (hol : List Date) {d : Date} (hd : d.Valid) :
    d ≤ evaluationDeadline hol d := le_periodEndDate_months hol hd 6

/-- Arts. 5(4) and 6(3): the Commission deadline is not before the evaluation. -/
theorem commission_after_evaluation (hol : List Date) {d : Date} (hd : d.Valid) (r : Bool) :
    d ≤ commissionDeadline hol d r := le_periodEndDate_months hol hd _

/-- Art. 6(3): the transitional period after a refusal ends at most two years from the date
    of the Commission's decision. -/
def phaseOutLawful (decision phaseOutEnd : Date) : Bool :=
  decide (phaseOutEnd.toDays ≤ (Period.years 2).lastDay decision)

/-- Arts. 5 and 6: the state of a derogation for a surfactant. -/
inductive DerogationState where
  /-- No request. -/
  | none
  /-- Art. 6(2): request pending, made on `requested`; `inUse2005` if the surfactant was in use
      on 8 October 2005; `valid` per Art. 5(3). -/
  | pending (requested : Date) (inUse2005 : Bool) (valid : Bool)
  /-- Art. 5(4) and (5): derogation granted, limited in time to `untilDate` if any. -/
  | granted (untilDate : Option Date)
  /-- Art. 6(3): refused on `decision`, with a transitional period ending on `phaseOutEnd`. -/
  | refused (decision : Date) (phaseOutEnd : Option Date)
  deriving DecidableEq, Repr

/-- Arts. 4 to 6: the surfactant may be placed on the market on `d`. -/
def surfactantMayBePlaced (s : Surfactant) (st : DerogationState) (d : Date) : Bool :=
  match art4Status s with
  | .exemptDisinfectant | .free => true
  | .noDerogation | .barred => false
  | .derogationRoute =>
    match st with
    | .none => false
    | .pending req inUse valid => inUse && valid && decide (req ≤ derogationRequestDeadline)
    | .granted none => true
    | .granted (some u) => decide (d ≤ u)
    | .refused _ none => false
    | .refused dec (some e) => phaseOutLawful dec e && decide (d ≤ e)

/-- Art. 4(1): a surfactant passing Annex III may be placed whatever the derogation state. -/
theorem free_any_state (s : Surfactant) (hu : s.ultimatePass = true) (st : DerogationState)
    (d : Date) : surfactantMayBePlaced s st d = true := by
  rcases art4_1 s hu with h | h <;> simp [surfactantMayBePlaced, h]

/-- Art. 4(2): a failing surfactant in a consumer detergent is never placed (no derogation
    route), whatever the derogation state. -/
theorem consumer_barred (s : Surfactant) (he : s.exemptDisinfectant = false)
    (hu : s.ultimatePass = false) (hi : s.industrialOrInstitutional = false)
    (st : DerogationState) (d : Date) : surfactantMayBePlaced s st d = false := by
  unfold surfactantMayBePlaced art4Status
  by_cases hp : primaryPasses s.primaryBp <;> simp [he, hu, hi, hp]

/-- Art. 6(2): a late request (after 8 October 2007) gives no interim right. -/
theorem late_request_no_interim (s : Surfactant) (req d : Date) (b v : Bool)
    (h : derogationRequestDeadline < req) :
    surfactantMayBePlaced s (.pending req b v) d = true →
      art4Status s ≠ .derogationRoute := by
  intro hm hs
  have : ¬ req ≤ derogationRequestDeadline := by
    show ¬ req.toDays ≤ derogationRequestDeadline.toDays
    have : derogationRequestDeadline.toDays < req.toDays := h
    omega
  simp [surfactantMayBePlaced, hs, this] at hm

/-- Annex V: the industrial applications of the derogation in force. -/
inductive IndustrialUse where
  | bottleWashing
  | cleaningInPlace
  | metalCleaning
  deriving DecidableEq, Repr

/-- Art. 5(6) and Annex V: an entry of the list of surfactants that obtained a derogation. -/
structure AnnexVEntry where
  name : String
  cas : String
  uses : List IndustrialUse
  untilDate : Date
  deriving Repr

/-- Annex V (as replaced by Regulation 551/2009): the single entry. -/
def annexV : List AnnexVEntry :=
  [⟨"Alcohols, Guerbet, C16-20, ethoxylated, n-butyl ether (7-8EO)", "147993-59-7",
    [.bottleWashing, .cleaningInPlace, .metalCleaning], ⟨2019, 6, 27⟩⟩]

/-- Art. 6(4) and Annex VI: the list of banned or restricted surfactants is empty. -/
def annexVI : List String := []

/-- Annex V: the derogation covers surfactant `cas` for use `u` on `d`. -/
def annexVAllows (cas : String) (u : IndustrialUse) (d : Date) : Bool :=
  annexV.any (fun e => e.cas == cas && e.uses.contains u && decide (d ≤ e.untilDate))

/-- Annex V: the only derogation expired on 27 June 2019, so none applies afterwards. -/
theorem annexV_spent (cas : String) (u : IndustrialUse) (d : Date)
    (h : (⟨2019, 6, 27⟩ : Date).toDays < d.toDays) : annexVAllows cas u d = false := by
  have : ¬ d ≤ (⟨2019, 6, 27⟩ : Date) := by
    show ¬ d.toDays ≤ (⟨2019, 6, 27⟩ : Date).toDays
    omega
  simp [annexVAllows, annexV, this]

/-! ## Phosphorus (Art. 4a, Annex VIa, Arts. 14 and 16) -/

/-- Art. 2(1), (1a) and (1b): the purpose of a detergent relevant to Annex VIa. -/
inductive Purpose where
  | laundry
  | automaticDishwasher
  | other
  deriving DecidableEq, Repr

/-- Art. 2(1): a detergent, with the facts used by Annexes VIa and VII. -/
structure Detergent where
  purpose : Purpose
  /-- Art. 2(1a) and (1b): placed on the market for use by non-professionals (public
      laundrettes included). -/
  forNonProfessionals : Bool
  deriving DecidableEq, Repr

/-- Art. 2(1a): consumer laundry detergent. -/
def Detergent.consumerLaundry (x : Detergent) : Bool :=
  x.purpose == .laundry && x.forNonProfessionals

/-- Art. 2(1b): consumer automatic dishwasher detergent. -/
def Detergent.consumerDishwasher (x : Detergent) : Bool :=
  x.purpose == .automaticDishwasher && x.forNonProfessionals

/-- Annex VIa, point 1: start date for consumer laundry detergents, 30 June 2013. -/
def laundryLimitDate : Date := ⟨2013, 6, 30⟩

/-- Annex VIa, point 2: start date for consumer automatic dishwasher detergents,
    1 January 2017. -/
def dishwasherLimitDate : Date := ⟨2017, 1, 1⟩

/-- Annex VIa: the limit (milligrams of total phosphorus per dose, banned at or above) and the
    date from which it applies, if any. -/
def phosphorusLimit (x : Detergent) : Option (Nat × Date) :=
  if x.consumerLaundry then some (500, laundryLimitDate)
  else if x.consumerDishwasher then some (300, dishwasherLimitDate)
  else none

/-- Art. 4a and Annex VIa: a detergent with `pMg` milligrams of total phosphorus in the
    relevant dose may be placed on the market on `placed`. -/
def phosphorusCompliant (x : Detergent) (pMg : Nat) (placed : Date) : Bool :=
  match phosphorusLimit x with
  | none => true
  | some (lim, start) => decide (placed < start) || decide (pMg < lim)

/-- Annex VIa, point 1: exactly 0,5 g is already banned from 30 June 2013. -/
theorem laundry_at_limit_banned (x : Detergent) (h : x.consumerLaundry = true) (d : Date)
    (hd : laundryLimitDate ≤ d) : phosphorusCompliant x 500 d = false := by
  have : ¬ d < laundryLimitDate := by
    show ¬ d.toDays < laundryLimitDate.toDays
    have : laundryLimitDate.toDays ≤ d.toDays := hd
    omega
  simp [phosphorusCompliant, phosphorusLimit, h, this]

/-- Annex VIa, point 2: exactly 0,3 g is banned from 1 January 2017. -/
theorem dishwasher_at_limit_banned (x : Detergent) (h : x.consumerDishwasher = true) (d : Date)
    (hd : dishwasherLimitDate ≤ d) : phosphorusCompliant x 300 d = false := by
  have hl : x.consumerLaundry = false := by
    simp only [Detergent.consumerDishwasher, Detergent.consumerLaundry, Bool.and_eq_true,
      beq_iff_eq] at h ⊢
    simp [h.1]
  have : ¬ d < dishwasherLimitDate := by
    show ¬ d.toDays < dishwasherLimitDate.toDays
    have : dishwasherLimitDate.toDays ≤ d.toDays := hd
    omega
  simp [phosphorusCompliant, phosphorusLimit, h, hl, this]

/-- Annex VIa: less phosphorus never breaks compliance. -/
theorem phosphorus_mono (x : Detergent) {p q : Nat} (h : q ≤ p) (d : Date)
    (hc : phosphorusCompliant x p d = true) : phosphorusCompliant x q d = true := by
  unfold phosphorusCompliant at *
  split at hc
  · simp
  · rename_i lim start heq
    simp only [Bool.or_eq_true, decide_eq_true_eq] at hc ⊢
    rcases hc with hc | hc
    · exact Or.inl hc
    · exact Or.inr (by omega)

/-- Art. 4a: before the Annex VIa date, any phosphorus content is allowed. -/
theorem phosphorus_before_date (x : Detergent) (lim : Nat) (start d : Date)
    (hl : phosphorusLimit x = some (lim, start)) (hd : d < start) (p : Nat) :
    phosphorusCompliant x p d = true := by
  simp [phosphorusCompliant, hl, hd]

/-- Arts. 4a and 14(2): detergents not listed in Annex VIa have no Union phosphorus limit. -/
theorem other_unlimited (x : Detergent) (h1 : x.consumerLaundry = false)
    (h2 : x.consumerDishwasher = false) (p : Nat) (d : Date) :
    phosphorusCompliant x p d = true := by
  simp [phosphorusCompliant, phosphorusLimit, h1, h2]

/-- Annex VIa: the dishwasher limit is stricter and applies later than the laundry limit. -/
theorem dishwasher_stricter_later : 300 < 500 ∧ laundryLimitDate < dishwasherLimitDate := by
  decide

/-- Annex VII B: a detergent is heavy-duty unless the manufacturer's claims predominantly
    promote fabric care. -/
def heavyDuty (predominantlyFabricCare : Bool) : Bool := !predominantlyFabricCare

/-- Annex VII B: standard washing machine load in grams of dry fabric, 4,5 kg (heavy-duty)
    or 2,5 kg (light-duty). -/
def standardLoadGrams (heavy : Bool) : Nat := if heavy then 4500 else 2500

/-- Annex VII B: medium water hardness, 2,5 millimoles CaCO3 per litre, in micromoles. -/
def mediumHardnessMicromol : Nat := 2500

/-- Annex VII B: the standard dishwasher is fully loaded with 12 place settings. -/
def dishwasherPlaceSettings : Nat := 12

/-- Annex VIa, point 1, and Annex VII B: soiling level of the dose to which the laundry limit is
    applied. -/
inductive Soiling where
  | normallySoiled
  | lightlySoiled
  deriving DecidableEq, Repr

/-- Annex VIa, point 1: heavy-duty detergents are measured for normally soiled fabrics,
    detergents for delicate fabrics for lightly soiled fabrics (hard water in both cases). -/
def referenceSoiling (heavy : Bool) : Soiling := if heavy then .normallySoiled else .lightlySoiled

/-- Annex VIa, point 1: phosphorus in a dose of `doseG` grams of a product containing
    `mgPerKg` mg of phosphorus per kg is below `limMg` (compared without division). -/
def doseBelow (mgPerKg doseG limMg : Nat) : Bool := decide (mgPerKg * doseG < limMg * 1000)

/-- Art. 14: 19 March 2012, the reference date for national phosphate rules. -/
def art14Date : Date := ⟨2012, 3, 19⟩

/-- Art. 14(3): existing national measures are reported by 30 September 2012. -/
def art14ReportDeadline : Date := ⟨2012, 9, 30⟩

/-- Art. 14(4): end of the window for new national dishwasher rules, 31 December 2016. -/
def art14WindowEnd : Date := ⟨2016, 12, 31⟩

/-- Art. 14(2): a Member State may maintain or lay down phosphate rules for detergents with no
    Annex VIa restriction, if justified and with feasible alternatives available. -/
def nationalRuleUnlisted (x : Detergent) (justified alternatives : Bool) : Bool :=
  (phosphorusLimit x).isNone && justified && alternatives

/-- Art. 14(3): a national rule in force on 19 March 2012 for a detergent whose Annex VIa
    restriction is not yet applicable may remain in force on `d`, until the Annex VIa date. -/
def existingRuleMayRemain (x : Detergent) (inForceOnRefDate : Bool) (d : Date) : Bool :=
  match phosphorusLimit x with
  | none => false
  | some (_, start) => inForceOnRefDate && decide (d < start)

/-- Art. 14(4): a new national rule implementing point 2 of Annex VIa, adopted on `adopted`. -/
def newDishwasherRuleAllowed (x : Detergent) (adopted : Date) (justified alternatives : Bool) :
    Bool :=
  x.consumerDishwasher && decide (art14Date ≤ adopted) && decide (adopted ≤ art14WindowEnd)
    && justified && alternatives

/-- Art. 16(1): thorough assessment due by 31 December 2014. -/
def art16AssessmentDeadline : Date := ⟨2014, 12, 31⟩

/-- Art. 16(2): legislative proposal, if any, by 1 July 2015. -/
def art16ProposalDeadline : Date := ⟨2015, 7, 1⟩

/-- Art. 16(2): Parliament and Council decision, if any, by 31 December 2016. -/
def art16DecisionDeadline : Date := ⟨2016, 12, 31⟩

/-- Art. 16(2): the dishwasher limit applies unless Parliament and Council decided otherwise. -/
def dishwasherLimitApplies (decidedOtherwise : Bool) : Bool := !decidedOtherwise

/-- Art. 16 and Annex VIa: the review steps come in order, before the dishwasher limit date;
    the Art. 14(4) window closes on the Art. 16(2) decision deadline. -/
theorem art16_order :
    art16AssessmentDeadline < art16ProposalDeadline ∧
    art16ProposalDeadline < art16DecisionDeadline ∧
    art16DecisionDeadline < dishwasherLimitDate ∧
    art14WindowEnd = art16DecisionDeadline := by decide

/-! ## Labelling (Art. 11, Annex VII) -/

/-- Annex VII A: the four weight percentage bands. -/
inductive Band where
  /-- Less than 5 %. -/
  | lt5
  /-- 5 % or over but less than 15 %. -/
  | from5to15
  /-- 15 % or over but less than 30 %. -/
  | from15to30
  /-- 30 % and more. -/
  | from30
  deriving DecidableEq, Repr

/-- Annex VII A: order of the bands. -/
def Band.rank : Band → Nat
  | .lt5 => 0 | .from5to15 => 1 | .from15to30 => 2 | .from30 => 3

/-- Annex VII A: band of a concentration in mg/kg (5 % = 50 000). -/
def bandOf (ppm : Nat) : Band :=
  if ppm < 50000 then .lt5
  else if ppm < 150000 then .from5to15
  else if ppm < 300000 then .from15to30
  else .from30

/-- Annex VII A: a higher concentration is never in a lower band. -/
theorem bandOf_mono {a b : Nat} (h : a ≤ b) : (bandOf a).rank ≤ (bandOf b).rank := by
  unfold bandOf
  by_cases h1 : a < 50000 <;> by_cases h2 : a < 150000 <;> by_cases h3 : a < 300000 <;>
    by_cases h4 : b < 50000 <;> by_cases h5 : b < 150000 <;> by_cases h6 : b < 300000 <;>
    simp [h1, h2, h3, h4, h5, h6, Band.rank] <;> omega

/-- Annex VII A: the band boundaries are included in the upper band. -/
theorem band_boundaries :
    bandOf 49999 = .lt5 ∧ bandOf 50000 = .from5to15 ∧ bandOf 149999 = .from5to15 ∧
    bandOf 150000 = .from15to30 ∧ bandOf 299999 = .from15to30 ∧ bandOf 300000 = .from30 := by
  decide

/-- Annex VII A: the constituents named on the label. -/
inductive Constituent where
  | phosphates | phosphonates | anionicSurfactants | cationicSurfactants
  | amphotericSurfactants | nonIonicSurfactants | oxygenBleach | chlorineBleach
  | edta | nta | phenols | paradichlorobenzene | aromaticHydrocarbons
  | aliphaticHydrocarbons | halogenatedHydrocarbons | soap | zeolites | polycarboxylates
  | enzymes | disinfectants | opticalBrighteners | perfumes
  | preservationAgents
  | allergenicFragrance
  | other
  deriving DecidableEq, Repr

/-- Annex VII A, first list: the eighteen constituents declared by band above 0,2 %. -/
def Constituent.banded : Constituent → Bool
  | .phosphates | .phosphonates | .anionicSurfactants | .cationicSurfactants
  | .amphotericSurfactants | .nonIonicSurfactants | .oxygenBleach | .chlorineBleach
  | .edta | .nta | .phenols | .paradichlorobenzene | .aromaticHydrocarbons
  | .aliphaticHydrocarbons | .halogenatedHydrocarbons | .soap | .zeolites
  | .polycarboxylates => true
  | _ => false

/-- Annex VII A, second list and preservation agents: listed whatever their concentration. -/
def Constituent.alwaysListed : Constituent → Bool
  | .enzymes | .disinfectants | .opticalBrighteners | .perfumes | .preservationAgents => true
  | _ => false

/-- Annex VII A: the label entry for a constituent. -/
inductive LabelEntry where
  /-- Declared with its weight band. -/
  | band (b : Band)
  /-- Named without a band. -/
  | named
  deriving DecidableEq, Repr

/-- Annex VII A: threshold for banded constituents, 0,2 % (2 000 mg/kg), exceeded. -/
def bandThreshold : Nat := 2000

/-- Annex VII A: threshold for allergenic fragrances, 0,01 % (100 mg/kg), exceeded (adaptable
    under Art. 13(3)). -/
def allergenThreshold : Nat := 100

/-- Annex VII A: what the packaging states for constituent `c` at `ppm` mg/kg. -/
def labelEntry (c : Constituent) (ppm : Nat) : Option LabelEntry :=
  if c.banded then (if bandThreshold < ppm then some (.band (bandOf ppm)) else none)
  else if c.alwaysListed then (if 0 < ppm then some .named else none)
  else if c == .allergenicFragrance then (if allergenThreshold < ppm then some .named else none)
  else none

/-- Annex VII A: a banded constituent at or below 0,2 % is not declared. -/
theorem banded_below_threshold (c : Constituent) (h : c.banded = true) (ppm : Nat)
    (hp : ppm ≤ 2000) : labelEntry c ppm = none := by
  have : ¬ bandThreshold < ppm := by unfold bandThreshold; omega
  simp [labelEntry, h, this]

/-- Annex VII A: the bands only start above 0,2 %, so "less than 5 %" means from 0,2 % to
    under 5 % on the label. -/
theorem lt5_example : labelEntry .anionicSurfactants 2001 = some (.band .lt5) ∧
    labelEntry .anionicSurfactants 2000 = none := by decide

/-- Annex VII A, last paragraph: the content labelling is required on the packaging unless the
    detergent is industrial or institutional, not made available to the general public, and
    equivalent information is given in technical or safety data sheets. -/
def annexVIIARequired (generalPublic equivalentDataSheets : Bool) : Bool :=
  generalPublic || !equivalentDataSheets

/-- Annex VII C: the data sheet bands. -/
inductive SheetBand where
  /-- 10 % or more. -/
  | from10
  /-- 1 % or over, but less than 10 %. -/
  | from1to10
  /-- 0,1 % or over, but less than 1 %. -/
  | from01to1
  /-- Less than 0,1 %. -/
  | lt01
  deriving DecidableEq, Repr

/-- Annex VII C: data sheet band of an ingredient at `ppm` mg/kg. -/
def sheetBandOf (ppm : Nat) : SheetBand :=
  if 100000 ≤ ppm then .from10
  else if 10000 ≤ ppm then .from1to10
  else if 1000 ≤ ppm then .from01to1
  else .lt01

/-- Annex VII D: the website ingredient list is required, except for industrial or
    institutional detergents (or surfactants for them) with a technical or safety data sheet. -/
def websiteListRequired (industrialInstitutional dataSheet : Bool) : Bool :=
  !(industrialInstitutional && dataSheet)

/-- Art. 11(2) to (4) and Annex VII: the items on the packaging. -/
structure Label where
  /-- Art. 11(2)(a): name and trade name. -/
  productName : Bool
  /-- Art. 11(2)(b): party responsible for placing on the market, address and telephone. -/
  responsibleParty : Bool
  /-- Art. 11(2)(c): contact for the Art. 9(3) data sheet. -/
  datasheetContact : Bool
  /-- Art. 11(3) and Annex VII A: content declared. -/
  content : Bool
  /-- Art. 11(3): instructions for use and special precautions, if required. -/
  instructions : Bool
  /-- Annex VII A: website address of the ingredient list. -/
  website : Bool
  /-- Art. 11(4) and Annex VII B: dosage information. -/
  dosage : Bool
  deriving DecidableEq, Repr

/-- Art. 11(2) to (4): label complete for a detergent sold to the consumer. -/
def labelComplete (x : Detergent) (l : Label) : Bool :=
  l.productName && l.responsibleParty && l.datasheetContact && l.content && l.instructions
    && l.website && ((!x.consumerLaundry && !x.consumerDishwasher) || l.dosage)

/-- Art. 11(4): dosage information is needed only for the two Annex VIa categories. -/
theorem dosage_only_consumer (x : Detergent) (h1 : x.consumerLaundry = false)
    (h2 : x.consumerDishwasher = false) (l : Label) :
    labelComplete x l = labelComplete x { l with dosage := false } := by
  simp [labelComplete, h1, h2]

/-- Art. 9(3): the data sheet is supplied to medical personnel on request, without delay and
    free of charge. -/
def datasheetDutyMet (supplied withoutDelay : Bool) (feeCents : Nat) : Bool :=
  supplied && withoutDelay && feeCents == 0

/-! ## Delegated acts (Art. 13a) -/

/-- Art. 13a(2): the delegation runs for five years from 19 April 2012. -/
def delegationStart : Date := ⟨2012, 4, 19⟩

/-- Art. 13a(2): the Commission report is due by 19 July 2016. -/
def delegationReportDeadline : Date := ⟨2016, 7, 19⟩

/-- Art. 13a(2): end of the `k`-th five-year period (k = 0 is the first, tacit extensions). -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 13a(5): last day of the objection period, two months from notification, extended by
    two months at the initiative of Parliament or Council. -/
def objectionPeriodEnd (notified : Date) (extended : Bool) : Date :=
  Date.ofDays ((Period.months (if extended then 4 else 2)).lastDay notified)

/-- Art. 13a(5): a delegated act enters into force if no objection is raised within the period
    (or both institutions say early that they will not object). -/
def delegatedActInForce (objection : Bool) : Bool := !objection

/-- Art. 13a(2): the report falls within the first period. -/
theorem delegation_report_in_first_period :
    delegationStart < delegationReportDeadline ∧ delegationReportDeadline < delegationPeriodEnd 0 := by
  decide

/-! ## Placing a detergent on the market -/

/-- Art. 3(1): REACH registration of a surfactant, as other relevant Union legislation
    (Art. 6(1) of Regulation 1907/2006). -/
def reachOk (exempt registered : Bool) (kgPerYear : Nat) : Bool :=
  !REACH.Registration.mustRegister exempt kgPerYear || registered

/-- Arts. 3, 4, 4a: the facts of a placing on the market by a manufacturer. -/
structure Placement where
  detergent : Detergent
  /-- Art. 3(2): manufacturer established within the Community. -/
  established : Bool
  /-- Arts. 4 to 6: the surfactants and their derogation state. -/
  surfactants : List (Surfactant × DerogationState)
  /-- Annex VIa: total phosphorus in the relevant dose, in mg. -/
  phosphorusMg : Nat
  /-- Art. 2(9): date of the placing on the market. -/
  placed : Date

/-- Arts. 3(2), 4, 4a: the placing complies with the rules of this Regulation, whatever the
    date (used by Art. 36 of Regulation 2026/405 for products compliant with this Regulation as
    applicable on 22 September 2029). -/
def compliant648 (p : Placement) : Bool :=
  p.established &&
    p.surfactants.all (fun sd => surfactantMayBePlaced sd.1 sd.2 p.placed) &&
    phosphorusCompliant p.detergent p.phosphorusMg p.placed

/-- Arts. 3(2), 4, 4a and 19: the detergent may be placed on the market under this Regulation
    while it applies. -/
def mayPlace (p : Placement) : Bool := applicable p.placed && compliant648 p

/-- Art. 36 of Regulation 2026/405: a placing compliant with this Regulation, made from
    23 September 2029 to 22 September 2030, may be made available until 23 September 2030. -/
def transitionalPlacementAvailable (p : Placement) (d : Date) : Bool :=
  mayBeMadeAvailable (compliant648 p) p.placed d

/-- Art. 14(1): a Member State may not restrict a compliant detergent on grounds dealt with
    in this Regulation (`groundCovered`); other grounds remain open (and Art. 15 applies). -/
def nationalRestrictionAllowed (compliant groundCovered : Bool) : Bool :=
  !(compliant && groundCovered)

/-- Art. 3(2): a manufacturer established outside the Union cannot place detergents. -/
theorem not_established (p : Placement) (h : p.established = false) : mayPlace p = false := by
  simp [mayPlace, compliant648, h]

/-- Art. 35 of Regulation 2026/405: from 23 September 2029 this Regulation no longer governs
    placing on the market. -/
theorem after_repeal (p : Placement) (h : repealDate ≤ p.placed) : mayPlace p = false := by
  have : ¬ p.placed < repealDate := by
    show ¬ p.placed.toDays < repealDate.toDays
    have : repealDate.toDays ≤ p.placed.toDays := h
    omega
  simp [mayPlace, applicable, this]

end EuLaw.Chemicals.Detergents
