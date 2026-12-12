import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.InternalMarket.Accreditation
import EuLawLean.InternalMarket.LowVoltage

/-!
# Directive 2014/32/EU: Measuring Instruments Directive (MID)

Directive 2014/32/EU of the European Parliament and of the Council of 26 February 2014 on the
harmonisation of the laws of the Member States relating to the making available on the market of
measuring instruments (recast), OJ L 96, 29.3.2014, p. 149,
ELI <http://data.europa.eu/eli/dir/2014/32/oj>, CELEX 32014L0032.

Version used: the consolidated text 02014L0032-20150127, retrieved from CELLAR on 11 December
2026. It includes Commission Delegated Directive (EU) 2015/13 (M1, flowrate conditions of
water meters in Annex III point 1) and the corrigendum C1 (Annex IV). The amending act not yet
consolidated was read on CELLAR in this run: Directive (EU) 2026/706 of 11 March 2026 (OJ L,
2026/706, 20.3.2026) replaces Art. 2(1) (new instruments MI-011, measuring systems for electric
vehicle supply equipment, Annex Va, and MI-012, measuring systems for compressed gas
dispensers, Annex VIIa), amends Annexes I, IV, V and VI, and lays down transitional rules
(its Art. 2), transposition by 10 April 2028 with application from 10 October 2028 (its
Art. 3), early notification of bodies (its Art. 4) and entry into force on the twentieth day
following publication (its Art. 5). Its changes to Annex V, Table 2, touch only the headings
(a temperature column and the row label, now covering DC meters), not the figures; it
replaces Annex IV point 8 with the same three MPEs and leaves Annex IV points 2.1 and 10, Annex V
point 7 and Annex VI point 8 unchanged.

Pending proposals were not checked against their text; none is modelled. CELLAR links no
judgment of the Court of Justice to the Directive; none is relied on.

## Modelled

* Scope (Art. 2(1)), in the original and the 2026 wording, and the instrument-specific
  Annexes III to XII, Va and VIIa.
* Optionality (Art. 3) and free movement (Art. 7(1), (2), (4), (5)), with the transitional
  rules of Art. 50 and of Art. 2 of Directive (EU) 2026/706.
* Annex I: the temperature limits of Table 1 (point 1.3.1, with Art. 7(3)) and the form of the
  scale interval (point 9.5).
* Maximum permissible errors (MPEs): water meters (Annex III points 1, 5, 6, 7.2.2), gas meters
  and volume conversion devices (Annex IV points 2.1, 8), active electrical energy meters
  (Annex V, Table 2), liquids other than water (Annex VII, Table 2), taximeters (Annex IX
  point 7), compressed gas dispensers (Annex VIIa, Table 1).
* Accuracy classes at putting into use (Annex IV point 10, Annex V point 7, Annex VI point 8,
  Art. 7(4)).
* Conformity assessment modules (Art. 17, Annex II) and the procedures each instrument-specific
  Annex lets the manufacturer choose; involvement of a notified body in the production control
  phase; accredited in-house bodies (Art. 30); validity of EU-type and design examination
  certificates (Annex II, Module B point 6 and Module H1 point 4.3).
* CE marking and supplementary metrology marking (Arts. 20 to 22), reusing the CE rules of
  Regulation (EC) No 765/2008 (`Accreditation.CEAffixing`).
* Economic operators (Arts. 8 to 13): retention for 10 years, mandates (reusing the
  `LowVoltage` model, whose Arts. 6 and 7 have the same wording as Arts. 8 and 9 here),
  importer and distributor checks, requalification as manufacturer, identification.
* Safeguard (Arts. 42(7), 43 and 45).
* Dates (Arts. 50 to 53).

Not modelled: definitions not needed by the model (Art. 4), sub-assemblies (Art. 5), language
of information (Art. 6 second paragraph), presumption of conformity and normative documents
(Arts. 14 to 16), technical documentation and declaration of conformity (Arts. 18 and 19),
notified bodies' requirements and procedure (Arts. 23 to 29, 31 to 40) except Art. 30, market
surveillance (Art. 41), compliant instruments presenting a risk (Art. 44), committee and
delegated acts (Arts. 46 to 48), penalties (Art. 49), the qualitative essential requirements of
Annex I, disturbances and durability other than for water meters, the MPEs of thermal energy
meters (formulae), automatic weighing instruments, material measures, dimensional measuring
instruments and exhaust gas analysers, and the technical content of Annexes Va and VIIa other
than the conformity assessment procedures and the MPE of Annex VIIa, Table 1.

## Checked figures and rules

* Art. 2(1): ten instruments MI-001 to MI-010; Directive (EU) 2026/706, Art. 1(1), adds MI-011
  (EVSE) and MI-012 (compressed gas dispensers).
* Art. 3(1): eight public-interest grounds; Art. 3(2): reasons communicated if not prescribed.
* Art. 7(4) last subparagraph: a better accuracy class may be used if the owner so chooses.
* Art. 8(3), 9(2)(a), 10(8): 10 years after placing on the market; Art. 13: 10 years after
  being supplied and after supplying.
* Art. 21(2): capital letter M and the last two digits of the year of affixing, in a rectangle
  as high as the CE marking; Art. 22(5): the metrology marking immediately follows the CE
  marking, then the notified body's number where it is involved in production control.
* Art. 42(7): three months without objection.
* Art. 50(1): instruments placed on the market under Directive 2004/22/EC before 20 April 2016;
  Art. 50(2): Art. 23 of Directive 2004/22/EC continues until 30 October 2016.
* Art. 51: transposition by 19 April 2016, application from 20 April 2016; Art. 53: entry into
  force on the twentieth day after publication (18 April 2014).
* Directive (EU) 2026/706: published 20 March 2026, in force 9 April 2026 (Art. 5);
  transposition by 10 April 2028, application from 10 October 2028 (Art. 3(1)); stock placed
  before 10 October 2028 (Art. 2(1)); EVSE and compressed gas dispensers complying with national
  law placed before 10 April 2030 (Art. 2(2)); certificates issued before 10 October 2028 valid
  until expiry, at most until 10 April 2038 (Art. 2(3)).
* Annex I, Table 1: upper limits 30, 40, 55, 70 °C; lower limits 5, -10, -25, -40 °C.
  Annex I point 9.5: scale interval 1, 2 or 5 times a power of ten.
* Annex II: modules A, A2, B, C, C2, D, D1, E, E1, F, F1, G, H, H1; EU-type examination
  certificate (B) and EU design examination certificate (H1) valid 10 years, renewable.
* Annex III (as amended by 2015/13): Q3/Q1 >= 40, Q2/Q1 = 1,6, Q4/Q3 = 1,25; temperature
  ranges 0,1 to at least 30 °C or 30 to at least 90 °C; MPE 2 % (<= 30 °C) or 3 % (> 30 °C)
  from Q2 (included) to Q4, 5 % from Q1 to Q2 (excluded); after durability 6 %, 2,5 % or 3,5 %;
  procedures B + F, B + D, H1.
* Annex IV: class 1,5: 3 % (Qmin to Qt) and 1,5 % (Qt to Qmax); class 1,0: 2 % and 1 %;
  conversion devices 0,5 %, 0,7 %, 1 %; residential use: any class 1,5 meter and class 1,0
  meters with Qmax/Qmin >= 150; commercial use: any class 1,5 meter.
* Annex V, Table 2 (single phase meters and polyphase meters with balanced loads), in %, for
  the temperature bands +5..+30, -10..+5 or +30..+40, -25..-10 or +40..+55, -40..-25 or
  +55..+70 °C: below the transitional current A 3,5/5/7/9, B 2/2,5/3,5/4, C 1/1,3/1,7/2; from
  the transitional current A 3,5/4,5/7/9, B 2/2,5/3,5/4, C 0,7/1/1,3/1,5. Point 7: residential
  any class A (class B may be required for specified purposes); commercial any class B (class C
  may be required).
* Annex VI point 8: residential any class 3; commercial class 2 may be required.
* Annex VII, Table 2: classes 0,3/0,5/1,0/1,5/2,5; measuring systems 0,3/0,5/1,0/1,5/2,5 %,
  meters 0,2/0,3/0,6/1,0/1,5 %; procedures B + F, B + D, H1, G.
* Annex VIIa (2026/706), Table 1: compressed hydrogen 2,0 %, other compressed gases 1,5 %, twice
  that on the minimum measured quantity; procedures B + F, B + D, H1, G.
* Annex Va (2026/706): procedures B + F, B + D, G, H1.
* Annex VIII, Chapter I: mechanical systems B + D, B + E, B + F, D1, F1, G, H1;
  electromechanical B + D, B + E, B + F, G, H1; electronic or with software B + D, B + F, G, H1.
* Annex IX point 7: time 0,1 % (at least 0,2 s), distance 0,2 % (at least 4 m), fare 0,1 % (at
  least the least significant digit); procedures B + F, B + D, H1.
* Annex X: material measures of length F1, D1, B + D, H, G; capacity serving measures A2, F1,
  D1, E1, B + E, B + D, H.
* Annex XI, Chapter I: mechanical or electromechanical F1, E1, D1, B + F, B + E, B + D, H, H1,
  G; electronic or with software B + F, B + D, H1, G.
* Annex XII: classes 0 and I; procedures B + F, B + D, H1.

## Assumptions

* Art. 3: where a Member State does not prescribe the use of measuring instruments for a
  measuring task, the Directive's requirements do not govern that use (Art. 1 limits the
  Directive to the measuring tasks of Art. 3(1)); the model returns `true` for "may be used".
* The amendments of Directive (EU) 2026/706 are read as governing instruments from 10 October
  2028, the date from which the national measures apply (its Art. 3(1)); before that date the
  original wording governs and MI-011 and MI-012 are outside the Directive.
* Art. 2(3) of Directive (EU) 2026/706: a certificate is valid on its expiry date and on
  10 April 2038 itself.
* Annex V, Table 2: the row labels of the table are images in the CELLAR text; the first block
  of figures is read as the range Imin <= I < Itr and the second as Itr <= I <= Imax. A
  temperature on a boundary between two bands (for example +30 °C) is assigned to the narrower,
  more central band.
* Annex III: the 2 %/3 % split depends on the temperature of the water measured (<= 30 °C or
  above), as the text says; temperatures are in tenths of a degree.
* Annex II, Modules A2 and C2: the notified body is involved in production control only when
  the manufacturer chose it instead of an accredited in-house body (Art. 30); Module B (design
  phase) and Modules A and C do not involve a notified body in production control.
* Art. 22(5): where no notified body is involved in production control, no identification
  number follows the metrology marking; any other marks come after (Art. 22(6)).
* Annex II, Module B point 6 and Module H1 point 4.3: "a validity of 10 years from the date of
  its issue" is read as ending on the tenth anniversary of issue (issue plus 120 months), the
  anniversary itself included.
* MPE checks compare the absolute error with the MPE times the true value; MPEs are in basis
  points (1 % = 100) and quantities are natural numbers in the unit stated.
-/

namespace EuLaw.InternalMarket.MeasuringInstruments

open EuLaw.Time EuLaw.Time.Reg1182_71
open EuLaw.InternalMarket.Accreditation (Role CEAffixing)

/-! ## Dates (Arts. 50 to 53; Directive (EU) 2026/706) -/

/-- Art. 53: publication in OJ L 96, 29.3.2014. -/
def published : Date := ⟨2014, 3, 29⟩

/-- Art. 53 first paragraph: entry into force on the twentieth day following publication. -/
def inForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 53: the Directive entered into force on 18 April 2014. -/
theorem inForce_eq : inForce = ⟨2014, 4, 18⟩ := by decide

/-- Art. 51(1) first subparagraph: transposition by 19 April 2016. -/
def transposition : Date := ⟨2016, 4, 19⟩

/-- Art. 51(1) second subparagraph, Art. 53 second paragraph, Art. 52: application from
    20 April 2016, the date of repeal of Directive 2004/22/EC. -/
def application : Date := ⟨2016, 4, 20⟩

/-- Art. 50(2): the effects of Art. 23 of Directive 2004/22/EC continue until 30 October 2016. -/
def art23_2004End : Date := ⟨2016, 10, 30⟩

/-- Directive (EU) 2026/706, Art. 5: publication in the Official Journal on 20 March 2026, the
    starting point of entry into force. -/
def amendPublished : Date := ⟨2026, 3, 20⟩

/-- Directive (EU) 2026/706, Art. 5: entry into force on the twentieth day following
    publication. -/
def amendInForce : Date := Institutions.OfficialJournal.entryIntoForce amendPublished none

/-- Directive (EU) 2026/706, Art. 5: in force on 9 April 2026, the date its Art. 2 refers to as
    "as amended on 9 April 2026". -/
theorem amendInForce_eq : amendInForce = ⟨2026, 4, 9⟩ := by decide

/-- Directive (EU) 2026/706, Art. 3(1) first subparagraph: transposition by 10 April 2028. -/
def amendTransposition : Date := ⟨2028, 4, 10⟩

/-- Directive (EU) 2026/706, Art. 3(1) second subparagraph: application from 10 October 2028. -/
def amendApplication : Date := ⟨2028, 10, 10⟩

/-- Directive (EU) 2026/706, Art. 2(2): cut-off for EVSE and compressed gas dispensers placed
    on the market under national law (10 April 2030). -/
def nationalLawCutoff : Date := ⟨2030, 4, 10⟩

/-- Directive (EU) 2026/706, Art. 2(3): latest end of validity of earlier certificates
    (10 April 2038). -/
def certificateLongStop : Date := ⟨2038, 4, 10⟩

/-- Arts. 51 and 53, Directive (EU) 2026/706 Arts. 2, 3 and 5: the dates are in order. -/
theorem dates_ordered :
    published < inForce ∧ inForce < transposition ∧ transposition < application ∧
      application < art23_2004End ∧ art23_2004End < amendPublished ∧
      amendPublished < amendInForce ∧ amendInForce < amendTransposition ∧
      amendTransposition < amendApplication ∧ amendApplication < nationalLawCutoff ∧
      nationalLawCutoff < certificateLongStop := by decide

/-- The wording of the Directive that governs an instrument (assumption: the 2026 amendments
    govern from 10 October 2028, Directive (EU) 2026/706, Art. 3(1)). -/
inductive Version where
  /-- The consolidated text 02014L0032-20150127. -/
  | original
  /-- As amended by Directive (EU) 2026/706. -/
  | amended2026
  deriving DecidableEq, Repr

/-- Directive (EU) 2026/706, Art. 3(1): the version applying on a date. -/
def versionAt (d : Date) : Version :=
  if amendApplication ≤ d then .amended2026 else .original

/-! ## Scope (Art. 2) -/

/-- Art. 2(1): the instruments of the instrument-specific Annexes, with the two added by
    Directive (EU) 2026/706, Art. 1(1). -/
inductive Instrument where
  /-- MI-001, Annex III. -/
  | waterMeter
  /-- MI-002, Annex IV: gas meters and (volume) conversion devices. -/
  | gasMeter
  /-- MI-003, Annex V. -/
  | electricityMeter
  /-- MI-011, Annex Va (Directive (EU) 2026/706): measuring systems for electric vehicle supply
      equipment. -/
  | evse
  /-- MI-004, Annex VI. -/
  | thermalEnergyMeter
  /-- MI-005, Annex VII: continuous and dynamic measurement of liquids other than water. -/
  | liquidMeasuringSystem
  /-- MI-012, Annex VIIa (Directive (EU) 2026/706): compressed gas dispensers. -/
  | compressedGasDispenser
  /-- MI-006, Annex VIII. -/
  | automaticWeighing
  /-- MI-007, Annex IX. -/
  | taximeter
  /-- MI-008, Annex X. -/
  | materialMeasure
  /-- MI-009, Annex XI. -/
  | dimensional
  /-- MI-010, Annex XII. -/
  | exhaustGasAnalyser
  deriving DecidableEq, Repr

/-- Art. 2(1): the MI code of each instrument. -/
def Instrument.code : Instrument → String
  | .waterMeter => "MI-001"
  | .gasMeter => "MI-002"
  | .electricityMeter => "MI-003"
  | .thermalEnergyMeter => "MI-004"
  | .liquidMeasuringSystem => "MI-005"
  | .automaticWeighing => "MI-006"
  | .taximeter => "MI-007"
  | .materialMeasure => "MI-008"
  | .dimensional => "MI-009"
  | .exhaustGasAnalyser => "MI-010"
  | .evse => "MI-011"
  | .compressedGasDispenser => "MI-012"

/-- Art. 2(1): the instrument-specific Annex of each instrument. -/
def Instrument.annex : Instrument → String
  | .waterMeter => "III"
  | .gasMeter => "IV"
  | .electricityMeter => "V"
  | .evse => "Va"
  | .thermalEnergyMeter => "VI"
  | .liquidMeasuringSystem => "VII"
  | .compressedGasDispenser => "VIIa"
  | .automaticWeighing => "VIII"
  | .taximeter => "IX"
  | .materialMeasure => "X"
  | .dimensional => "XI"
  | .exhaustGasAnalyser => "XII"

/-- Directive (EU) 2026/706, Art. 1(1), (5), (7): the instruments added in 2026. -/
def Instrument.addedBy2026 : Instrument → Bool
  | .evse | .compressedGasDispenser => true
  | _ => false

/-- Art. 2(1) in the version applying on `d`. -/
def Instrument.inScope (i : Instrument) (d : Date) : Bool :=
  !i.addedBy2026 || versionAt d == .amended2026

/-- Art. 2(1): every instrument in scope in 2026 was already in scope in 2016 or added in 2026
    (the scope only grows). -/
theorem inScope_mono (i : Instrument) {a b : Date} (h : a ≤ b) (ha : i.inScope a = true) :
    i.inScope b = true := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [Instrument.inScope, versionAt, Bool.or_eq_true, Bool.not_eq_true',
    beq_iff_eq] at ha ⊢
  rcases ha with ha | ha
  · exact Or.inl ha
  · right
    by_cases hc : amendApplication ≤ a
    · have : amendApplication ≤ b := by
        have hc' : amendApplication.toDays ≤ a.toDays := hc
        show amendApplication.toDays ≤ b.toDays
        omega
      simp [this]
    · simp [hc] at ha

/-- Art. 2(1) as replaced by Directive (EU) 2026/706, Art. 1(1), read with its Art. 3(1): EVSE
    measuring systems are outside the Directive on 1 January 2027 and inside from 10 October
    2028. -/
theorem evse_scope :
    Instrument.evse.inScope ⟨2027, 1, 1⟩ = false ∧
      Instrument.evse.inScope amendApplication = true := by decide

/-! ## Optionality (Art. 3) and free movement (Art. 7) -/

/-- Art. 3(1): the grounds on which a Member State may prescribe measuring instruments. -/
inductive Ground where
  | publicInterest
  | publicHealth
  | publicSafety
  | publicOrder
  | environment
  | consumers
  | taxesAndDuties
  | fairTrading
  deriving DecidableEq, Repr

/-- Art. 3: the choice of a Member State for one measuring task. -/
structure NationalChoice where
  /-- Art. 3(1): the Member State prescribes the use of measuring instruments for the task. -/
  prescribes : Bool
  /-- Art. 3(1): the grounds it relies on. -/
  grounds : List Ground := []
  /-- Art. 3(2): where it does not prescribe, it has communicated its reasons to the Commission
      and the other Member States. -/
  reasonsCommunicated : Bool := false
  deriving DecidableEq, Repr

/-- Art. 3(1), (2): prescribing requires at least one listed ground; not prescribing requires
    communicating the reasons. -/
def NationalChoice.lawful (c : NationalChoice) : Bool :=
  if c.prescribes then !c.grounds.isEmpty else c.reasonsCommunicated

/-- Arts. 1, 3 and 7(2) (assumption in the module docstring): an instrument may be used for a
    measuring task if the Member State does not prescribe instruments for it, or if the
    instrument satisfies the Directive. -/
def mayBeUsedForTask (c : NationalChoice) (satisfiesDirective : Bool) : Bool :=
  !c.prescribes || satisfiesDirective

/-- Art. 7(2): where use is prescribed, a non-compliant instrument may not be used. -/
theorem prescribed_needs_compliance (c : NationalChoice) (h : c.prescribes = true) :
    mayBeUsedForTask c false = false := by
  simp [mayBeUsedForTask, h]

/-- Art. 7(1): a compliant instrument may always be used. -/
theorem compliant_usable (c : NationalChoice) : mayBeUsedForTask c true = true := by
  simp [mayBeUsedForTask]

/-- Art. 7(5): a non-conforming instrument may be shown at a trade fair, exhibition or
    demonstration if a visible sign indicates its non-conformity and non-availability. -/
def mayShowAtFair (conforms visibleSign : Bool) : Bool := conforms || visibleSign

/-- Art. 7(4) last subparagraph: an instrument of a better accuracy class may be used if the
    owner so chooses. Classes are ranked by accuracy (higher rank, more accurate). -/
def classUsable (requiredRank chosenRank : Nat) : Bool := decide (requiredRank ≤ chosenRank)

/-- Art. 7(4): the more accurate the chosen class, the more often it is usable. -/
theorem classUsable_mono {r a b : Nat} (hab : a ≤ b) (h : classUsable r a = true) :
    classUsable r b = true := by
  simp only [classUsable, decide_eq_true_eq] at h ⊢
  omega

/-- Facts on an instrument made available or put into use on a given day (Art. 7(1), Art. 50,
    Directive (EU) 2026/706, Art. 2). -/
structure MarketFacts where
  /-- The instrument. -/
  instrument : Instrument
  /-- Date of placing on the market. -/
  placed : Date
  /-- Complies with the Directive in its original wording (as on 8 April 2026). -/
  compliesOriginal : Bool := true
  /-- Complies with the Directive as amended on 9 April 2026. -/
  compliesAmended : Bool := false
  /-- Complies with the national law of a Member State (Directive (EU) 2026/706, Art. 2(2)). -/
  compliesNational : Bool := false
  /-- Complies with Directive 2004/22/EC (Art. 50(1)). -/
  complies2004 : Bool := false
  deriving DecidableEq, Repr

/-- Art. 7(1), Art. 50(1), Directive (EU) 2026/706, Art. 2(1), (2): Member States may not
    impede making the instrument available or putting it into use on `today`. -/
def protectedOn (f : MarketFacts) (today : Date) : Bool :=
  let current :=
    f.instrument.inScope today &&
      (match versionAt today with
       | .original => f.compliesOriginal
       | .amended2026 => f.compliesAmended)
  let art50 := f.complies2004 && decide (f.placed < application)
  let stock := !f.instrument.addedBy2026 && f.compliesOriginal && decide (f.placed < amendApplication)
  let national := f.instrument.addedBy2026 && f.compliesNational && decide (f.placed < nationalLawCutoff)
  current || art50 || (versionAt today == .amended2026 && (stock || national))

/-- Directive (EU) 2026/706, Art. 2(1): a water meter complying with the original wording and
    placed on the market before 10 October 2028 stays protected afterwards. -/
theorem stock_protected (placed today : Date) (hp : placed < amendApplication) :
    protectedOn { instrument := .waterMeter, placed := placed } today = true := by
  have hp' : decide (placed < amendApplication) = true := decide_eq_true hp
  unfold protectedOn
  by_cases hv : amendApplication ≤ today
  · simp [versionAt, hv, hp', Instrument.addedBy2026]
  · simp [versionAt, hv, Instrument.inScope, Instrument.addedBy2026]

/-- Directive (EU) 2026/706, Art. 2(1) counterexample: a meter complying only with the original
    wording and placed on 10 October 2028 is not protected. -/
theorem stock_cutoff :
    protectedOn { instrument := .waterMeter, placed := amendApplication } amendApplication =
      false := by decide

/-- Art. 50(1): a gas meter complying only with Directive 2004/22/EC, placed on the market on
    19 April 2016. -/
def gasMeter2004 : MarketFacts :=
  { instrument := .gasMeter, placed := ⟨2016, 4, 19⟩, compliesOriginal := false, complies2004 := true }

/-- Art. 50(1): an instrument complying with Directive 2004/22/EC and placed on 19 April 2016
    is protected; placed on 20 April 2016 it is not. -/
theorem art50_cutoff :
    protectedOn gasMeter2004 ⟨2020, 1, 1⟩ = true ∧
      protectedOn { gasMeter2004 with placed := application } ⟨2020, 1, 1⟩ = false := by decide

/-! ## Annex I: climatic environments and scale intervals -/

/-- Annex I point 1.3.1, Table 1: upper temperature limits in °C. -/
def upperLimits : List Int := [30, 40, 55, 70]

/-- Annex I point 1.3.1, Table 1: lower temperature limits in °C. -/
def lowerLimits : List Int := [5, -10, -25, -40]

/-- Annex I point 1.3.1, Art. 7(3): a climatic specification uses limits from Table 1 and
    covers at least the minimum range set by an instrument-specific Annex (50 °C for gas meters,
    Annex IV point 1.4; 80 °C for taximeters, Annex IX point 6.2; otherwise 0). -/
def climaticOk (upper lower : Int) (minRange : Nat) : Bool :=
  decide (upper ∈ upperLimits) && decide (lower ∈ lowerLimits) && decide (lower + minRange ≤ upper)

/-- Annex IV point 1.4: the minimum range of gas meters. -/
def gasMinRange : Nat := 50

/-- Annex IX point 6.2: the minimum range of taximeters. -/
def taximeterMinRange : Nat := 80

/-- Annex IV point 1.4, Table 1: a gas meter for -25 to +55 °C meets the 50 °C range; one for
    +5 to +40 °C does not. -/
theorem gas_range_examples :
    climaticOk 55 (-25) gasMinRange = true ∧ climaticOk 40 5 gasMinRange = false := by decide

/-- Annex I point 9.5: a scale interval of the form 1, 2 or 5 times 10 to the power n. -/
def scaleIntervalOk (mantissa : Nat) (_exponent : Int) : Bool := mantissa ∈ [1, 2, 5]

/-! ## Water meters (Annex III, MI-001) -/

/-- Annex III, definitions and point 1: the flowrates of a water meter, in millilitres per
    hour. -/
structure WaterMeter where
  /-- Minimum flowrate Q1. -/
  q1 : Nat
  /-- Transitional flowrate Q2. -/
  q2 : Nat
  /-- Permanent flowrate Q3. -/
  q3 : Nat
  /-- Overload flowrate Q4. -/
  q4 : Nat
  deriving DecidableEq, Repr

/-- Annex III point 1 (as amended by Delegated Directive (EU) 2015/13): Q3/Q1 >= 40,
    Q2/Q1 = 1,6 and Q4/Q3 = 1,25. -/
def WaterMeter.flowratesOk (m : WaterMeter) : Bool :=
  decide (0 < m.q1) && decide (40 * m.q1 ≤ m.q3) && decide (10 * m.q2 = 16 * m.q1) &&
    decide (4 * m.q4 = 5 * m.q3)

/-- Annex III, definitions: the lower zone runs from Q1 to Q2 (excluded), the upper zone from Q2
    (included) to Q4. -/
inductive WaterZone where
  | lower
  | upper
  deriving DecidableEq, Repr

/-- Annex III points 5 and 6: the zone of a flowrate, if it is within the range. -/
def WaterMeter.zone (m : WaterMeter) (q : Nat) : Option WaterZone :=
  if m.q1 ≤ q ∧ q < m.q2 then some .lower
  else if m.q2 ≤ q ∧ q ≤ m.q4 then some .upper
  else none

/-- Annex III points 5 and 6: MPE in basis points; `tempTenthC` is the water temperature in
    tenths of a degree Celsius. -/
def waterMpe (z : WaterZone) (tempTenthC : Nat) : Nat :=
  match z with
  | .lower => 500
  | .upper => if tempTenthC ≤ 300 then 200 else 300

/-- Annex III point 7.2.2: the error of indication allowed after the durability test, in basis
    points; `hotRange` is a meter for water between 30 °C and 90 °C. -/
def waterDurabilityError (z : WaterZone) (hotRange : Bool) : Nat :=
  match z with
  | .lower => 600
  | .upper => if hotRange then 350 else 250

/-- Absolute difference of two quantities. Helper for Annex I point 1.1 (MPE checks). -/
def absDiff (a b : Nat) : Nat := (a - b) + (b - a)

/-- Annex I point 1.1: the error does not exceed the MPE (basis points of the true value). -/
def withinMpe (mpeBp trueValue indicated : Nat) : Bool :=
  decide (absDiff indicated trueValue * 10000 ≤ mpeBp * trueValue)

/-- Annex I point 1.1: a larger MPE accepts every indication a smaller one accepts. -/
theorem withinMpe_mono {a b t i : Nat} (hab : a ≤ b) (h : withinMpe a t i = true) :
    withinMpe b t i = true := by
  simp only [withinMpe, decide_eq_true_eq] at h ⊢
  exact Nat.le_trans h (Nat.mul_le_mul_right t hab)

/-- Annex I point 1.1: an exact indication is always within the MPE. -/
theorem withinMpe_exact (m t : Nat) : withinMpe m t t = true := by
  simp [withinMpe, absDiff]

/-- Annex III points 5 and 6: the MPE of the upper zone is always below that of the lower zone. -/
theorem water_upper_lt_lower (t : Nat) : waterMpe .upper t < waterMpe .lower t := by
  by_cases h : t ≤ 300 <;> simp [waterMpe, h]

/-- Annex III points 5 and 7.2.2: after durability the allowed error never falls below the
    initial MPE for the same zone and temperature range. -/
theorem water_durability_ge (z : WaterZone) (t : Nat) (h : t ≤ 300) :
    waterMpe z t ≤ waterDurabilityError z false := by
  cases z <;> simp [waterMpe, waterDurabilityError, h]

/-- Annex III point 1: Q2 lies strictly between Q1 and Q3 for a meter meeting the conditions,
    so both zones are non-empty. -/
theorem water_zones_nonempty (m : WaterMeter) (h : m.flowratesOk = true) :
    m.q1 < m.q2 ∧ m.q2 < m.q3 ∧ m.q3 < m.q4 := by
  simp only [WaterMeter.flowratesOk, Bool.and_eq_true, decide_eq_true_eq] at h
  omega

/-- Annex III points 5 and 6: within the range the zones are exclusive and exhaustive. -/
theorem water_zone_some (m : WaterMeter) (q : Nat) (h1 : m.q1 ≤ q) (h2 : q ≤ m.q4) :
    m.zone q ≠ none := by
  unfold WaterMeter.zone
  by_cases ha : m.q1 ≤ q ∧ q < m.q2
  · simp [ha]
  · have hb : m.q2 ≤ q ∧ q ≤ m.q4 := by omega
    simp [ha, hb]

/-! ## Gas meters and conversion devices (Annex IV, MI-002) -/

/-- Annex IV point 2.1, Table 1: the accuracy classes of gas meters. -/
inductive GasClass where
  /-- Class 1,5. -/
  | c15
  /-- Class 1,0. -/
  | c10
  deriving DecidableEq, Repr

/-- Annex IV point 2.1, Table 1: MPE in basis points, from Qmin to Qt (excluded) when
    `belowQt`, else from Qt to Qmax. -/
def gasMpe (c : GasClass) (belowQt : Bool) : Nat :=
  match c, belowQt with
  | .c15, true => 300
  | .c15, false => 150
  | .c10, true => 200
  | .c10, false => 100

/-- Annex IV point 2.1: class 1,0 is stricter than class 1,5 in both ranges. -/
theorem gas_c10_stricter (b : Bool) : gasMpe .c10 b < gasMpe .c15 b := by
  cases b <;> decide

/-- Annex IV point 8: the kinds of volume conversion device. -/
inductive ConversionMpeCase where
  /-- At 20 °C ± 3 °C, humidity 60 % ± 15 %, nominal power supply. -/
  | reference
  /-- Temperature conversion devices at rated operating conditions. -/
  | temperatureRated
  /-- Other conversion devices at rated operating conditions. -/
  | otherRated
  deriving DecidableEq, Repr

/-- Annex IV point 8: MPE of a volume conversion device, in basis points (the error of the gas
    meter is not taken into account). -/
def conversionMpe : ConversionMpeCase → Nat
  | .reference => 50
  | .temperatureRated => 70
  | .otherRated => 100

/-- Annex IV point 10(a), (b): the use the meter is for. -/
inductive Use where
  | residential
  | commercialOrLightIndustrial
  deriving DecidableEq, Repr

/-- Annex IV point 10(a), (b): the Member State must allow the meter (`qmax`, `qmin` in the same
    unit). -/
def gasMustAllow (u : Use) (c : GasClass) (qmax qmin : Nat) : Bool :=
  match u, c with
  | _, .c15 => true
  | .residential, .c10 => decide (150 * qmin ≤ qmax)
  | .commercialOrLightIndustrial, .c10 => false

/-- Annex IV point 10(a): a class 1,0 residential meter with Qmax/Qmin = 100 need not be
    allowed, one with ratio 160 must be. -/
theorem gas_residential_ratio :
    gasMustAllow .residential .c10 100 1 = false ∧ gasMustAllow .residential .c10 160 1 = true := by
  decide

/-! ## Active electrical energy meters (Annex V, MI-003) and thermal energy meters (Annex VI) -/

/-- Annex V point 1: the class indices. -/
inductive ElecClass where
  | A
  | B
  | C
  deriving DecidableEq, Repr

/-- Annex V point 1, Table 2: rank by accuracy (C is the most accurate), for Art. 7(4). -/
def ElecClass.rank : ElecClass → Nat
  | .A => 0
  | .B => 1
  | .C => 2

/-- Annex V, Table 2: the four operating temperature bands. -/
inductive TempBand where
  /-- +5 °C to +30 °C. -/
  | b0
  /-- -10 °C to +5 °C or +30 °C to +40 °C. -/
  | b1
  /-- -25 °C to -10 °C or +40 °C to +55 °C. -/
  | b2
  /-- -40 °C to -25 °C or +55 °C to +70 °C. -/
  | b3
  deriving DecidableEq, Repr

/-- Annex V, Table 2: the band of an operating temperature in °C (assumption on boundaries in the
    module docstring). -/
def tempBand (t : Int) : TempBand :=
  if 5 ≤ t ∧ t ≤ 30 then .b0
  else if -10 ≤ t ∧ t ≤ 40 then .b1
  else if -25 ≤ t ∧ t ≤ 55 then .b2
  else .b3

/-- Annex V, Table 2, single phase meters and polyphase meters with balanced loads: MPE in basis
    points; `belowItr` is the range Imin <= I < Itr, otherwise Itr <= I <= Imax. -/
def elecMpe (c : ElecClass) (b : TempBand) (belowItr : Bool) : Nat :=
  match c, b, belowItr with
  | .A, .b0, _ => 350
  | .A, .b1, true => 500
  | .A, .b1, false => 450
  | .A, .b2, _ => 700
  | .A, .b3, _ => 900
  | .B, .b0, _ => 200
  | .B, .b1, _ => 250
  | .B, .b2, _ => 350
  | .B, .b3, _ => 400
  | .C, .b0, true => 100
  | .C, .b0, false => 70
  | .C, .b1, true => 130
  | .C, .b1, false => 100
  | .C, .b2, true => 170
  | .C, .b2, false => 130
  | .C, .b3, true => 200
  | .C, .b3, false => 150

/-- Annex V, Table 2: in every band and current range, class C is at least as strict as B and B
    as strict as A. -/
theorem elec_class_order (b : TempBand) (i : Bool) :
    elecMpe .C b i ≤ elecMpe .B b i ∧ elecMpe .B b i ≤ elecMpe .A b i := by
  cases b <;> cases i <;> decide

/-- Annex V, Table 2: the reference band +5 to +30 °C is never more lenient than another band. -/
theorem elec_reference_strictest (c : ElecClass) (b : TempBand) (i : Bool) :
    elecMpe c .b0 i ≤ elecMpe c b i := by
  cases c <;> cases b <;> cases i <;> decide

/-- Annex V, Table 2: the MPE below the transitional current is never smaller than above it. -/
theorem elec_low_current_lenient (c : ElecClass) (b : TempBand) :
    elecMpe c b false ≤ elecMpe c b true := by
  cases c <;> cases b <;> decide

/-- Annex V point 7(a), (b): the class the Member State must allow for any meter of that use. -/
def elecBaseline : Use → ElecClass
  | .residential => .A
  | .commercialOrLightIndustrial => .B

/-- Annex V point 7(a), (b): the most accurate class it may require for specified purposes. -/
def elecStrictest : Use → ElecClass
  | .residential => .B
  | .commercialOrLightIndustrial => .C

/-- Annex V point 7, Art. 7(4): a meter of class `c` is acceptable for use `u` where the Member
    State requires class `required` for specified purposes (`none`: no such requirement). A
    requirement stricter than the Annex allows is disregarded. -/
def elecAcceptable (u : Use) (required : Option ElecClass) (c : ElecClass) : Bool :=
  let req := match required with
    | some r => if r.rank ≤ (elecStrictest u).rank then r else elecStrictest u
    | none => elecBaseline u
  classUsable req.rank c.rank

/-- Annex V point 7(a): absent a requirement for specified purposes, any meter is acceptable
    for residential use. -/
theorem elec_residential_any (c : ElecClass) : elecAcceptable .residential none c = true := by
  cases c <;> decide

/-- Annex V point 7(b): a class A meter need not be accepted for commercial use. -/
theorem elec_commercial_not_A : elecAcceptable .commercialOrLightIndustrial none .A = false := by
  decide

/-- Annex VI point 2: the accuracy classes of thermal energy meters (1 is the most accurate). -/
inductive ThermalClass where
  | c1
  | c2
  | c3
  deriving DecidableEq, Repr

/-- Annex VI point 2: rank by accuracy, for Art. 7(4). -/
def ThermalClass.rank : ThermalClass → Nat
  | .c1 => 2
  | .c2 => 1
  | .c3 => 0

/-- Annex VI point 8(a), (b), Art. 7(4): residential use must allow any class 3 meter;
    commercial use may require class 2 (`requiresClass2`). -/
def thermalAcceptable (u : Use) (requiresClass2 : Bool) (c : ThermalClass) : Bool :=
  match u with
  | .residential => true
  | .commercialOrLightIndustrial => !requiresClass2 || classUsable 1 c.rank

/-! ## Liquids other than water (Annex VII), compressed gas (Annex VIIa), taximeters (Annex IX) -/

/-- Annex VII point 2.1, Table 2: the accuracy classes. -/
inductive LiquidClass where
  | c03
  | c05
  | c10
  | c15
  | c25
  deriving DecidableEq, Repr

/-- Annex VII point 2.1, Table 2: MPE in basis points for quantities of 2 litres or more, for the
    measuring system (line A, `system = true`) or the meter (line B). -/
def liquidMpe (c : LiquidClass) (system : Bool) : Nat :=
  match c, system with
  | .c03, true => 30
  | .c03, false => 20
  | .c05, true => 50
  | .c05, false => 30
  | .c10, true => 100
  | .c10, false => 60
  | .c15, true => 150
  | .c15, false => 100
  | .c25, true => 250
  | .c25, false => 150

/-- Annex VII, Table 2: the meter is always stricter than the measuring system. -/
theorem liquid_meter_stricter (c : LiquidClass) : liquidMpe c false < liquidMpe c true := by
  cases c <;> decide

/-- Annex VIIa point 2.1, Table 1 (Directive (EU) 2026/706, Annex VI): MPE in basis points of a
    compressed gas measuring system, doubled on the minimum measured quantity. -/
def compressedGasMpe (hydrogen atMMQ : Bool) : Nat :=
  (if hydrogen then 200 else 150) * (if atMMQ then 2 else 1)

/-- Annex IX point 7: MPE for the time elapsed, in milliseconds: 0,1 %, at least 0,2 s. -/
def taxiTimeMpe (ms : Nat) : Nat := max (ms / 1000) 200

/-- Annex IX point 7: MPE for the distance travelled, in metres: 0,2 %, at least 4 m. -/
def taxiDistanceMpe (m : Nat) : Nat := max (m / 500) 4

/-- Annex IX point 7: MPE for the fare calculation, in cents: 0,1 %, at least the least
    significant digit `lsd` of the fare indication. -/
def taxiFareMpe (cents lsd : Nat) : Nat := max (cents / 1000) lsd

/-- Annex IX point 7: the floor of 4 m governs up to 2 km. -/
theorem taxi_distance_floor (m : Nat) (h : m ≤ 2000) : taxiDistanceMpe m = 4 := by
  unfold taxiDistanceMpe
  have : m / 500 ≤ 4 := by omega
  omega

/-- Annex IX point 7: the distance MPE grows with the distance. -/
theorem taxi_distance_mono {a b : Nat} (h : a ≤ b) : taxiDistanceMpe a ≤ taxiDistanceMpe b := by
  unfold taxiDistanceMpe
  have : a / 500 ≤ b / 500 := Nat.div_le_div_right h
  omega

/-! ## Conformity assessment (Art. 17, Annex II) -/

/-- Annex II: the conformity assessment modules. -/
inductive Module where
  /-- Internal production control. -/
  | A
  /-- Internal production control plus supervised instrument checks at random intervals. -/
  | A2
  /-- EU-type examination. -/
  | B
  /-- Conformity to type based on internal production control. -/
  | C
  /-- Conformity to type plus supervised instrument checks at random intervals. -/
  | C2
  /-- Conformity to type based on quality assurance of the production process. -/
  | D
  /-- Quality assurance of the production process. -/
  | D1
  /-- Conformity to type based on instrument quality assurance. -/
  | E
  /-- Quality assurance of final instrument inspection and testing. -/
  | E1
  /-- Conformity to type based on product verification. -/
  | F
  /-- Conformity based on product verification. -/
  | F1
  /-- Conformity based on unit verification. -/
  | G
  /-- Conformity based on full quality assurance. -/
  | H
  /-- Conformity based on full quality assurance plus design examination. -/
  | H1
  deriving DecidableEq, Repr

/-- Art. 17, instrument-specific Annexes: a procedure is a combination of modules, for example
    B + F. -/
abbrev Procedure := List Module

/-- Annex VIII Chapter I, Annex XI Chapter I: the technology of the instrument, where the
    procedures depend on it. -/
inductive Technology where
  | mechanical
  | electromechanical
  /-- Electronic instruments or instruments containing software. -/
  | electronic
  deriving DecidableEq, Repr

/-- Annex X: the two chapters of material measures. -/
inductive MaterialKind where
  /-- Chapter I: material measures of length. -/
  | length
  /-- Chapter II: capacity serving measures. -/
  | capacityServing
  deriving DecidableEq, Repr

/-- Art. 17 and the "Conformity assessment" part of each instrument-specific Annex (Annexes III
    to XII, Va and VIIa): the procedures the manufacturer can choose between. -/
def procedures (i : Instrument) (t : Technology) (k : MaterialKind) : List Procedure :=
  match i with
  | .waterMeter | .gasMeter | .electricityMeter | .thermalEnergyMeter | .taximeter
  | .exhaustGasAnalyser => [[.B, .F], [.B, .D], [.H1]]
  | .liquidMeasuringSystem | .compressedGasDispenser => [[.B, .F], [.B, .D], [.H1], [.G]]
  | .evse => [[.B, .F], [.B, .D], [.G], [.H1]]
  | .automaticWeighing =>
    match t with
    | .mechanical => [[.B, .D], [.B, .E], [.B, .F], [.D1], [.F1], [.G], [.H1]]
    | .electromechanical => [[.B, .D], [.B, .E], [.B, .F], [.G], [.H1]]
    | .electronic => [[.B, .D], [.B, .F], [.G], [.H1]]
  | .materialMeasure =>
    match k with
    | .length => [[.F1], [.D1], [.B, .D], [.H], [.G]]
    | .capacityServing => [[.A2], [.F1], [.D1], [.E1], [.B, .E], [.B, .D], [.H]]
  | .dimensional =>
    match t with
    | .mechanical | .electromechanical =>
      [[.F1], [.E1], [.D1], [.B, .F], [.B, .E], [.B, .D], [.H], [.H1], [.G]]
    | .electronic => [[.B, .F], [.B, .D], [.H1], [.G]]

/-- Art. 17 first paragraph: the procedure chosen by the manufacturer is lawful if it is one of
    those listed. -/
def procedureAllowed (i : Instrument) (t : Technology) (k : MaterialKind) (p : Procedure) : Bool :=
  decide (p ∈ procedures i t k)

/-- Annex II, Modules A2 and C2, Art. 30: modules that an accredited in-house body may carry
    out. -/
def Module.inHouseAllowed : Module → Bool
  | .A2 | .C2 => true
  | _ => false

/-- Annex II, Art. 22(5): the module involves a notified body in the production control phase.
    For A2 and C2, only where the manufacturer chose a notified body rather than an accredited
    in-house body (`byNotifiedBody`). -/
def Module.nbInProduction (byNotifiedBody : Bool) : Module → Bool
  | .A | .B | .C => false
  | .A2 | .C2 => byNotifiedBody
  | _ => true

/-- Art. 22(5): a procedure requires the notified body's identification number after the
    markings. -/
def Procedure.needsNbNumber (p : Procedure) (byNotifiedBody : Bool) : Bool :=
  p.any (Module.nbInProduction byNotifiedBody)

/-- Helper for Annex II: whether a procedure relies only on internal production control
    (Modules A or C) or on type examination without a production module (B alone). -/
def Procedure.selfOnly (p : Procedure) : Bool := p.all (fun m => m == .A || m == .C || m == .B)

/-- Instrument-specific Annexes: no listed procedure relies only on Modules A, B and C; every
    instrument needs a third-party check of production (Helper for Annexes III to XII, Va,
    VIIa). -/
theorem no_self_certification (i : Instrument) (t : Technology) (k : MaterialKind) :
    (procedures i t k).all (fun p => !p.selfOnly) = true := by
  cases i <;> cases t <;> cases k <;> decide

/-- Instrument-specific Annexes, Art. 22(5): a notified body's number is required for every
    listed procedure, except Module A2 for capacity serving measures performed by an accredited
    in-house body (Annex X Chapter II, Art. 30). -/
theorem nb_number_except_A2 (i : Instrument) (t : Technology) (k : MaterialKind) :
    (procedures i t k).all (fun p => p == [.A2] || p.needsNbNumber false) = true := by
  cases i <;> cases t <;> cases k <;> decide

/-- Annex X Chapter II: capacity serving measures are the only instrument for which Module A2
    is listed. -/
theorem A2_only_capacity :
    procedureAllowed .materialMeasure .mechanical .capacityServing [.A2] = true ∧
      procedureAllowed .materialMeasure .mechanical .length [.A2] = false ∧
      procedureAllowed .waterMeter .electronic .length [.A2] = false := by decide

/-- Annex III: Module B alone is not a procedure for water meters (it covers only design). -/
theorem B_alone_water : procedureAllowed .waterMeter .electronic .length [.B] = false := by decide

/-- Annex VIII Chapter I counterexample: Module D1 is open to mechanical automatic weighing
    instruments but not to electronic ones. -/
theorem awi_D1 :
    procedureAllowed .automaticWeighing .mechanical .length [.D1] = true ∧
      procedureAllowed .automaticWeighing .electronic .length [.D1] = false := by decide

/-- Annex II, Module B point 6 and Module H1 point 4.3: an EU-type examination or design
    examination certificate is valid for 10 years from issue (renewable for 10 years each). -/
def certificateExpiry (issued : Date) : Date := issued.addMonths 120

/-- Directive (EU) 2026/706, Art. 2(3): a certificate issued before 10 October 2028 remains valid
    until it expires, and no later than 10 April 2038. -/
def earlierCertificateValid (issued expiry today : Date) : Bool :=
  decide (issued < amendApplication) && decide (today ≤ expiry) && decide (today ≤ certificateLongStop)

/-- Directive (EU) 2026/706, Art. 2(3): even a certificate expiring later is not valid after
    10 April 2038. -/
theorem long_stop (issued expiry today : Date) (h : certificateLongStop < today) :
    earlierCertificateValid issued expiry today = false := by
  have h' : certificateLongStop.toDays < today.toDays := h
  have : ¬ today ≤ certificateLongStop := fun h2 => by
    have h2' : today.toDays ≤ certificateLongStop.toDays := h2
    omega
  simp [earlierCertificateValid, this]

/-- Annex II, Module B point 6: a certificate issued on 1 March 2027 under a ten-year validity
    would last until 1 March 2037; under Directive (EU) 2026/706, Art. 2(3), it stays valid
    on 1 January 2037. -/
theorem earlier_certificate_example :
    certificateExpiry ⟨2027, 3, 1⟩ = ⟨2037, 3, 1⟩ ∧
      earlierCertificateValid ⟨2027, 3, 1⟩ (certificateExpiry ⟨2027, 3, 1⟩) ⟨2037, 1, 1⟩ =
        true := by decide

/-! ## CE marking and supplementary metrology marking (Arts. 20 to 22) -/

/-- Art. 21(2): the last two digits of the year of affixing. -/
def yearDigits (year : Nat) : Nat := year % 100

/-- Art. 21(2): the text of the supplementary metrology marking, "M" and two digits. -/
def metrologyLabel (year : Nat) : String :=
  let d := yearDigits year
  "M" ++ (if d < 10 then "0" else "") ++ toString d

/-- Art. 21(2): the digits are those of a two-digit number. -/
theorem yearDigits_lt (y : Nat) : yearDigits y < 100 := Nat.mod_lt _ (by decide)

/-- Art. 22(5), (6): the marks in the order they appear. -/
inductive Mark where
  /-- The CE marking. -/
  | ce
  /-- The supplementary metrology marking. -/
  | metrology
  /-- The identification number of the notified body. -/
  | nbNumber
  /-- Any other mark indicating a special risk or use. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 22(5), (6): the CE marking, immediately followed by the metrology marking, then the
    notified body's number where it is involved in production control, then other marks. -/
def orderOk (needsNb : Bool) : List Mark → Bool
  | .ce :: .metrology :: rest =>
    if needsNb then
      match rest with
      | .nbNumber :: others => others.all (· == .other)
      | _ => false
    else rest.all (· == .other)
  | _ => false

/-- Art. 22(1): where the markings are affixed. -/
inductive Placement where
  | instrument
  | dataPlate
  /-- The accompanying documents and the packaging. -/
  | documentsAndPackaging
  deriving DecidableEq, Repr

/-- Arts. 21 and 22: the facts of an affixing. -/
structure Marking where
  /-- Art. 21(1): the CE marking, under Art. 30 of Regulation (EC) No 765/2008. -/
  ce : CEAffixing := {}
  /-- Art. 21(2): height of the rectangle of the metrology marking, tenths of a millimetre. -/
  metrologyHeightTenthMm : Nat := 50
  /-- Art. 21(2): the two digits shown. -/
  digitsShown : Nat
  /-- Art. 21(2): the year of affixing. -/
  yearAffixed : Nat
  /-- Art. 22(5), (6): the marks in order. -/
  marks : List Mark := [.ce, .metrology, .nbNumber]
  /-- Art. 22(1): where the markings are. -/
  placement : Placement := .instrument
  /-- Art. 22(1): the nature of the instrument allows (or warrants) marking it. -/
  instrumentMarkable : Bool := true
  /-- Art. 22(3): affixed before placing on the market. -/
  beforePlacing : Bool := true
  /-- Art. 22(1): visible, legible and indelible. -/
  visibleLegibleIndelible : Bool := true
  deriving DecidableEq, Repr

/-- Art. 22(1): placement on the instrument or its data plate, or on documents and packaging
    only where that is not possible or warranted. -/
def Marking.placementOk (m : Marking) : Bool :=
  match m.placement with
  | .instrument | .dataPlate => true
  | .documentsAndPackaging => !m.instrumentMarkable

/-- Arts. 21 and 22: the markings are lawful (`needsNb` from `Procedure.needsNbNumber`). -/
def Marking.lawful (m : Marking) (needsNb : Bool) : Bool :=
  m.ce.lawful && m.metrologyHeightTenthMm == m.ce.heightTenthMm &&
    m.digitsShown == yearDigits m.yearAffixed && orderOk needsNb m.marks && m.placementOk &&
    m.beforePlacing && m.visibleLegibleIndelible

/-- Art. 21(2): a lawful metrology marking is as high as the CE marking. -/
theorem lawful_same_height (m : Marking) (n : Bool) (h : m.lawful n = true) :
    m.metrologyHeightTenthMm = m.ce.heightTenthMm := by
  simp only [Marking.lawful, Bool.and_eq_true, beq_iff_eq] at h
  exact h.1.1.1.1.1.2

/-- Art. 22(5): in a lawful marking the CE marking comes first and the metrology marking
    second. -/
theorem lawful_starts (m : Marking) (n : Bool) (h : m.lawful n = true) :
    m.marks.take 2 = [.ce, .metrology] := by
  simp only [Marking.lawful, Bool.and_eq_true] at h
  have ho := h.1.1.1.2
  match m.marks, ho with
  | .ce :: .metrology :: _, _ => rfl
  | [], ho' => simp [orderOk] at ho'
  | [_], ho' => simp [orderOk] at ho'
  | .ce :: .ce :: _, ho' => simp [orderOk] at ho'
  | .ce :: .nbNumber :: _, ho' => simp [orderOk] at ho'
  | .ce :: .other :: _, ho' => simp [orderOk] at ho'
  | .metrology :: _ :: _, ho' => simp [orderOk] at ho'
  | .nbNumber :: _ :: _, ho' => simp [orderOk] at ho'
  | .other :: _ :: _, ho' => simp [orderOk] at ho'

/-! ## Economic operators (Arts. 8 to 13) -/

/-- Arts. 8(3), 9(2)(a), 10(8): end of the 10-year retention of the technical documentation
    and the EU declaration of conformity after placing on the market. -/
def retentionEnd (placed : Date) : Date := placed.addMonths 120

/-- Art. 8(3): the retention period never ends before placing on the market. -/
theorem placed_le_retentionEnd {placed : Date} (h : placed.Valid) :
    placed ≤ retentionEnd placed :=
  Date.toDays_le_addMonths h 120

/-- Art. 13 second paragraph: end of the period to identify a supplier (10 years after being
    supplied) or a customer (10 years after supplying). -/
def identificationEnd (event : Date) : Date := event.addMonths 120

/-- Art. 13: the customer period ends no earlier than the supplier period. -/
theorem identification_order {received supplied : Date} (h1 : received.Valid)
    (h2 : supplied.Valid) (h : received ≤ supplied) :
    identificationEnd received ≤ identificationEnd supplied :=
  Date.addMonths_mono h1 h2 h 120

/-- Art. 12: an importer or distributor that places an instrument on the market under its own
    name or trade mark, or modifies it so that compliance may be affected, is a manufacturer
    (same rule as Art. 10 of Directive 2014/35/EU, reused from `LowVoltage`). -/
def effectiveRole (r : Role) (ownNameOrMark modifiesAffectingCompliance : Bool) : Role :=
  LowVoltage.effectiveRole r ownNameOrMark modifiesAffectingCompliance

/-- Art. 12: an importer selling under its own brand is a manufacturer. -/
theorem importer_own_brand : effectiveRole .importer true false = .manufacturer := rfl

/-- Art. 12: a distributor that modifies an instrument so that compliance may be affected is a
    manufacturer. -/
theorem distributor_modifies : effectiveRole .distributor false true = .manufacturer := rfl

/-- Art. 9(1), (2): a mandate is valid if written, covers at least keeping the documents for
    10 years, providing information and cooperating, and does not include the obligations of
    Art. 8(1) or drawing up the technical documentation. The tasks are those of
    `LowVoltage.ManufacturerTask` (Arts. 8(1) to 8(9) here match Arts. 6(1) to 6(9) there). -/
def mandateValid (written : Bool) (tasks : List LowVoltage.ManufacturerTask) : Bool :=
  LowVoltage.mandateValid written tasks

/-- Art. 9(1) second subparagraph: a mandate covering design and manufacture is invalid. -/
theorem mandate_no_design (w : Bool) (ts : List LowVoltage.ManufacturerTask) :
    mandateValid w (.designAndManufacture :: ts) = false := by
  simp [mandateValid, LowVoltage.mandateValid, LowVoltage.delegable]

/-- Art. 10(2): what the importer ensures before placing an instrument on the market. -/
structure ImporterChecks where
  /-- Art. 10(2): the conformity assessment of Art. 17 was carried out. -/
  conformityAssessment : Bool := true
  /-- Art. 10(2): the manufacturer drew up the technical documentation. -/
  technicalDocumentation : Bool := true
  /-- Art. 10(2): the CE marking is affixed. -/
  ceMarking : Bool := true
  /-- Art. 10(2): the supplementary metrology marking is affixed. -/
  metrologyMarking : Bool := true
  /-- Art. 10(2): a copy of the EU declaration of conformity and the required documents
      accompany it. -/
  declarationCopy : Bool := true
  /-- Art. 10(2), Art. 8(5): type, batch or serial number. -/
  identification : Bool := true
  /-- Art. 10(2), Art. 8(6): manufacturer's name and postal address. -/
  manufacturerContact : Bool := true
  /-- Art. 10(2) second subparagraph: the importer has reason to believe the instrument does not
      conform. -/
  doubtsConformity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 10(1), (2): the importer may place the instrument on the market. -/
def ImporterChecks.mayPlace (c : ImporterChecks) : Bool :=
  c.conformityAssessment && c.technicalDocumentation && c.ceMarking && c.metrologyMarking &&
    c.declarationCopy && c.identification && c.manufacturerContact && !c.doubtsConformity

/-- Art. 10(2): without the metrology marking the importer may not place the instrument. -/
theorem importer_needs_M (c : ImporterChecks) (h : c.metrologyMarking = false) :
    c.mayPlace = false := by
  simp [ImporterChecks.mayPlace, h]

/-- Art. 11(2): what the distributor verifies before making an instrument available. -/
structure DistributorChecks where
  /-- Art. 11(2): CE marking. -/
  ceMarking : Bool := true
  /-- Art. 11(2): supplementary metrology marking. -/
  metrologyMarking : Bool := true
  /-- Art. 11(2): EU declaration of conformity and required documents. -/
  declaration : Bool := true
  /-- Art. 11(2): instructions and information under Annex I point 9.3 in a language easily
      understood by end-users. -/
  instructions : Bool := true
  /-- Art. 11(2): Arts. 8(5), 8(6) and 10(3) complied with. -/
  operatorDetails : Bool := true
  /-- Art. 11(2) second subparagraph: the distributor has reason to believe the instrument does
      not conform. -/
  doubtsConformity : Bool := false
  deriving DecidableEq, Repr

/-- Art. 11(2): the distributor may make the instrument available. -/
def DistributorChecks.mayMakeAvailable (c : DistributorChecks) : Bool :=
  c.ceMarking && c.metrologyMarking && c.declaration && c.instructions && c.operatorDetails &&
    !c.doubtsConformity

/-- Art. 11(2): a distributor with reason to doubt conformity may not make the instrument
    available, whatever the documents. -/
theorem distributor_doubt (c : DistributorChecks) (h : c.doubtsConformity = true) :
    c.mayMakeAvailable = false := by
  simp [DistributorChecks.mayMakeAvailable, h]

/-! ## Safeguard (Arts. 42, 43 and 45) -/

/-- Art. 42(7): the provisional measure is deemed justified after three months from receipt of
    the information without objection (same rule as Art. 19(7) of Directive 2014/35/EU, reused
    from `LowVoltage`). -/
def deemedJustified (hol : List Date) (received today : Date) (objection : Bool) : Bool :=
  LowVoltage.deemedJustified hol received today objection

/-- Art. 42(7): once deemed justified, the measure stays so. -/
theorem deemedJustified_mono (hol : List Date) (r : Date) {t u : Date} (h : t ≤ u) (o : Bool)
    (ht : deemedJustified hol r t o = true) : deemedJustified hol r u o = true :=
  LowVoltage.deemedJustified_mono hol r h o ht

/-- Art. 42(7): an objection prevents the presumption. -/
theorem objection_blocks (hol : List Date) (r t : Date) :
    deemedJustified hol r t true = false := by
  simp [deemedJustified, LowVoltage.deemedJustified]

/-- Arts. 42(5)(b), 43(3), (4): the shortcoming to which a justified non-compliance is
    attributed. -/
inductive Shortcoming where
  /-- Art. 42(5)(a): the instrument fails to meet the requirements. -/
  | instrument
  /-- Art. 42(5)(b): shortcoming in a harmonised standard. -/
  | harmonisedStandard
  /-- Art. 42(5)(b): shortcoming in a normative document. -/
  | normativeDocument
  deriving DecidableEq, Repr

/-- Art. 43(2) to (4): the consequences of the Commission's decision. -/
inductive Consequence where
  /-- Art. 43(2): all Member States withdraw the instrument. -/
  | withdrawEverywhere
  /-- Art. 43(2) and (3): plus the procedure of Art. 11 of Regulation (EU) No 1025/2012. -/
  | withdrawAndStandardProcedure
  /-- Art. 43(2) and (4): plus the procedure of Art. 16 for normative documents. -/
  | withdrawAndArt16
  /-- Art. 43(2): the Member State withdraws its measure. -/
  | nationalMeasureWithdrawn
  deriving DecidableEq, Repr

/-- Art. 43(2) to (4): consequence of the Commission's decision on the national measure. -/
def art43Consequence (justified : Bool) (s : Shortcoming) : Consequence :=
  if justified then
    match s with
    | .instrument => .withdrawEverywhere
    | .harmonisedStandard => .withdrawAndStandardProcedure
    | .normativeDocument => .withdrawAndArt16
  else .nationalMeasureWithdrawn

/-- Art. 45(1): findings of formal non-compliance. -/
inductive FormalFinding where
  /-- (a) CE or metrology marking affixed in violation of Art. 30 of Regulation 765/2008 or
      Art. 22. -/
  | markingViolation
  /-- (b) CE or metrology marking not affixed. -/
  | markingMissing
  /-- (c) notified body number wrongly affixed or missing. -/
  | nbNumber
  /-- (d) EU declaration of conformity does not accompany the instrument. -/
  | declarationMissing
  /-- (e) EU declaration of conformity not drawn up correctly. -/
  | declarationIncorrect
  /-- (f) technical documentation not available or incomplete. -/
  | technicalDocumentation
  /-- (g) the information of Art. 8(6) or 10(3) absent, false or incomplete. -/
  | contactInformation
  /-- (h) another administrative requirement of Art. 8 or 10 not fulfilled. -/
  | otherAdministrative
  deriving DecidableEq, Repr

/-- Art. 45: the steps a Member State takes. -/
inductive FormalStep where
  /-- Art. 45(1): require the operator to end the non-compliance. -/
  | requireEnd
  /-- Art. 45(2): restrict, prohibit, recall or withdraw. -/
  | restrictOrWithdraw
  deriving DecidableEq, Repr

/-- Art. 45(1), (2): any finding leads to a requirement to end the non-compliance; persistence
    leads to restrictive measures. -/
def art45Steps (findings : List FormalFinding) (persists : Bool) : List FormalStep :=
  if findings.isEmpty then []
  else if persists then [.requireEnd, .restrictOrWithdraw] else [.requireEnd]

/-- Art. 45(2): restrictive measures come only after a finding that persists. -/
theorem restrict_needs_persistence (fs : List FormalFinding) :
    FormalStep.restrictOrWithdraw ∉ art45Steps fs false := by
  unfold art45Steps
  split <;> simp

end EuLaw.InternalMarket.MeasuringInstruments
