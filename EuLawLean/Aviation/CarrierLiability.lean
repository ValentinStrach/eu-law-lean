import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.AirPassenger.Basic

/-!
# Regulation (EC) No 2027/97: air carrier liability for passengers and their baggage

Source: Council Regulation (EC) No 2027/97 of 9 October 1997 on air carrier liability in respect
of the carriage of passengers and their baggage by air, OJ L 285, 17.10.1997, p. 1, ELI
<http://data.europa.eu/eli/reg/1997/2027/oj>, CELEX 31997R2027.

Version used: the CELLAR consolidated version 01997R2027-20020530, which incorporates
Regulation (EC) No 889/2002 (M1, OJ L 140, 30.5.2002, p. 2; read in its own text: it deletes
Art. 4 and, by its Art. 2, applies from its entry into force on publication or from the entry
into force of the Montreal Convention for the Community, whichever is later). CELLAR records one
later amending act, Regulation (EU) 2026/2202 (OJ L, 2026/2202, 2.10.2026), not yet
consolidated: its Art. 2 was read in its own text. It replaces Arts. 3, 3a, 5 and 7, amends
Arts. 2 and 6, inserts Arts. 6a to 6d and replaces the Annex, with effect from 23 October 2027
(its Art. 3; the same date as `EuLaw.AirPassenger.applicationDate`, which lives on another
`Date` type). Both wordings are modelled and selected by date (`Version`, `versionAt`).
The original 1997 wording (before 889/2002) is not modelled. Pending proposals were not checked
against their text; none is modelled.

The substantive liability rules are those of the Montreal Convention, which Art. 3(1) makes
applicable to Union air carriers. The Convention itself was not read in this run: the rules
below come from the Annex notice of each version and from the case law read. Every Montreal
limit is a parameter (`Limits`): the 2002 Annex prints 100 000, 4 150 and 1 000 SDR, while the
2026 Annex refers to the limits "as updated by" ICAO under Art. 24(2) of the Convention and
prints no figure. The ICAO revisions are therefore not hard-coded; the tests use them only as
hypothetical parameters. Amounts are in hundredths of an SDR (Art. 2(1)(e)), euro amounts in
cents. `EuLaw.AirPassenger.Location` is reused for the ends of a route (Art. 6(3)); the 15-day
period of Art. 5(1) uses `EuLaw.Time.Reg1182_71`.

## Checked figures and rules

* Art. 1: implementation of the Montreal Convention and extension to carriage within a single
  Member State.
* Art. 2(1)(a) and (b): air carrier = air transport undertaking with a valid operating licence;
  Community (from 2027: Union) air carrier = licence granted by a Member State. Art. 2(1)(d):
  baggage = checked and unchecked. Art. 2(1)(e): SDR. Art. 2(1)(h) and (i) (2026/2202): mobility
  equipment, recognised assistance dog.
* Art. 3(1): the liability of a Union air carrier is governed by all relevant provisions of the
  Montreal Convention (from 2027 expressly including delays). Art. 3(2): insurance up to a level
  that ensures full compensation.
* Art. 3a: the supplementary sum for a special declaration of interest is based on a tariff
  related to the additional costs of transport and insurance; from 2027 without prejudice to
  Art. 6a.
* Art. 5(1): advance payments without delay and at the latest 15 days after the identity of the
  natural person entitled has been established. Art. 5(2): at least the euro equivalent of
  16 000 SDR per passenger in the event of death; from 23 October 2027 at least 16 % of the
  Art. 21(1) Montreal limit as updated by ICAO. Art. 5(3): no recognition of liability, offset,
  returnable only under Art. 20 of the Convention or if paid to a person not entitled.
* Art. 6(1): summary at all points of sale; Union carriers use the Annex notice. Art. 6(2):
  written indication of the death or injury limit (if any), the baggage limit with a warning,
  the delay limit, and from 2027 the free special declaration for mobility equipment.
  Art. 6(3): the indicated limits are the Regulation's unless higher voluntary limits apply;
  non-Union carriers only for carriage to, from or within the Union. Art. 6(4) (2027): the date
  of submission of the complaint form is the filing date.
* Art. 6a(1) and (3) (2027): no fee for the special declaration on mobility equipment or
  recognised assistance dogs; liability up to the declared sum unless the carrier proves it
  exceeds the actual interest. Art. 6c(1) (2027): musical instruments in the cabin.
* Art. 7: Commission report three years after 889/2002 applies; from 2027 by 23 October 2031.
* Art. 8: entry into force one year after publication: 17 October 1998.
* Annex (2002 and 2026 wording): unlimited liability for death or injury, no contest up to the
  first-tier limit (100 000 SDR in 2002); delay of passengers (4 150 SDR in 2002) and baggage
  (1 000 SDR in 2002, per passenger and not per piece in 2026) unless all reasonable measures
  were taken or impossible; checked baggage strict unless inherently defective, unchecked only
  on fault; special declaration at the latest at check-in; complaints in writing within seven
  days (damage) and 21 days (delay) from the date the baggage was placed at the passenger's
  disposal; claim against contracting or actual carrier; action within two years from the
  (scheduled) arrival; from 2026 exoneration for the claimant's contributory negligence.

## Case law (operative parts read on CELLAR, 11 December 2026)

* C-240/14 Prüller-Frey, 9 September 2015, point 1: a flight free of charge, with the same place
  of take-off and landing in a Member State, by persons who are not air carriers with a valid
  operating licence, is not governed by Art. 17 of the Convention (`c240_14`).
* C-63/09 Walz, 6 May 2010: "damage" in Art. 22(2) of the Convention includes material and
  non-material damage; the limit caps both together (`compensation_depends_on_total`).
* C-86/19 Vueling, 9 July 2020, point 1: the Art. 22(2) limit is a maximum, not a fixed sum
  (`compensation_le_proven`). Paragraph 101 recalls that Art. 3(1) makes the Convention govern
  Union carriers' liability, citing Walz and C-532/18 Niki Luftfahrt.
* C-532/18 Niki Luftfahrt, 19 December 2019: an object used when serving passengers that
  causes bodily injury on board is an "accident" under Art. 17(1), whether or not the hazard is
  typical of aviation (`nikiAccident`).
* C-258/16 Finnair, 12 April 2018, points 1 to 3: the complaint must be in writing within the
  periods, or no action lies; a record made by the carrier that the passenger can check and
  correct within the period is written (`Complaint.written`).
* C-218/24, 16 October 2025: pets are not excluded from "baggage" (`Item.isBaggage`).
* C-301/08 Bogiatzi, 22 October 2009, concerns the original 1997 wording and the Warsaw
  Convention; it is not modelled.

## Assumptions

1. The liability rules are modelled as the Annex states them; the Annex is only a summary and
   cannot found a claim (Art. 6(1)), and the Montreal Convention itself was not read.
2. The limits in force are parameters. Under the 889/2002 wording the notice prints the 2002
   figures (`noticeLimits`), even though Art. 3(1) incorporates the Convention, including later
   ICAO revisions; the liability functions take the limits in force as an argument.
3. The 15 days of Art. 5(1) are computed under Regulation 1182/71 (the identification day does
   not count, the period ends on a working day). The seven and 21 days and the two years of the
   Annex are Montreal periods, which the Regulation does not compute; they are modelled as plain
   calendar days and as the same date two years later (`addMonths 24`).
4. The 16 % of Art. 5(2) (2026 wording) is rounded up to the hundredth of an SDR, since the
   payment "shall not be less than" it; euro equivalents are rounded up to the cent.
5. Art. 3a "based on a tariff related to the additional costs" is read as a fee not exceeding
   those costs.
6. With a special declaration, the cap is the declared sum, or the actual interest if the
   carrier proves the declared sum exceeds it: Art. 6a(3) states this for mobility equipment;
   for other baggage the same rule is assumed (Art. 3a refers to Art. 22(2) of the Convention).
7. The second-tier defence for death or injury follows each Annex: in 2002 "not negligent or
   otherwise at fault"; in 2026 no negligence of the carrier, or sole negligence of a third
   party. Recital 11 of Regulation 889/2002 also points to the narrower defence.
8. "International carriage" in the sense of the Convention and the identity of the person
   entitled (Art. 2(1)(c), "in accordance with applicable law") are inputs.

Not modelled: the original 1997 wording; the qualitative parts of Art. 6(1), (4) to (7) beyond
the filing date; Art. 6a(1) timing of the offer, (2) forms, (4) and (5) temporary replacements;
Art. 6b (information on baggage allowances); Art. 6c(2) second seat; Art. 6d (committee).
-/

namespace EuLaw.Aviation.CarrierLiability

open EuLaw.Time
open EuLaw.Time.Reg1182_71

/-- Art. 2(1)(e): `sdr n` is `n` special drawing rights in hundredths of an SDR. -/
def sdr (n : Nat) : Nat := 100 * n

/-! ## Dates and versions (Art. 8, Art. 2 of Reg. 889/2002, Art. 3 of Reg. 2026/2202) -/

/-- Art. 8: publication in OJ L 285 of 17 October 1997. -/
def published : Date := ⟨1997, 10, 17⟩

/-- Art. 8: entry into force one year after publication. -/
def entryIntoForce : Date := published.addMonths 12

/-- Art. 2 of Regulation 889/2002: entry into force on publication, 30 May 2002. -/
def amend889Published : Date := ⟨2002, 5, 30⟩

/-- Art. 2 of Regulation 889/2002: application from its entry into force or from the entry into
    force of the Montreal Convention for the Community, whichever is later. The Convention's date
    is a parameter. -/
def amend889Applies (montrealForUnion : Date) : Date :=
  if montrealForUnion ≤ amend889Published then amend889Published else montrealForUnion

/-- Art. 3 of Regulation 2026/2202: application of its Art. 2 amendments from 23 October 2027. -/
def amend2202Applies : Date := ⟨2027, 10, 23⟩

/-- The two modelled wordings: as amended by 889/2002 (Arts. 3 to 7 and Annex of the
    consolidated version) and as amended by 2026/2202. -/
inductive Version where
  | amended889
  | amended2202
  deriving DecidableEq, Repr

/-- Which wording applies on day `d` (Art. 2 of 889/2002, Art. 3 of 2026/2202); `none` before
    889/2002 applies (the original wording is not modelled). -/
def versionAt (montrealForUnion d : Date) : Option Version :=
  if d < amend889Applies montrealForUnion then none
  else if d < amend2202Applies then some .amended889
  else some .amended2202

/-- Art. 7: the Commission report, three years after 889/2002 applies; in the 2026 wording by
    23 October 2031. -/
def reportDue (montrealForUnion : Date) : Version → Date
  | .amended889 => (amend889Applies montrealForUnion).addMonths 36
  | .amended2202 => ⟨2031, 10, 23⟩

/-! ## Carriers and scope (Arts. 1, 2 and 3) -/

/-- Art. 2(1)(a) and (b): the operating licence an undertaking holds, if any. -/
inductive Licence where
  | none
  | memberState
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): whether the licence is a valid operating licence. -/
def Licence.valid : Licence → Bool
  | .none => false
  | _ => true

/-- Art. 2(1)(b): whether the licence was granted by a Member State. -/
def Licence.byMemberState : Licence → Bool
  | .memberState => true
  | _ => false

/-- Art. 2(1)(a): the operator of the flight. -/
structure Operator where
  /-- An air transport undertaking (Art. 2(1)(a)). -/
  airTransportUndertaking : Bool
  /-- Its operating licence. -/
  licence : Licence
  deriving DecidableEq, Repr

/-- Art. 2(1)(a): an air carrier is an air transport undertaking with a valid operating
    licence. -/
def Operator.isAirCarrier (o : Operator) : Bool :=
  o.airTransportUndertaking && o.licence.valid

/-- Art. 2(1)(b): a Community (Union) air carrier holds a licence granted by a Member State. -/
def Operator.isUnionCarrier (o : Operator) : Bool :=
  o.isAirCarrier && o.licence.byMemberState

/-- Art. 1 and Art. 3(1): the facts of a carriage relevant to the scope. -/
structure Carriage where
  /-- Who performs the carriage. -/
  operator : Operator
  /-- International carriage in the sense of the Montreal Convention (an input, Assumption 8). -/
  international : Bool
  /-- Carriage for reward. -/
  forReward : Bool
  deriving DecidableEq, Repr

/-- Art. 1(1) of the Montreal Convention as quoted in C-240/14, paragraph 37: international
    carriage for reward, or gratuitous carriage by an air transport undertaking. -/
def montrealOwnTerms (c : Carriage) : Bool :=
  c.international && (c.forReward || c.operator.airTransportUndertaking)

/-- Art. 1 and Art. 3(1): the liability is governed by the Montreal Convention when the operator
    is a Union air carrier (on any route, domestic carriage included) or when the Convention
    applies by its own terms. -/
def governedByMontreal (c : Carriage) : Bool :=
  c.operator.isUnionCarrier || montrealOwnTerms c

/-- Art. 3(1): every carriage by a Union air carrier is governed by the Convention. -/
theorem governed_of_union (c : Carriage) (h : c.operator.isUnionCarrier = true) :
    governedByMontreal c = true := by
  simp [governedByMontreal, h]

/-- Art. 2(1)(a) and (c), C-240/14, point 1: domestic carriage by an operator without a valid
    operating licence is outside the Convention. -/
theorem c240_14 (c : Carriage) (hi : c.international = false) (hl : c.operator.licence = .none) :
    governedByMontreal c = false := by
  simp [governedByMontreal, montrealOwnTerms, Operator.isUnionCarrier, Operator.isAirCarrier,
    Licence.valid, hi, hl]

/-- Art. 3(2): the insurance cover is adequate when it reaches the full amount to which all
    persons entitled to compensation are entitled. -/
def insuranceAdequate (cover entitlements : Nat) : Bool := entitlements ≤ cover

/-- C-532/18 Niki Luftfahrt: sufficient condition for an "accident" under Art. 17(1) of the
    Convention (applicable through Art. 3(1)): on board, an object used when serving passengers
    caused bodily injury. Whether the hazard is typical of aviation is irrelevant. -/
def nikiAccident (onBoard objectUsedInService causedBodilyInjury : Bool)
    (_typicalAviationHazard : Bool) : Bool :=
  onBoard && objectUsedInService && causedBodilyInjury

/-- C-532/18: the aviation hazard plays no part. -/
theorem niki_no_aviation_hazard (a b c : Bool) :
    nikiAccident a b c false = nikiAccident a b c true := rfl

/-! ## Limits (Art. 6(3) and Annex) -/

/-- Annex: the Montreal Convention limits, in hundredths of an SDR. -/
structure Limits where
  /-- Art. 21 of the Convention: up to this the carrier cannot contest a death or injury claim. -/
  deathInjury : Nat
  /-- Art. 22(1): passenger delay. -/
  passengerDelay : Nat
  /-- Art. 22(2): baggage, per passenger. -/
  baggage : Nat
  deriving DecidableEq, Repr

/-- Annex (889/2002 wording): 100 000 SDR, 4 150 SDR and 1 000 SDR. -/
def annex889 : Limits := ⟨sdr 100000, sdr 4150, sdr 1000⟩

/-- Art. 6(3) and Annex: the limits printed in the notice. In the 889/2002 wording they are the
    Regulation's figures; in the 2026/2202 wording the limits as updated by ICAO (`icao`). -/
def noticeLimits : Version → Limits → Limits
  | .amended889, _ => annex889
  | .amended2202, icao => icao

/-- Art. 6(3): the limit to indicate is the Regulation's unless the carrier applies a higher
    one by voluntary undertaking. -/
def indicatedLimit (regulation : Nat) : Option Nat → Nat
  | none => regulation
  | some voluntary => max regulation voluntary

/-- Art. 6(3): the indicated limit is never below the Regulation's. -/
theorem indicatedLimit_ge (reg : Nat) (vol : Option Nat) : reg ≤ indicatedLimit reg vol := by
  cases vol <;> simp only [indicatedLimit] <;> omega

/-! ## Advance payments (Art. 5) -/

/-- Art. 5(1): the harm giving rise to an advance payment (death or injury, stated expressly in
    the 2026 wording and in both Annexes). -/
inductive Harm where
  | death
  | injury
  deriving DecidableEq, Repr

/-- Art. 5(1): the advance is due at the latest 15 days after the identity of the natural person
    entitled has been established, computed under Regulation 1182/71 (Assumption 3). -/
def advanceDeadline (hol : List Date) (identified : Date) : Date :=
  periodEndDate hol identified (.days 15)

/-- Art. 5(2): the minimum advance per passenger in the event of death, in hundredths of an SDR:
    16 000 SDR (889/2002 wording); 16 % of the Art. 21(1) limit as updated by ICAO, rounded up
    (2026/2202 wording, Assumption 4). -/
def advanceMinDeath : Version → Limits → Nat
  | .amended889, _ => sdr 16000
  | .amended2202, lim => (16 * lim.deathInjury + 99) / 100

/-- Art. 5(2) (889/2002 wording): the euro equivalent of an SDR amount at `eurCentsPerSdr`,
    rounded up to the cent. -/
def toEuroCents (sdrHundredths eurCentsPerSdr : Nat) : Nat :=
  (sdrHundredths * eurCentsPerSdr + 99) / 100

/-- Art. 5(1) and (2): the advance owed: the immediate economic needs (an input, "proportional to
    the hardship"), and in the event of death at least the Art. 5(2) minimum. -/
def requiredAdvance (v : Version) (lim : Limits) (needs : Nat) : Harm → Nat
  | .death => max needs (advanceMinDeath v lim)
  | .injury => needs

/-- Art. 5: an advance payment of `amount` (hundredths of an SDR) made on `paidOn`. -/
structure Advance where
  /-- Date of payment. -/
  paidOn : Date
  /-- Amount paid. -/
  amount : Nat
  deriving DecidableEq, Repr

/-- Art. 5(1) and (2): the advance is paid in time and is large enough. -/
def advanceCompliant (v : Version) (lim : Limits) (hol : List Date) (identified : Date)
    (harm : Harm) (needs : Nat) (a : Advance) : Bool :=
  decide (a.paidOn ≤ advanceDeadline hol identified) &&
    decide (requiredAdvance v lim needs harm ≤ a.amount)

/-- Art. 5(3): an advance is returnable only in the cases of Art. 20 of the Convention or where
    the recipient was not the person entitled. -/
def advanceReturnable (art20Exoneration recipientNotEntitled : Bool) : Bool :=
  art20Exoneration || recipientNotEntitled

/-- Art. 5(3): the advance is offset against the final award; any excess stays with the
    recipient unless `advanceReturnable`. -/
def balanceDue (award advance : Nat) : Nat := award - advance

/-- Art. 5(1): the deadline is never earlier than 15 days after identification. -/
theorem advanceDeadline_after (hol : List Date) (identified : Date) :
    identified.toDays + 15 ≤ (advanceDeadline hol identified).toDays := by
  unfold advanceDeadline periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact lastDay_le_periodEnd hol identified (.days 15)

/-- Art. 5(2): with the 2002 first-tier limit, the 2026 formula gives the same 16 000 SDR. -/
theorem advanceMin_continuity (v : Version) :
    advanceMinDeath .amended2202 annex889 = advanceMinDeath v annex889 := by
  cases v <;> decide

/-- Art. 5(2) (2026/2202 wording): the minimum grows with the ICAO limit. -/
theorem advanceMin_mono {a b : Limits} (h : a.deathInjury ≤ b.deathInjury) :
    advanceMinDeath .amended2202 a ≤ advanceMinDeath .amended2202 b := by
  simp only [advanceMinDeath]; omega

/-- Art. 5(2) (2026/2202 wording): the minimum is at least 16 % of the limit. -/
theorem advanceMin_ge_sixteen_percent (lim : Limits) :
    16 * lim.deathInjury ≤ 100 * advanceMinDeath .amended2202 lim := by
  simp only [advanceMinDeath]; omega

/-- Art. 5(2): a compliant advance in the event of death reaches the minimum. -/
theorem advanceCompliant_death_min (v : Version) (lim : Limits) (hol : List Date)
    (identified : Date) (needs : Nat) (a : Advance)
    (h : advanceCompliant v lim hol identified .death needs a = true) :
    advanceMinDeath v lim ≤ a.amount := by
  unfold advanceCompliant at h
  have h2 : requiredAdvance v lim needs .death ≤ a.amount :=
    of_decide_eq_true ((Bool.and_eq_true _ _).mp h).2
  exact Nat.le_trans (Nat.le_max_right _ _) h2

/-- Art. 5(3): the balance never exceeds the award. -/
theorem balanceDue_le (award advance : Nat) : balanceDue award advance ≤ award :=
  Nat.sub_le _ _

/-! ## Compensation (Art. 3(1) and Annex) -/

/-- C-63/09 Walz: "damage" under Art. 22(2) of the Convention, material and non-material. -/
structure Damage where
  /-- Material damage, in hundredths of an SDR. -/
  material : Nat
  /-- Non-material damage, in hundredths of an SDR. -/
  nonMaterial : Nat
  deriving DecidableEq, Repr

/-- C-63/09 Walz: the limit applies to the material and non-material damage together. -/
def Damage.total (d : Damage) : Nat := d.material + d.nonMaterial

/-- Annex (2026 wording): baggage limits apply per passenger, not per piece: the damage to all
    pieces is added up. -/
def Damage.ofPieces (ps : List Damage) : Damage :=
  ⟨ps.foldl (fun acc p => acc + p.material) 0, ps.foldl (fun acc p => acc + p.nonMaterial) 0⟩

/-- Annex, C-86/19 point 1: compensation is the proven damage up to the cap, if the carrier is
    liable; the limit is a maximum, not a fixed sum. -/
def compensation (cap : Nat) (d : Damage) : Bool → Nat
  | true => min d.total cap
  | false => 0

/-- C-86/19, point 1: compensation never exceeds the proven damage. -/
theorem compensation_le_proven (cap : Nat) (d : Damage) (l : Bool) :
    compensation cap d l ≤ d.total := by
  cases l <;> simp only [compensation] <;> omega

/-- Annex: compensation never exceeds the cap. -/
theorem compensation_le_cap (cap : Nat) (d : Damage) (l : Bool) :
    compensation cap d l ≤ cap := by
  cases l <;> simp only [compensation] <;> omega

/-- C-63/09 Walz: only the total of material and non-material damage matters. -/
theorem compensation_depends_on_total (cap : Nat) (d d' : Damage) (l : Bool)
    (h : d.total = d'.total) : compensation cap d l = compensation cap d' l := by
  cases l <;> simp only [compensation, h]

/-- Annex: the carrier's defences against the part of a death or injury claim above the
    first-tier limit. -/
structure Defence where
  /-- The carrier proves the damage was not due to its (or its servants' or agents')
      negligence or other wrongful act or omission. -/
  noFault : Bool
  /-- The carrier proves the damage was solely due to a third party's negligence or wrongful
      act or omission. -/
  soleThirdParty : Bool
  deriving DecidableEq, Repr

/-- Annex: the second-tier defence by wording (Assumption 7): "not negligent or otherwise at
    fault" (2002); either limb (2026). -/
def secondTierDefence : Version → Defence → Bool
  | .amended889, d => d.noFault
  | .amended2202, d => d.noFault || d.soleThirdParty

/-- Annex: the 2026 defence is never narrower than the 2002 one. -/
theorem defence_widened (d : Defence) (h : secondTierDefence .amended889 d = true) :
    secondTierDefence .amended2202 d = true := by
  simp [secondTierDefence] at *; simp [h]

/-- Annex: death or injury. No financial limit; up to the first-tier limit the carrier cannot
    contest; above it the carrier escapes if it proves its defence (`defenceProved`). -/
def deathInjuryCompensation (lim : Limits) (proven : Nat) : Bool → Nat
  | true => min proven lim.deathInjury
  | false => proven

/-- Annex: "There are no financial limits to the liability for passenger injury or death." -/
theorem deathInjury_unlimited (lim : Limits) (b : Nat) :
    ∃ p, b < deathInjuryCompensation lim p false :=
  ⟨b + 1, Nat.lt_succ_self b⟩

/-- Annex: the first tier is always paid, whatever the carrier proves. -/
theorem deathInjury_first_tier (lim : Limits) (proven : Nat) (d : Bool) :
    min proven lim.deathInjury ≤ deathInjuryCompensation lim proven d := by
  cases d <;> simp only [deathInjuryCompensation] <;> omega

/-- Annex: delay of passengers or baggage. No liability if the carrier took all reasonable
    measures to avoid the damage or it was impossible to take them; otherwise the proven damage
    up to the cap. -/
def delayCompensation (cap : Nat) (d : Damage) (allReasonableMeasures : Bool) : Nat :=
  compensation cap d (!allReasonableMeasures)

/-- Annex: whether the baggage is checked or unchecked (Art. 2(1)(d)). -/
inductive BaggageKind where
  | checked
  | unchecked
  deriving DecidableEq, Repr

/-- Annex: destruction, loss or damage. Checked baggage: liable unless the damage results from an
    inherent defect of the baggage; unchecked: only on fault. -/
def baggageLiable : BaggageKind → (inherentDefect carrierFault : Bool) → Bool
  | .checked, defect, _ => !defect
  | .unchecked, _, fault => fault

/-- Art. 2(1)(d), Art. 2(1)(h) and (i) (2026) and Art. 6a: what is carried. -/
inductive Item where
  | ordinary
  | pet
  | mobilityEquipment
  | assistanceDog
  deriving DecidableEq, Repr

/-- Art. 2(1)(d), C-218/24: every item modelled, pets included, is baggage. -/
def Item.isBaggage : Item → Bool
  | _ => true

/-- Art. 3a, Art. 6a(3): the cap with a special declaration of interest: the declared sum, or the
    actual interest if the carrier proves the declared sum exceeds it (Assumption 6). -/
def declaredCap (declared actualInterest : Nat) : Bool → Nat
  | true => min declared actualInterest
  | false => declared

/-- Annex, Art. 3a, Art. 6a(3): the baggage cap per passenger, with or without a special
    declaration. -/
def baggageCap (lim : Limits) : Option Nat → Nat → Bool → Nat
  | none, _, _ => lim.baggage
  | some s, ai, proves => declaredCap s ai proves

/-- Art. 6a(3): with a declaration and no proof of excess, the cap is the declared sum. -/
theorem baggageCap_declared (lim : Limits) (s ai : Nat) :
    baggageCap lim (some s) ai false = s := rfl

/-- Annex (2026 wording): exoneration, wholly or partly, to the extent of the claimant's own
    negligence; `claimantShareBp` is that extent in basis points. -/
def exonerate (amount claimantShareBp : Nat) : Nat :=
  amount - amount * min claimantShareBp 10000 / 10000

/-- Annex (2026 wording): exoneration never increases the amount. -/
theorem exonerate_le (amount share : Nat) : exonerate amount share ≤ amount :=
  Nat.sub_le _ _

/-- Annex: the passenger may claim against the contracting carrier or the actual carrier. -/
def claimTargets (contracting actual : String) : List String :=
  if contracting = actual then [contracting] else [contracting, actual]

/-! ## Special declaration fee (Art. 3a, Art. 6a(1)) -/

/-- Art. 3a and Art. 6a(1): the highest supplementary sum a Union air carrier may demand for a
    special declaration, given the additional transport and insurance cost (Assumption 5);
    nothing for mobility equipment or recognised assistance dogs from 2027. `none` for a non-Union
    carrier, to which Art. 3a sets no tariff rule. -/
def feeCap (v : Version) (unionCarrier : Bool) (item : Item) (additionalCost : Nat) : Option Nat :=
  if !unionCarrier then none
  else match v, item with
    | .amended2202, .mobilityEquipment => some 0
    | .amended2202, .assistanceDog => some 0
    | _, _ => some additionalCost

/-- Art. 6a(1): from 23 October 2027 a Union carrier charges nothing for the declaration on
    mobility equipment. -/
theorem mobility_declaration_free (cost : Nat) :
    feeCap .amended2202 true .mobilityEquipment cost = some 0 := rfl

/-- Art. 6a(1): counterexample: under the 889/2002 wording the fee may cover the cost. -/
theorem mobility_fee_before_2027 (cost : Nat) :
    feeCap .amended889 true .mobilityEquipment cost = some cost := rfl

/-! ## Complaints and actions (Annex, Art. 6(4)) -/

/-- Annex: what happened to the baggage. -/
inductive BaggageEvent where
  | damage
  | delay
  | loss
  | destruction
  deriving DecidableEq, Repr

/-- Annex: the fixed complaint periods, in days from the date the baggage was placed at the
    passenger's disposal: seven days for damage, 21 for delay; loss and destruction only "as
    soon as possible". -/
def complaintDays : BaggageEvent → Option Nat
  | .damage => some 7
  | .delay => some 21
  | _ => none

/-- Annex (Assumption 3): the last day of the complaint period, in calendar days. -/
def complaintDeadline (placedAtDisposal : Date) (e : BaggageEvent) : Option Date :=
  (complaintDays e).map placedAtDisposal.addDays

/-- Annex, Art. 6(4) and C-258/16: a complaint. -/
structure Complaint where
  /-- Date of submission; under Art. 6(4) (2026) the date the form is submitted, even if the
      carrier asks for more information later. -/
  submittedOn : Date
  /-- Written by the passenger (paper, online form). -/
  writtenByPassenger : Bool
  /-- Recorded in writing by the carrier, e.g. in its information system (C-258/16, point 2). -/
  recordedByCarrier : Bool
  /-- The passenger could check, amend or replace that record within the period
      (C-258/16, point 3). -/
  passengerCouldCheck : Bool
  deriving DecidableEq, Repr

/-- C-258/16, points 2 and 3: the written form is met by the passenger's writing or by a carrier
    record the passenger could check and correct. -/
def Complaint.written (c : Complaint) : Bool :=
  c.writtenByPassenger || (c.recordedByCarrier && c.passengerCouldCheck)

/-- Annex and C-258/16, point 1: a complaint keeps the right of action if, for damage or delay, it
    is written and submitted within the period. -/
def complaintTimely (placedAtDisposal : Date) (e : BaggageEvent) (c : Complaint) : Bool :=
  match complaintDeadline placedAtDisposal e with
  | none => true
  | some dl => c.written && decide (c.submittedOn ≤ dl)

/-- Annex: the damage period ends before the delay period. -/
theorem damage_period_before_delay (placed : Date) :
    placed.addDays 7 ≤ placed.addDays 21 :=
  Date.addDays_mono placed (by decide)

/-- C-258/16, point 1: an oral complaint about damage never preserves the action. -/
theorem oral_complaint_fails (placed : Date) (c : Complaint) (h : c.written = false) :
    complaintTimely placed .damage c = false := by
  simp [complaintTimely, complaintDeadline, complaintDays, h]

/-- Annex: the reference date for the two-year time limit: the arrival, or the date on which the
    aircraft ought to have arrived. -/
def actionReference (actualArrival : Option Date) (scheduledArrival : Date) : Date :=
  actualArrival.getD scheduledArrival

/-- Annex: an action must be brought within two years of the reference date (Assumption 3). -/
def actionDeadline (actualArrival : Option Date) (scheduledArrival : Date) : Date :=
  (actionReference actualArrival scheduledArrival).addMonths 24

/-- Annex: the time limit for action never ends before its reference date. -/
theorem actionDeadline_after (a : Option Date) (s : Date)
    (hv : (actionReference a s).Valid) :
    (actionReference a s).toDays ≤ (actionDeadline a s).toDays :=
  Date.toDays_le_addMonths hv 24

/-! ## Information (Art. 6) and musical instruments (Art. 6c) -/

/-- Art. 6: a sale of carriage by air. -/
structure Sale where
  /-- The carrier. -/
  carrier : Operator
  /-- Departure airport. -/
  departure : EuLaw.AirPassenger.Location
  /-- Arrival airport. -/
  arrival : EuLaw.AirPassenger.Location
  /-- Sold in the Union (Art. 6(1)). -/
  soldInUnion : Bool
  /-- Provided in the Union (Art. 6(2)). -/
  providedInUnion : Bool
  deriving Repr

/-- Art. 6(3): carriage to, from or within the Union. -/
def Sale.touchesUnion (s : Sale) : Bool :=
  s.departure == .memberState || s.arrival == .memberState

/-- Art. 6(1) and (3): the summary must be available at all points of sale. -/
def summaryDuty (s : Sale) : Bool :=
  s.carrier.isAirCarrier && s.soldInUnion && (s.carrier.isUnionCarrier || s.touchesUnion)

/-- Art. 6(1): Union carriers comply by using the Annex notice. -/
def annexNoticeRequired (s : Sale) : Bool :=
  summaryDuty s && s.carrier.isUnionCarrier

/-- Art. 6(2) and (3): the written indication to each passenger, for carriage provided or
    purchased in the Union. -/
def writtenIndicationDuty (s : Sale) : Bool :=
  s.carrier.isAirCarrier && (s.soldInUnion || s.providedInUnion) &&
    (s.carrier.isUnionCarrier || s.touchesUnion)

/-- Art. 6(2): the items of the written indication. -/
inductive Indication where
  | deathInjuryLimit
  | baggageLimitAndWarning
  | delayLimit
  | mobilityDeclaration
  deriving DecidableEq, Repr

/-- Art. 6(2): the death or injury limit only if one exists; the baggage limit with the warning;
    the delay limit; from 2027, for persons with disabilities or reduced mobility, the free
    special declaration on mobility equipment. -/
def requiredIndications (v : Version) (deathLimitExists prm : Bool) : List Indication :=
  (if deathLimitExists then [.deathInjuryLimit] else []) ++ [.baggageLimitAndWarning, .delayLimit]
    ++ (if v == .amended2202 && prm then [.mobilityDeclaration] else [])

/-- Art. 6(3): non-vacuity: a third-country carrier selling in the Union a flight between two
    third countries has no Art. 6 duty. -/
theorem thirdCountry_route_exempt :
    summaryDuty ⟨⟨true, .thirdCountry⟩, .thirdCountry, .thirdCountry, true, true⟩ = false := by
  decide

/-- Art. 6c(1) (2026 wording): a Union carrier must accept a musical instrument in the cabin
    if safety and security rules and the aircraft allow it and it can be stowed in a cabin
    compartment or under a seat. -/
def instrumentInCabin (v : Version) (unionCarrier safetyAndAircraftAllow stowable : Bool) :
    Bool :=
  v == .amended2202 && unionCarrier && safetyAndAircraftAllow && stowable

end EuLaw.Aviation.CarrierLiability
