import EuLawLean.Time.Calendar
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Digital.CRA

/-!
# Directive 2014/53/EU on radio equipment (Radio Equipment Directive, RED), with the common
# charger (Directive (EU) 2022/2380) and the cybersecurity Delegated Regulation (EU) 2022/30

Source: OJ L 153, 22.5.2014, p. 62, ELI <http://data.europa.eu/eli/dir/2014/53/oj>,
<https://eur-lex.europa.eu/legal-content/EN/TXT/HTML/?uri=CELEX:32014L0053>. Version used: the
consolidated text `02014L0053-20260530` retrieved from CELLAR on 11 December 2026, which
incorporates every amending act CELLAR records: Regulation (EU) 2018/1139 (M1, Annex I
point 3), Directive (EU) 2022/2380 (M2, common charger: Arts. 3(3)(a), 3(4), 3a, 10(8), 12(4),
13(2), 44, 47(3), Annex Ia), Delegated Regulation (EU) 2023/1717 (M3, standard references in
Annex Ia), Directive (EU) 2024/2839 (M4) and Directive (EU) 2024/2749 (M5, emergency procedures,
Arts. 2(1)(27) and (28), 43a to 43e). No amending act is dated after the consolidated version.

Also read on CELLAR in this run:
* Directive (EU) 2022/2380 (OJ L 315, 7.12.2022, p. 30), Arts. 2 to 4 and recitals 12 and 24:
  the application dates of the common charger are in its Art. 2(1), not in the RED itself.
* Delegated Regulation (EU) 2022/30 (OJ L 7, 12.1.2022, p. 6), Arts. 1 to 3, on Art. 3(3)(d),
  (e) and (f) (cybersecurity), and Delegated Regulation (EU) 2023/2444 (OJ L, 2023/2444,
  27.10.2023), which moved its date of application from 1 August 2024 to 1 August 2025 and
  corrected Art. 1(2) ("traffic data or location data").
  The text used for the separate inventory is [02022R0030-20231027](https://eur-lex.europa.eu/eli/reg_del/2022/30/2023-10-27/eng).
  See also [the repeal and recital 5](https://eur-lex.europa.eu/eli/reg_del/2026/339/oj/eng).
* Delegated Regulation (EU) 2026/339 (OJ L, 2026/339, 29.4.2026), found by a CELLAR query for
  acts amending or repealing 2022/30 (only 2023/2444 and 2026/339 are returned): Art. 1 repeals
  Delegated Regulation 2022/30 with effect from 11 December 2027, the date the Cyber Resilience
  Act applies in full (recital 4); recital 5 keeps market surveillance for equipment placed on
  the market from 1 August 2025 to 10 December 2027.
No other delegated or implementing act under the RED was read: in particular the categories
concerned by Art. 3(3)(a) to (c) and (g) to (i) are not modelled. Pending proposals were not
checked against their text; none is modelled.

## Corrections to the brief

* The dates 28 December 2024 (Annex Ia, Part I, points 1.1 to 1.12) and 28 April 2026
  (point 1.13, laptops) are not in Art. 3(4) or Annex Ia: they are in Art. 2(1), second
  subparagraph, of Directive 2022/2380 (dates from which Member States apply their transposing
  measures). Confirmed.
* USB Power Delivery is not triggered by "above 15 W" alone. Annex Ia, Part I, point 3 applies
  to equipment rechargeable by wire "at voltages higher than 5 Volts, currents higher than
  3 Amperes or powers higher than 15 Watts" (disjunctive, as Part II(b) confirms with "or"):
  9 V at 1.5 A (13.5 W) already requires USB PD (`pd_not_only_power`).
* The USB Type-C duty (Part I, point 2) applies only "in so far as" the equipment can be
  recharged by wire: a wireless-only device has no receptacle duty (`wirelessOnly_complies`).
* The pictogram is Art. 3a(2) with Annex Ia Part III; Art. 10(8) is the label (Parts II and IV).
* Delegated Regulation 2022/30 applies from 1 August 2025 only because of Delegated Regulation
  2023/2444; its original date was 1 August 2024. It is repealed from 11 December 2027 by
  Delegated Regulation 2026/339, so Art. 3(3)(d) to (f) bind only items placed on the market
  from 1 August 2025 to 10 December 2027 (`no_cyber_from_repeal`).

## Relation to other modules

`EuLaw.Digital.CRA` (Regulation 2024/2847) contains nothing on the RED itself; its
`applicationDate` (11 December 2027) is reused as the date of repeal of Delegated Regulation
2022/30 (`cyberRepeal_eq_cra`, recital 4 of Delegated Regulation 2026/339). No other CRA/RED
interplay is modelled. Entry into force uses
`Institutions.OfficialJournal.entryIntoForce`; periods use `Date.addMonths`.

## Checked figures and rules

* Art. 1: scope; Art. 1(4): the Low Voltage Directive does not apply; Art. 1(2) and Annex I points 1 to 4 (radio amateurs unless made available,
  marine equipment of Directive 96/98, airborne aviation equipment under Regulation 2018/1139,
  custom-built evaluation kits); Art. 1(3) exclusively public security, defence, State security
  or criminal law activities.
* Art. 2(1)(1) and (4): radio equipment intentionally emits and/or receives radio waves for
  radio communication and/or radiodetermination; radio waves are below 3 000 GHz.
* Art. 3(1)(a), (b), Art. 3(2): apply to all radio equipment. Art. 3(3): only for categories
  specified by delegated act; Art. 3(3)(a) excludes charging devices for Annex Ia categories.
* Art. 3(4), Annex Ia Part I: 13 categories (1.1 handheld mobile phones to 1.13 laptops);
  point 2: USB Type-C receptacle, accessible and operational at all times, and chargeable with
  USB Type-C cables (EN IEC 62680-1-3:2022); point 3: above 5 V, 3 A or 15 W, USB PD
  (EN IEC 62680-1-2:2022) and any additional protocol keeps the full USB PD functionality.
* Directive 2022/2380, Art. 2(1): transposition by 28 December 2023; application from
  28 December 2024 (points 1.1 to 1.12) and 28 April 2026 (point 1.13). Art. 3: entry into force
  on the twentieth day after publication (7 December 2022), i.e. 27 December 2022 (also the date
  in Art. 44(2) of the RED).
* Art. 3a(1): whoever offers the equipment with a charging device also offers it without.
* Art. 3a(2), Annex Ia Part III: pictogram (included / not included), printed on or stuck to the
  packaging, visible and legible, close to the price in distance selling; dimension `a` at
  least 7 mm.
* Art. 10(8), third subparagraph, Annex Ia Parts II and IV: charging information in the
  instructions and on a label (min `XX` W, max `YY` W, `USB PD` if supported); label in the
  instructions and on the packaging or as a sticker; without packaging, sticker on the equipment;
  separate document only where size or nature allows nothing else; dimension `a` at least 7 mm.
  Arts. 12(4) and 13(2): importers and distributors ensure the label is displayed.
* Delegated Regulation 2022/30: Art. 1(1) point (d) for internet-connected radio equipment;
  Art. 1(2) point (e) for equipment processing personal, traffic or location data that is
  internet-connected, for childcare, a toy (Directive 2009/48) or wearable; Art. 1(3) point (f)
  for internet-connected equipment enabling transfers of money, monetary value or virtual
  currency; Art. 2(1): none of (d), (e), (f) for MDR 2017/745 or IVDR 2017/746 equipment;
  Art. 2(2): not (e) or (f) for equipment under Regulations 2018/1139, 2019/2144 or Directive
  2019/520. Applies from 1 August 2025 (Art. 3 as amended by 2023/2444); repealed from
  11 December 2027 (Delegated Regulation 2026/339, Art. 1).
* Art. 17(2): Art. 3(1) and (4) by Annex II, III or IV. Art. 17(3): Art. 3(2) and (3) with
  harmonised standards fully applied, Annex II, III or IV. Art. 17(4): otherwise only Annex III
  or IV.
* Art. 10(3): technical documentation, conformity assessment, then EU declaration of conformity
  and CE marking. Art. 10(4), 11(2)(a), 12(8): keep the documentation 10 years after placing on
  the market. Art. 15: identify suppliers and customers for 10 years. Art. 10(9): copy of the
  EU declaration of conformity or a simplified one with the exact internet address.
* Art. 14: an importer or distributor marketing under its own name or trade mark, or modifying
  equipment so that compliance may be affected, is a manufacturer.
* Art. 19(2): the CE marking on radio equipment may be lower than 5 mm if visible and legible.
  Art. 20(1) and (2): visibly, legibly and indelibly on the equipment or its data plate (unless
  not possible or warranted), also on the packaging, before placing on the market. Art. 20(3):
  followed by the notified body number only where Annex IV is applied. Art. 43c(7): equipment
  authorised under the emergency derogation does not bear the CE marking.
* Art. 47(3): Commission report on unbundling by 28 December 2026. Art. 3(4), fourth
  subparagraph: report on wired-charging categories by 28 December 2025 and every 5 years.
* Art. 48: equipment conforming to the legislation applicable before 13 June 2016 and placed on
  the market before 13 June 2017 may still be made available. Art. 49: transposition by
  12 June 2016, application from 13 June 2016. Art. 50: Directive 1999/5 repealed from
  13 June 2016. Art. 51: entry into force on the twentieth day after publication (22 May 2014),
  i.e. 11 June 2014 (the date in Art. 44(2)).

## Case law

C-192/17 (CELLAR links it to the act) interprets Article 12(1) of Directive 1999/5, the
predecessor: a manufacturer using the Annex III procedure of that directive with harmonised
standards need not add the number of a notified body it consulted voluntarily. It is cited only
as predecessor case law; Art. 20(3) of the RED ties the number to Annex IV.

## Assumptions

* Event: the dates of application (common charger, Delegated Regulation 2022/30) are tested
  against the date the individual item is placed on the market (recital 24 of Directive
  2022/2380 speaks of equipment economic operators "intend to place on the Union market"). For
  Art. 3a and the label duties of importers and distributors, which attach to making available
  to consumers, the same trigger is used; this is a doubt for the maintainer.
* Category membership (Annex Ia Part I, point 1) is an input; recital 12 of Directive 2022/2380
  (rechargeable battery only; cameras exclusively for the audiovisual or security sector
  excluded; earbuds with their case; laptops include notebooks, hybrids, netbooks) is applied
  by the user when choosing the category.
* Voltage, current and power are the maximum wired charging capabilities in mV, mA and mW,
  independent inputs. Label powers are whole Watts.
* Lengths are in tenths of a millimetre. A frequency is in kHz and is the operating frequency of
  the intended emission or reception.
* Qualitative requirements (Art. 3(1) and (2), "visible and legible", "accessible and
  operational") are Boolean inputs.
* Annex Ia, Part IV, point 2 says `USB PD` "shall be displayed if" the equipment supports it;
  `labelOk` also rejects `USB PD` on equipment without it, as that would misstate the
  charging protocol required by Part II(b).
* Art. 10(8): the separate document is allowed wherever size or nature allows nothing else,
  whether or not there is packaging.
* Annex Ia, Part I, point 3.2 is met when there is no additional charging protocol.
* One conformity assessment procedure is chosen for all applicable essential requirements in
  `assessmentOk`; Art. 17 allows a mix, which `allowed` models per requirement.
-/

namespace EuLaw.Digital.RadioEquipment

open EuLaw.Time

/-! ## Timeline (Arts. 44, 48 to 51; Directive 2022/2380, Arts. 2 and 3) -/

/-- Art. 51: publication of the Directive in the Official Journal (OJ L 153, 22.5.2014). -/
def published : Date := ⟨2014, 5, 22⟩

/-- Art. 51: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 51 (and Art. 44(2), "from 11 June 2014"): entry into force on 11 June 2014. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2014, 6, 11⟩ := by decide

/-- Art. 49(1): transposition deadline, 12 June 2016. -/
def transpositionDeadline : Date := ⟨2016, 6, 12⟩

/-- Art. 49(1) and Art. 50: application of the national measures and repeal of Directive
1999/5/EC from 13 June 2016. -/
def applicationDate : Date := ⟨2016, 6, 13⟩

/-- Art. 48: equipment had to be placed on the market before 13 June 2017 to benefit from the
transitional provision. -/
def transitionalCutoff : Date := ⟨2017, 6, 13⟩

/-- Art. 48: Member States may not impede the making available or putting into service of radio
equipment that conforms to the Union harmonisation legislation applicable before 13 June 2016
and was placed on the market before 13 June 2017. -/
def art48Protected (conformsPriorLegislation : Bool) (placed : Date) : Bool :=
  conformsPriorLegislation && decide (placed < transitionalCutoff)

/-- Directive 2022/2380, Art. 3: publication (OJ L 315, 7.12.2022). -/
def amendmentPublished : Date := ⟨2022, 12, 7⟩

/-- Directive 2022/2380, Art. 3: entry into force on the twentieth day following publication. -/
def amendmentInForce : Date := Institutions.OfficialJournal.entryIntoForce amendmentPublished none

/-- Directive 2022/2380, Art. 3, and RED Art. 44(2) ("from 27 December 2022"). -/
theorem amendmentInForce_eq : amendmentInForce = ⟨2022, 12, 27⟩ := by decide

/-- Directive 2022/2380, Art. 2(1), first subparagraph: transposition by 28 December 2023. -/
def amendmentTransposition : Date := ⟨2023, 12, 28⟩

/-- Directive 2022/2380, Art. 2(1), second subparagraph: application from 28 December 2024 for
Annex Ia, Part I, points 1.1 to 1.12. -/
def chargerDate : Date := ⟨2024, 12, 28⟩

/-- Directive 2022/2380, Art. 2(1), second subparagraph: application from 28 April 2026 for
Annex Ia, Part I, point 1.13 (laptops). -/
def laptopDate : Date := ⟨2026, 4, 28⟩

/-- Art. 3(4), sixth subparagraph: standardisation request on wireless charging by
28 December 2024. -/
def wirelessStandardisationRequest : Date := ⟨2024, 12, 28⟩

/-- Art. 3(4), fourth subparagraph: report on the categories rechargeable by wire, first by
28 December 2025 and every 5 years thereafter (`n = 0` is the first report). -/
def chargingReportDeadline (n : Nat) : Date := ⟨2025 + 5 * n, 12, 28⟩

/-- Art. 47(3): report on unbundling of charging devices and cables by 28 December 2026. -/
def unbundlingReportDeadline : Date := ⟨2026, 12, 28⟩

/-- Art. 47(1): Member States' reports by 12 December 2027 and every 5 years thereafter. -/
def memberStateReportDeadline (n : Nat) : Date := ⟨2027 + 5 * n, 12, 12⟩

/-- Directive 2022/2380, Art. 2(1): the general and the laptop dates are in order, and both
follow transposition. -/
theorem charger_dates_order :
    amendmentTransposition < chargerDate ∧ chargerDate < laptopDate := by decide

/-! ## Scope (Art. 1, Art. 2(1)(1) and (4), Annex I) -/

/-- Facts on a product for Art. 1 and Art. 2(1)(1). -/
structure ScopeFacts where
  /-- Art. 2(1)(1): an electrical or electronic product. -/
  electricalOrElectronic : Bool
  /-- Art. 2(1)(1): intentionally emits and/or receives radio waves, possibly once completed
  with an accessory such as an antenna. -/
  intentionallyRadiates : Bool
  /-- Art. 2(1)(1): for radio communication and/or radiodetermination. -/
  forCommunicationOrDetermination : Bool
  /-- Art. 2(1)(4): operating frequency of the intended emission or reception, in kHz. -/
  frequency_kHz : Nat
  /-- Annex I, point 1: radio amateur equipment not made available on the market (kits,
  equipment modified by and for radio amateurs, home-built experimental equipment). -/
  amateurNotMadeAvailable : Bool
  /-- Annex I, point 2: marine equipment within Directive 96/98/EC. -/
  marineEquipment : Bool
  /-- Annex I, point 3: aviation equipment within Regulation 2018/1139, intended exclusively for
  airborne use, under point 3(a) or (b). -/
  airborneAviation : Bool
  /-- Annex I, point 4: custom-built evaluation kits for professionals at R&D facilities. -/
  evaluationKit : Bool
  /-- Art. 1(3): used exclusively for public security, defence, State security or the
  activities of the State in criminal law. -/
  exclusivelySecurity : Bool
  deriving Repr

/-- Art. 2(1)(4): radio waves are below 3 000 GHz, i.e. 3 000 000 000 kHz. -/
def radioWaveLimit_kHz : Nat := 3000000000

/-- Art. 2(1)(1) and (4): the product is radio equipment. -/
def ScopeFacts.isRadioEquipment (s : ScopeFacts) : Bool :=
  s.electricalOrElectronic && s.intentionallyRadiates && s.forCommunicationOrDetermination &&
    decide (s.frequency_kHz < radioWaveLimit_kHz)

/-- Art. 1(2) and Annex I: the product is excluded equipment. -/
def ScopeFacts.annexI (s : ScopeFacts) : Bool :=
  s.amateurNotMadeAvailable || s.marineEquipment || s.airborneAviation || s.evaluationKit

/-- Art. 1(1) to (3): the Directive applies. -/
def ScopeFacts.inScope (s : ScopeFacts) : Bool :=
  s.isRadioEquipment && !s.annexI && !s.exclusivelySecurity

/-- Art. 1(4): radio equipment within the scope is not subject to the Low Voltage Directive
2014/35/EU; its safety objectives apply only through Art. 3(1)(a), with no voltage limit. -/
def ScopeFacts.lowVoltageDirectiveApplies (s : ScopeFacts) : Bool := !s.inScope

/-- Art. 1(2) and (3): any Annex I ground or exclusive security use takes the product out. -/
theorem excluded_out_of_scope (s : ScopeFacts) (h : s.annexI = true ∨ s.exclusivelySecurity = true) :
    s.inScope = false := by
  unfold ScopeFacts.inScope
  rcases h with h | h <;> simp [h]

/-! ## Common charger: categories and dates (Art. 3(4), Annex Ia Part I, point 1) -/

/-- Annex Ia, Part I, point 1: the categories or classes subject to the charging
specifications. -/
inductive Category where
  /-- Point 1.1. -/
  | mobilePhone
  /-- Point 1.2. -/
  | tablet
  /-- Point 1.3. -/
  | digitalCamera
  /-- Point 1.4. -/
  | headphones
  /-- Point 1.5. -/
  | headset
  /-- Point 1.6. -/
  | handheldConsole
  /-- Point 1.7. -/
  | portableSpeaker
  /-- Point 1.8. -/
  | eReader
  /-- Point 1.9. -/
  | keyboard
  /-- Point 1.10. -/
  | mouse
  /-- Point 1.11. -/
  | portableNavigation
  /-- Point 1.12. -/
  | earbuds
  /-- Point 1.13. -/
  | laptop
  deriving DecidableEq, Repr

/-- Annex Ia, Part I, point 1: the 13 categories in order. -/
def Category.all : List Category :=
  [.mobilePhone, .tablet, .digitalCamera, .headphones, .headset, .handheldConsole,
   .portableSpeaker, .eReader, .keyboard, .mouse, .portableNavigation, .earbuds, .laptop]

/-- Annex Ia, Part I, point 1: the list has 13 entries and is complete. -/
theorem Category.all_complete (c : Category) : c ∈ Category.all ∧ Category.all.length = 13 := by
  cases c <;> decide

/-- Directive 2022/2380, Art. 2(1): date from which each category is subject. -/
def Category.appliesFrom : Category → Date
  | .laptop => laptopDate
  | _ => chargerDate

/-- Directive 2022/2380, Art. 2(1): the category is subject for an item placed on the market on
`placed` (see Assumptions). -/
def Category.subject (c : Category) (placed : Date) : Bool := decide (c.appliesFrom ≤ placed)

/-- Directive 2022/2380, Art. 2(1): once subject, always subject (monotone in time). -/
theorem Category.subject_mono (c : Category) {d d' : Date} (h : d ≤ d')
    (hc : c.subject d = true) : c.subject d' = true := by
  unfold Category.subject at *
  simp only [decide_eq_true_eq] at *
  exact Nat.le_trans hc h

/-- Directive 2022/2380, Art. 2(1): if laptops are subject, every category is. -/
theorem laptop_subject_all {d : Date} (h : Category.laptop.subject d = true) (c : Category) :
    c.subject d = true := by
  have hle : chargerDate ≤ laptopDate := by decide
  unfold Category.subject at *
  simp only [decide_eq_true_eq] at *
  cases c <;> simp only [Category.appliesFrom] at * <;>
    first | exact h | exact Nat.le_trans hle h

/-- Directive 2022/2380, Art. 2(1): every category is subject from 28 April 2026. -/
theorem all_subject_from_laptopDate (c : Category) : c.subject laptopDate = true :=
  laptop_subject_all (by decide) c

/-! ## Common charger: technical specifications (Annex Ia, Part I, points 2 and 3) -/

/-- Wired charging capabilities of an item (Annex Ia, Part I, points 2 and 3). -/
structure Charging where
  /-- Point 2: capable of being recharged by means of wired charging. -/
  wired : Bool
  /-- Point 3: maximum wired charging voltage, in mV. -/
  maxVoltage_mV : Nat
  /-- Point 3: maximum wired charging current, in mA. -/
  maxCurrent_mA : Nat
  /-- Point 3: maximum wired charging power, in mW. -/
  maxPower_mW : Nat
  /-- Point 2.1: equipped with the USB Type-C receptacle (EN IEC 62680-1-3:2022). -/
  usbCReceptacle : Bool
  /-- Point 2.1: the receptacle remains accessible and operational at all times. -/
  receptacleAccessible : Bool
  /-- Point 2.2: capable of being charged with cables complying with EN IEC 62680-1-3:2022. -/
  usbCCables : Bool
  /-- Point 3.1: incorporates USB Power Delivery (EN IEC 62680-1-2:2022). -/
  usbPD : Bool
  /-- Point 3.2: any additional charging protocol allows the full functionality of USB PD (`true`
  when there is no additional protocol). -/
  otherProtocolsKeepPD : Bool
  deriving Repr

/-- Annex Ia, Part I, point 3: wired charging above 5 V, 3 A or 15 W (strictly higher). -/
def Charging.fast (c : Charging) : Bool :=
  c.wired && (decide (c.maxVoltage_mV > 5000) || decide (c.maxCurrent_mA > 3000) ||
    decide (c.maxPower_mW > 15000))

/-- Annex Ia, Part I, point 2: USB Type-C receptacle and cables, in so far as rechargeable by
wire. -/
def Charging.point2 (c : Charging) : Bool :=
  !c.wired || (c.usbCReceptacle && c.receptacleAccessible && c.usbCCables)

/-- Annex Ia, Part I, point 3: USB PD, and additional protocols keep it, for fast charging. -/
def Charging.point3 (c : Charging) : Bool :=
  !c.fast || (c.usbPD && c.otherProtocolsKeepPD)

/-- Annex Ia, Part I, points 2 and 3 together. -/
def Charging.partI (c : Charging) : Bool := c.point2 && c.point3

/-- Annex Ia, Part I, point 3: the fast-charging trigger is monotone in each capability. -/
theorem Charging.fast_mono {c c' : Charging} (hw : c.wired = c'.wired)
    (hv : c.maxVoltage_mV ≤ c'.maxVoltage_mV) (hi : c.maxCurrent_mA ≤ c'.maxCurrent_mA)
    (hp : c.maxPower_mW ≤ c'.maxPower_mW) (h : c.fast = true) : c'.fast = true := by
  unfold Charging.fast at *
  simp only [Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at *
  obtain ⟨h1, h2⟩ := h
  exact ⟨hw ▸ h1, by omega⟩

/-- Annex Ia, Part I, points 2 and 3 apply "in so far as" the equipment is rechargeable by wire:
a wireless-only device meets Part I whatever its connectors. -/
theorem wirelessOnly_complies (c : Charging) (h : c.wired = false) : c.partI = true := by
  simp [Charging.partI, Charging.point2, Charging.point3, Charging.fast, h]

/-- Annex Ia, Part I, point 3: USB PD is never needed at or below 5 V, 3 A and 15 W. -/
theorem no_pd_at_basic (c : Charging) (hv : c.maxVoltage_mV ≤ 5000) (hi : c.maxCurrent_mA ≤ 3000)
    (hp : c.maxPower_mW ≤ 15000) : c.fast = false := by
  unfold Charging.fast
  have h1 : ¬ c.maxVoltage_mV > 5000 := by omega
  have h2 : ¬ c.maxCurrent_mA > 3000 := by omega
  have h3 : ¬ c.maxPower_mW > 15000 := by omega
  simp [h1, h2, h3]

/-- Annex Ia, Part I, point 3 (witness): a phone charging at 9 V and 1.5 A (13.5 W), with USB-C
but without USB PD. -/
def phone9V : Charging :=
  { wired := true, maxVoltage_mV := 9000, maxCurrent_mA := 1500, maxPower_mW := 13500,
    usbCReceptacle := true, receptacleAccessible := true, usbCCables := true,
    usbPD := false, otherProtocolsKeepPD := false }

/-- Annex Ia, Part I, point 3 (counterexample to "USB PD above 15 W"): 9 V at 1.5 A is only
13.5 W, yet USB PD is required because the voltage exceeds 5 V. -/
theorem pd_not_only_power : phone9V.maxPower_mW ≤ 15000 ∧ phone9V.fast = true ∧
    phone9V.partI = false := by decide

/-! ## Common charger: obligations by category and date (Art. 3(4)) -/

/-- Art. 3(4) and Annex Ia: an item of radio equipment for the charging rules. -/
structure Equipment where
  /-- Annex Ia, Part I, point 1: its category, if listed. -/
  category : Option Category
  /-- Annex Ia, Part I, points 2 and 3: its charging capabilities. -/
  charging : Charging
  deriving Repr

/-- Art. 3(4) with Directive 2022/2380, Art. 2(1): the charging specifications apply to the
item placed on the market on `placed`. -/
def art3_4Applies (e : Equipment) (placed : Date) : Bool :=
  match e.category with
  | some c => c.subject placed
  | none => false

/-- Art. 3(4): the item complies with the charging specifications that apply to it. -/
def art3_4Compliant (e : Equipment) (placed : Date) : Bool :=
  !art3_4Applies e placed || e.charging.partI

/-- Art. 3(4): applicability is monotone in the placing date. -/
theorem art3_4Applies_mono (e : Equipment) {d d' : Date} (h : d ≤ d')
    (ha : art3_4Applies e d = true) : art3_4Applies e d' = true := by
  unfold art3_4Applies at *
  cases hc : e.category with
  | none => simp [hc] at ha
  | some c => simp only [hc] at ha ⊢; exact c.subject_mono h ha

/-- Art. 3(4): an item compliant if placed later is compliant if placed earlier (the
obligation only grows). -/
theorem art3_4Compliant_antitone (e : Equipment) {d d' : Date} (h : d ≤ d')
    (hc : art3_4Compliant e d' = true) : art3_4Compliant e d = true := by
  unfold art3_4Compliant at *
  cases ha : art3_4Applies e d with
  | false => rfl
  | true =>
    have := art3_4Applies_mono e h ha
    simp only [this, Bool.not_true, Bool.false_or] at hc
    simp [hc]

/-- Art. 3(4): equipment outside Annex Ia, Part I, point 1 (for example a smartwatch) has no
charging obligation, whatever its date. -/
theorem unlisted_no_obligation (e : Equipment) (h : e.category = none) (d : Date) :
    art3_4Compliant e d = true := by
  simp [art3_4Compliant, art3_4Applies, h]

/-! ## Unbundling and pictogram (Art. 3a, Annex Ia Part III) -/

/-- Art. 3a(1): what an economic operator offers to consumers and other end-users. -/
structure Offer where
  /-- The equipment is offered together with a charging device. -/
  withCharger : Bool
  /-- The equipment is offered without any charging device. -/
  withoutCharger : Bool
  deriving Repr

/-- Art. 3a(1): an offer with a charging device requires an offer without one. -/
def art3a_1 (subject : Bool) (o : Offer) : Bool := !subject || !o.withCharger || o.withoutCharger

/-- Art. 3a(1): selling only without a charging device always complies. -/
theorem withoutOnly_complies (subject : Bool) : art3a_1 subject ⟨false, true⟩ = true := by
  cases subject <;> rfl

/-- Art. 3a(1): selling only with a charging device infringes when the equipment is subject. -/
theorem bundledOnly_infringes : art3a_1 true ⟨true, false⟩ = false := rfl

/-- Annex Ia, Part III, point 2, and Part IV, point 3: dimension `a` at least 7 mm (70 tenths). -/
def minDimensionA : Nat := 70

/-- Art. 3a(2) and Annex Ia, Part III: the pictogram as displayed. -/
structure Pictogram where
  /-- Part III, point 1: the format shown says a charging device is included (1.1) or not
  (1.2). -/
  saysIncluded : Bool
  /-- Part III, point 2: dimension `a`, in tenths of a millimetre. -/
  dimensionA : Nat
  /-- Art. 3a(2): printed on the packaging or affixed to it as a sticker. -/
  onPackaging : Bool
  /-- Art. 3a(2) and Part III, point 2: visible and legible. -/
  visibleLegible : Bool
  /-- Art. 3a(2): in distance selling, displayed close to the price indication. -/
  closeToPrice : Bool
  deriving Repr

/-- Art. 3a(2) and Annex Ia, Part III: the pictogram is correct. -/
def pictogramOk (chargerIncluded distanceSelling : Bool) (p : Pictogram) : Bool :=
  (p.saysIncluded == chargerIncluded) && decide (minDimensionA ≤ p.dimensionA) && p.onPackaging &&
    p.visibleLegible && (!distanceSelling || p.closeToPrice)

/-! ## Label (Art. 10(8), Arts. 12(4), 13(2), Annex Ia Parts II and IV) -/

/-- Annex Ia, Part II(a): the charging powers of the item, in whole Watts. -/
structure PowerNeeds where
  /-- Minimum power required to charge the item (`XX`). -/
  minW : Nat
  /-- Power required to reach the maximum charging speed (`YY`). -/
  maxW : Nat
  deriving Repr

/-- Art. 10(8), third subparagraph: where the label is displayed. -/
inductive Placement where
  /-- Printed on the packaging. -/
  | packaging
  /-- Affixed to the packaging as a sticker. -/
  | stickerOnPackaging
  /-- In the absence of packaging, a sticker affixed to the equipment. -/
  | stickerOnEquipment
  /-- Where size or nature allows nothing else, a separate accompanying document. -/
  | separateDocument
  deriving DecidableEq, Repr

/-- Art. 10(8), third subparagraph: the placement is allowed. -/
def placementOk (hasPackaging sizeAllowsOtherwise : Bool) : Placement → Bool
  | .packaging | .stickerOnPackaging => hasPackaging
  | .stickerOnEquipment => !hasPackaging
  | .separateDocument => !sizeAllowsOtherwise

/-- Art. 10(8) and Annex Ia, Part IV: the label as displayed. -/
structure Label where
  /-- Part IV, point 2: figure replacing `XX`. -/
  shownMinW : Nat
  /-- Part IV, point 2: figure replacing `YY`. -/
  shownMaxW : Nat
  /-- Part IV, point 2: the abbreviation `USB PD` is displayed. -/
  showsUSBPD : Bool
  /-- Part IV, point 3: dimension `a`, in tenths of a millimetre. -/
  dimensionA : Nat
  /-- Art. 10(8): the label is also printed in the instructions. -/
  inInstructions : Bool
  /-- Art. 10(8): where the label is displayed with the item. -/
  placement : Placement
  /-- Art. 10(8) and Part IV, point 3: visible and legible. -/
  visibleLegible : Bool
  /-- Art. 10(8): in distance selling, displayed close to the price indication. -/
  closeToPrice : Bool
  deriving Repr

/-- Art. 10(8), third subparagraph, and Annex Ia, Parts II and IV: the label is correct. -/
def labelOk (c : Charging) (n : PowerNeeds) (hasPackaging sizeAllowsOtherwise distanceSelling : Bool)
    (l : Label) : Bool :=
  l.shownMinW == n.minW && l.shownMaxW == n.maxW && (l.showsUSBPD == c.usbPD) &&
    decide (minDimensionA ≤ l.dimensionA) && l.inInstructions &&
    placementOk hasPackaging sizeAllowsOtherwise l.placement && l.visibleLegible &&
    (!distanceSelling || l.closeToPrice)

/-- Economic operators (Art. 2(1)(16)). -/
inductive Operator where
  /-- Art. 2(1)(12). -/
  | manufacturer
  /-- Art. 2(1)(13). -/
  | authorisedRepresentative
  /-- Art. 2(1)(14). -/
  | importer
  /-- Art. 2(1)(15). -/
  | distributor
  deriving DecidableEq, Repr

/-- Art. 3a(1) and (2): the unbundling and pictogram duties rest on every economic operator. -/
def pictogramDuty (_ : Operator) : Bool := true

/-- Arts. 10(8), 12(4) and 13(2): the label duty rests on manufacturers, importers and
distributors making the equipment available to consumers; the authorised representative has
only the tasks of its mandate (Art. 11). -/
def labelDuty : Operator → Bool
  | .authorisedRepresentative => false
  | _ => true

/-- Art. 14: an importer or distributor marketing under its own name or trade mark, or modifying
the equipment so that compliance may be affected, is a manufacturer. -/
def effectiveRole (r : Operator) (ownNameOrMark modifies : Bool) : Operator :=
  match r with
  | .importer | .distributor => if ownNameOrMark || modifies then .manufacturer else r
  | _ => r

/-- Art. 14: a rebranding distributor bears the manufacturer's obligations. -/
theorem rebranding_distributor :
    effectiveRole .distributor true false = .manufacturer := rfl

/-- Arts. 3a and 10(8): an offer of an item to consumers and other end-users. -/
structure Listing where
  /-- The item. -/
  equipment : Equipment
  /-- Annex Ia, Part II(a): its charging powers. -/
  power : PowerNeeds
  /-- Art. 3a(1): what is offered. -/
  offer : Offer
  /-- This listing includes a charging device. -/
  chargerIncluded : Bool
  /-- Distance selling. -/
  distanceSelling : Bool
  /-- Art. 10(8): the item has packaging. -/
  hasPackaging : Bool
  /-- Art. 10(8): size or nature allows a label other than a separate document. -/
  sizeAllowsOtherwise : Bool
  /-- Art. 3a(2): the pictogram. -/
  pictogram : Pictogram
  /-- Art. 10(8): the label. -/
  label : Label
  deriving Repr

/-- Arts. 3(4), 3a and 10(8): all charging duties for a listing of an item placed on the market
on `placed`. Nothing is due for equipment not subject to Art. 3(4). -/
def chargingDuties (l : Listing) (placed : Date) : Bool :=
  !art3_4Applies l.equipment placed ||
    (l.equipment.charging.partI && art3a_1 true l.offer &&
      pictogramOk l.chargerIncluded l.distanceSelling l.pictogram &&
      labelOk l.equipment.charging l.power l.hasPackaging l.sizeAllowsOtherwise l.distanceSelling
        l.label)

/-- Arts. 3(4), 3a and 10(8): the charging duties only grow with time. -/
theorem chargingDuties_antitone (l : Listing) {d d' : Date} (h : d ≤ d')
    (hc : chargingDuties l d' = true) : chargingDuties l d = true := by
  unfold chargingDuties at *
  cases ha : art3_4Applies l.equipment d with
  | false => rfl
  | true =>
    have := art3_4Applies_mono l.equipment h ha
    simp only [this, Bool.not_true, Bool.false_or] at hc
    simp [hc]

/-! ## Essential requirements (Art. 3) and Delegated Regulation 2022/30 -/

/-- Art. 3(3), first subparagraph: points (a) to (i). -/
inductive Point3 where
  | a | b | c | d | e | f | g | h | i
  deriving DecidableEq, Repr

/-- Art. 3: the essential requirements. -/
inductive Requirement where
  /-- Art. 3(1)(a): health and safety, Directive 2014/35 objectives, no voltage limit. -/
  | safety
  /-- Art. 3(1)(b): electromagnetic compatibility (Directive 2014/30). -/
  | emc
  /-- Art. 3(2): efficient use of radio spectrum. -/
  | spectrum
  /-- Art. 3(3): a point specified by delegated act. -/
  | art3_3 (p : Point3)
  /-- Art. 3(4): charging specifications of Annex Ia. -/
  | charging
  deriving DecidableEq, Repr

/-- Delegated Regulation 2022/30, Art. 3: twentieth day following publication in
OJ L 7 of 12 January 2022. -/
def delegatedActInForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2022, 1, 12⟩ (some .twentiethDay)

/-- Delegated Regulation 2023/2444, Arts. 1 and 3: the postponement entered into force
on the day of its publication in the Official Journal. -/
def postponementInForce : Date := ⟨2023, 10, 27⟩

/-- Delegated Regulation 2026/339, Art. 2: the repealing act enters into force on the
twentieth day following publication. Its Art. 1 sets a later date for the repeal. -/
def repealingActInForce : Date :=
  Institutions.OfficialJournal.entryIntoForce ⟨2026, 4, 29⟩ (some .twentiethDay)

/-- Delegated Regulation 2022/30, Art. 3 as amended by Delegated Regulation 2023/2444: applies
from 1 August 2025. -/
def cyberDate : Date := ⟨2025, 8, 1⟩

/-- Delegated Regulation 2022/30, Art. 3, original wording: 1 August 2024. -/
def cyberOriginalDate : Date := ⟨2024, 8, 1⟩

/-- Art. 1 of Delegated Regulation 2026/339: Delegated Regulation 2022/30 is repealed with effect
from 11 December 2027. -/
def cyberRepeal : Date := ⟨2027, 12, 11⟩

/-- Art. 3 of 2022/30, Arts. 1 and 3 of 2023/2444 and Arts. 1 and 2 of 2026/339:
the one-year postponement preceded the original start. The repealing act itself
entered into force during the application period. -/
theorem delegated_act_timeline :
    delegatedActInForce < postponementInForce ∧ postponementInForce < cyberOriginalDate ∧
    cyberOriginalDate.addMonths 12 = cyberDate ∧ cyberDate < repealingActInForce ∧
    repealingActInForce < cyberRepeal := by decide

/-- Recital 4 of Delegated Regulation 2026/339: the repeal takes effect on the date from which the
Cyber Resilience Act applies in full (`CRA.applicationDate`, Art. 71(2) of Regulation
2024/2847). -/
theorem cyberRepeal_eq_cra : cyberRepeal = CRA.applicationDate := rfl

/-- Art. 3(3)(d), (e), (f), as specified by Arts. 1 and 2 of Delegated Regulation 2022/30: the
facts that matter. -/
structure CyberFacts where
  /-- Art. 1(1): can communicate itself over the internet, directly or via other equipment. -/
  internetConnected : Bool
  /-- Art. 1(2): capable of processing personal data, traffic data or location data. -/
  processesData : Bool
  /-- Art. 1(2)(b): designed or intended exclusively for childcare. -/
  childcare : Bool
  /-- Art. 1(2)(c): covered by Directive 2009/48/EC (toys). -/
  toy : Bool
  /-- Art. 1(2)(d): designed or intended to be worn on, strapped to or hung from the body or
  clothing. -/
  wearable : Bool
  /-- Art. 1(3): enables the transfer of money, monetary value or virtual currency. -/
  transfersMoney : Bool
  /-- Art. 2(1): Regulation 2017/745 or 2017/746 also applies. -/
  medicalDevice : Bool
  /-- Art. 2(2): Regulation 2018/1139, Regulation 2019/2144 or Directive 2019/520 also
  applies. -/
  aviationVehicleOrToll : Bool
  deriving Repr

/-- Delegated Regulation 2022/30, Art. 1(1) and Art. 2(1): point (d) applies. -/
def CyberFacts.pointD (f : CyberFacts) : Bool := f.internetConnected && !f.medicalDevice

/-- Delegated Regulation 2022/30, Art. 1(2) and Art. 2: point (e) applies. -/
def CyberFacts.pointE (f : CyberFacts) : Bool :=
  f.processesData && (f.internetConnected || f.childcare || f.toy || f.wearable) &&
    !f.medicalDevice && !f.aviationVehicleOrToll

/-- Delegated Regulation 2022/30, Art. 1(3) and Art. 2: point (f) applies. -/
def CyberFacts.pointF (f : CyberFacts) : Bool :=
  f.internetConnected && f.transfersMoney && !f.medicalDevice && !f.aviationVehicleOrToll

/-- Arts. 1 to 3 of Delegated Regulation 2022/30, and Art. 1 of Delegated Regulation 2026/339: the
Art. 3(3) points (d), (e), (f) applicable to an item placed on the market on `placed`, from
1 August 2025 to 10 December 2027 (recital 5 of Delegated Regulation 2026/339). -/
def cyberPoints (f : CyberFacts) (placed : Date) : List Point3 :=
  if cyberDate ≤ placed ∧ placed < cyberRepeal then
    (if f.pointD then [.d] else []) ++ (if f.pointE then [.e] else []) ++
      (if f.pointF then [.f] else [])
  else []

/-- Art. 3(1), (2), (3) (as specified by Delegated Regulation 2022/30) and (4): the essential
requirements applicable to an item placed on the market on `placed`. -/
def requirements (e : Equipment) (f : CyberFacts) (placed : Date) : List Requirement :=
  [.safety, .emc, .spectrum] ++ (cyberPoints f placed).map .art3_3 ++
    (if art3_4Applies e placed then [.charging] else [])

/-- Art. 3(1) and (2): safety, EMC and spectrum always apply. -/
theorem base_always (e : Equipment) (f : CyberFacts) (d : Date) :
    Requirement.safety ∈ requirements e f d ∧ Requirement.emc ∈ requirements e f d ∧
      Requirement.spectrum ∈ requirements e f d := by
  simp [requirements]

/-- Delegated Regulation 2022/30, Art. 2(1): no cybersecurity point for medical devices. -/
theorem medical_no_cyber (f : CyberFacts) (h : f.medicalDevice = true) (d : Date) :
    cyberPoints f d = [] := by
  simp [cyberPoints, CyberFacts.pointD, CyberFacts.pointE, CyberFacts.pointF, h]

/-- Art. 3 of Delegated Regulation 2022/30 (as amended by 2023/2444): nothing applies before
1 August 2025. -/
theorem no_cyber_before (f : CyberFacts) {d : Date} (h : d < cyberDate) : cyberPoints f d = [] := by
  unfold cyberPoints
  have : ¬ (cyberDate ≤ d ∧ d < cyberRepeal) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h h'.1)
  simp only [this, ite_false]

/-- Art. 1 of Delegated Regulation 2026/339: nothing applies to items placed on the market from
11 December 2027 (the CRA then governs their cybersecurity). -/
theorem no_cyber_from_repeal (f : CyberFacts) {d : Date} (h : cyberRepeal ≤ d) :
    cyberPoints f d = [] := by
  unfold cyberPoints
  have : ¬ (cyberDate ≤ d ∧ d < cyberRepeal) := fun h' => Nat.lt_irrefl _ (Nat.lt_of_lt_of_le h'.2 h)
  simp only [this, ite_false]

/-- Arts. 1 to 3 of 2022/30 and recital 5 of 2026/339: which points concerning
an earlier placement remain relevant to market surveillance on the assessment day?
Use the first placing on the Union market, independently of any later resale.
`none` means the item has not yet been placed. `some []` means no point under this
delegated act. This does not decide compliance, sanctions or other applicable legislation. -/
def pointsForReview (f : CyberFacts) (placed assessed : Date) : Option (List Point3) :=
  if placed ≤ assessed then some (cyberPoints f placed) else none

/-- Recital 5 of 2026/339: a later review of the same placement, even after repeal,
does not change the applicable points. -/
theorem review_stable (f : CyberFacts) {placed first later : Date}
    (placedByFirst : placed ≤ first) (chronology : first ≤ later) :
    pointsForReview f placed later = pointsForReview f placed first := by
  have placedByLater : placed ≤ later := Nat.le_trans placedByFirst chronology
  simp [pointsForReview, placedByFirst, placedByLater]

/-- Art. 1 and recital 5 of 2026/339: after repeal a point that applied at placement
is still relevant to a review, even though a new placement that day attracts none. -/
theorem repeal_distinguishes_placements (f : CyberFacts) {placed assessed : Date} (p : Point3)
    (applied : p ∈ cyberPoints f placed) (after : cyberRepeal ≤ assessed) :
    (∃ points, pointsForReview f placed assessed = some points ∧ p ∈ points) ∧
    pointsForReview f assessed assessed = some [] := by
  have before : placed < cyberRepeal := by
    apply Classical.byContradiction
    intro h
    have late : cyberRepeal ≤ placed := Nat.le_of_not_gt h
    simp [no_cyber_from_repeal f late] at applied
  have le : placed ≤ assessed := Nat.le_trans (Nat.le_of_lt before) after
  exact ⟨⟨cyberPoints f placed, by simp [pointsForReview, le], applied⟩,
    by simp [pointsForReview, no_cyber_from_repeal f after, show assessed ≤ assessed from Nat.le_refl _]⟩

/-- Art. 3 of Delegated Regulation 2022/30 and Art. 1 of Delegated Regulation 2026/339: within
the window the cybersecurity points only grow with the placing date. -/
theorem cyberPoints_mono (f : CyberFacts) {d d' : Date} (h : d ≤ d') (h' : d' < cyberRepeal)
    (p : Point3) (hp : p ∈ cyberPoints f d) : p ∈ cyberPoints f d' := by
  unfold cyberPoints at *
  by_cases hd : cyberDate ≤ d ∧ d < cyberRepeal
  · have hd' : cyberDate ≤ d' ∧ d' < cyberRepeal := ⟨Nat.le_trans hd.1 h, h'⟩
    simp only [hd, hd'] at *
    exact hp
  · simp [hd] at hp

/-! ## Conformity assessment (Art. 17) and notified bodies -/

/-- Art. 17(2) to (4): the conformity assessment procedures. -/
inductive Procedure where
  /-- Annex II: Module A, internal production control. -/
  | annexII
  /-- Annex III: Modules B and C, EU-type examination and conformity to type. -/
  | annexIII
  /-- Annex IV: full quality assurance. -/
  | annexIV
  deriving DecidableEq, Repr

/-- Annex III, Module B, point 1 (EU-type examination by a notified body) and Annex IV, point 3.1
(assessment of the quality system by a notified body) involve a notified body; Annex II does
not. -/
def Procedure.notifiedBody : Procedure → Bool
  | .annexII => false
  | _ => true

/-- Art. 17(2) to (4): the paragraph that governs a requirement. -/
def Requirement.freeChoice : Requirement → Bool
  | .safety | .emc | .charging => true
  | .spectrum | .art3_3 _ => false

/-- Art. 17(2) to (4): the procedure is allowed for the requirement, given whether harmonised
standards published in the OJ were applied in full for it. -/
def allowed (r : Requirement) (standardsFullyApplied : Bool) (p : Procedure) : Bool :=
  r.freeChoice || standardsFullyApplied || p != .annexII

/-- Art. 17(2) to (4): internal production control is open exactly for Art. 3(1) and (4), or
where harmonised standards were applied in full. -/
theorem annexII_iff (r : Requirement) (s : Bool) :
    allowed r s .annexII = true ↔ (r.freeChoice = true ∨ s = true) := by
  cases r <;> cases s <;> simp [allowed, Requirement.freeChoice]

/-- Art. 17(3) and (4): Annexes III and IV are always open. -/
theorem notifiedBody_always (r : Requirement) (s : Bool) (p : Procedure)
    (h : p.notifiedBody = true) : allowed r s p = true := by
  cases p <;> simp_all [allowed, Procedure.notifiedBody]

/-- Art. 17(3) and (4): applying harmonised standards in full only widens the choice (with them,
every procedure is open). -/
theorem standards_widen (r : Requirement) (p : Procedure) (_h : allowed r false p = true) :
    allowed r true p = true := by
  simp [allowed]

/-- Art. 17(2): the charging specifications never require a notified body. -/
theorem charging_internal (s : Bool) : allowed .charging s .annexII = true := by
  cases s <;> rfl

/-- Art. 17(4): spectrum without full harmonised standards needs a notified body. -/
theorem spectrum_without_standards : allowed .spectrum false .annexII = false := rfl

/-- Art. 17: a single procedure is allowed for every applicable requirement. -/
def assessmentOk (reqs : List Requirement) (standardsFullyApplied : Requirement → Bool)
    (p : Procedure) : Bool :=
  reqs.all (fun r => allowed r (standardsFullyApplied r) p)

/-! ## Documentation, declaration and CE marking (Arts. 10, 12, 15, 18 to 20, 43c(7)) -/

/-- Arts. 10(4), 11(2)(a), 12(8) and 15: ten years, in months. -/
def retentionMonths : Nat := 120

/-- Arts. 10(4), 11(2)(a), 12(8): documentation kept until 10 years after placing on the market;
Art. 15: suppliers and customers identifiable until 10 years after supply. -/
def retentionEnd (event : Date) : Date := event.addMonths retentionMonths

/-- Art. 10(9) and Art. 18(2): the item is accompanied by a copy of the EU declaration of
conformity, or by a simplified declaration (Annex VII) giving the exact internet address of the
full text. -/
def declarationOk (fullCopy simplified exactAddress : Bool) : Bool :=
  fullCopy || (simplified && exactAddress)

/-- Arts. 19 and 20: the CE marking as affixed. -/
structure CEMarking where
  /-- Height, in tenths of a millimetre (Art. 19(2)). -/
  height : Nat
  /-- Arts. 19(2), 20(1): visible and legible. -/
  visibleLegible : Bool
  /-- Art. 20(1): indelible. -/
  indelible : Bool
  /-- Art. 20(1): on the equipment or its data plate. -/
  onEquipmentOrPlate : Bool
  /-- Art. 20(1): affixing on the equipment or plate is not possible or not warranted. -/
  equipmentImpossible : Bool
  /-- Art. 20(1): also on the packaging. -/
  onPackaging : Bool
  /-- Art. 20(2): affixed before placing on the market. -/
  beforePlacing : Bool
  /-- Art. 20(3): followed by a notified body identification number. -/
  nbNumber : Bool
  /-- Art. 20(3): the number has the same height as the CE marking. -/
  nbNumberSameHeight : Bool
  deriving Repr

/-- Art. 20(3): the notified body number follows the CE marking where Annex IV is applied. -/
def nbNumberRequired (p : Procedure) : Bool := p == .annexIV

/-- Arts. 19(2) and 20: the CE marking is correctly affixed for the procedure used. There is no
minimum height for radio equipment (Art. 19(2)). -/
def ceOk (p : Procedure) (m : CEMarking) : Bool :=
  m.visibleLegible && ((m.onEquipmentOrPlate && m.indelible) || m.equipmentImpossible) &&
    m.onPackaging && m.beforePlacing && (!nbNumberRequired p || (m.nbNumber && m.nbNumberSameHeight))

/-- Art. 19(2): the height of the marking never matters, if visible and legible. -/
theorem ceOk_height (p : Procedure) (m : CEMarking) (h : Nat) :
    ceOk p { m with height := h } = ceOk p m := rfl

/-- Art. 20(3): under Annex III no number is required, although a notified body issued the
EU-type examination certificate. -/
theorem annexIII_no_number : nbNumberRequired .annexIII = false ∧ Procedure.annexIII.notifiedBody = true :=
  ⟨rfl, rfl⟩

/-- Art. 10(3) and Art. 43c(7): the CE marking is due unless the item was authorised under the
emergency derogation of Art. 43c(1), which excludes it. -/
def ceRequired (emergencyAuthorised : Bool) : Bool := !emergencyAuthorised

end EuLaw.Digital.RadioEquipment
