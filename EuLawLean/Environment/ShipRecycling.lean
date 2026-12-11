import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal

/-!
# Regulation (EU) No 1257/2013 on ship recycling

Source: consolidated version 02013R1257-20240520 (CELLAR,
<http://publications.europa.eu/resource/celex/02013R1257-20240520>), ELI
<http://data.europa.eu/eli/reg/2013/1257/oj>, OJ L 330, 10.12.2013, p. 1. The consolidation
includes both amending acts recorded by CELLAR: Decision (EU) 2018/853 (OJ L 150, 14.6.2018,
p. 155, marker M1), which replaced Art. 21(2) (three-year electronic reports), and Regulation
(EU) 2024/1157 on shipments of waste (OJ L, 2024/1157, 30.4.2024, marker M2), whose Art. 82
replaced the introductory wording of Art. 3(2) and Art. 6(2)(a) (Basel Annex VII countries for
exported ships that are hazardous waste). Art. 82 applies from 20 May 2024 (Art. 86(3)(b) of
Regulation 2024/1157), the date of the consolidated version: nothing is left out.

Regulation (EU) 2024/1157 was read on CELLAR in this run in its original text, for Art. 2(2)(i)
(the exclusion of ships within the scope of this Regulation), Art. 82, Art. 85(1) and (2) (repeal
of Regulation (EC) No 1013/2006 with effect from 20 May 2024, continued application until
21 May 2026) and Art. 86 (application). Its Arts. 39, 48, 49 and Title VII are cited by number
only.

Checked figures and rules:
* Art. 2(1): the Regulation applies to ships flying the flag of a Member State; only Art. 12
  applies to ships flying the flag of a third country calling at a port or anchorage of a Member
  State. Art. 2(2): not to (a) warships, naval auxiliaries or other state ships used only on
  government non-commercial service, (b) ships of less than 500 GT, (c) ships operating
  throughout their life only in waters of their flag Member State.
* Art. 3(1)(2): a new ship has its building contract placed on or after the date of application,
  or, without a contract, its keel laid six months after that date or later, or is delivered
  thirty months after that date or later. Art. 3(1)(18) and (19): safe-for-entry and
  safe-for-hot work criteria.
* Art. 4 and Annex I: new installation of asbestos, ozone-depleting substances, PCB and PFOS is
  prohibited on all ships (PFOS not for third-country ships, footnote 1); no ship may apply
  organotin anti-fouling systems or any system prohibited by the AFS Convention; new ships and
  new installations must use anti-fouling consistently with that Convention.
* Annex II: eleven items, item 1 being every Annex I material.
* Art. 5: new ships carry an inventory identifying at least the Annex II materials (5(1));
  existing ships comply as far as practicable from 31 December 2020 and identify at least the
  Annex I materials (5(2) first and third subparagraphs, Art. 32(2)(b)); ships going for
  recycling from the publication of the European List (5(2) second subparagraph, applicable from
  31 December 2014); Part I during operation, Parts I to III before recycling (5(5) to (7));
  verification by the administration or a recognised organisation (5(3)(d), 5(7)).
* Art. 6: duties of the ship owner when preparing to send a ship for recycling; the notification
  to the administration is due "within a timeframe to be determined by that administration"
  (6(1)(b)), modelled as a parameter; recycling only at facilities on the European List, and for
  ships that are hazardous waste in a Member State's jurisdiction exported from the Union only in
  Basel Annex VII countries (6(2)(a)); ready for recycling certificate after receipt of the
  approved plan (6(2)(c)); tankers ready for safe-for-hot work (6(3)); responsibility until the
  operator accepts the ship (6(5)).
* Art. 7(3): explicit or tacit approval of the ship recycling plan.
* Art. 8: initial, renewal, additional and final surveys; initial survey of existing ships by
  31 December 2020 (8(4)); renewal at most every five years (8(5)); the three checks of the final
  survey (8(7)); initial and final survey together for existing ships intended for recycling
  (8(8)).
* Art. 9: inventory certificate after an initial or renewal survey, only the ready for recycling
  certificate after a combined initial and final survey (9(1)); endorsement after an additional
  survey (9(2)); expiry after renewal (9(3)(a) to (c)); five-month endorsement (9(4)); extension of
  a short certificate (9(5)); special circumstances (9(6)); three-month voyage extension (9(7));
  one-month grace for short voyages (9(8)); ready for recycling certificate after the final survey
  (9(9)).
* Art. 10: inventory certificate for at most five years (10(1)) and its loss of validity (10(2));
  ready for recycling certificate for at most three months (10(3)), its loss of validity (10(4))
  and the single point-to-point voyage extension (10(5)).
* Art. 11: port State control limited to the certificate, detailed inspection on the grounds of
  11(2); failure to update the inventory is not a detainable deficiency (11(3)); access on the
  grounds of 11(4).
* Art. 12: third-country ships calling at Union ports carry an inventory from 31 December 2020
  (12(1), Art. 32(2)(b)); reflagged ships within six months of registration or at the next survey,
  whichever comes first (12(8)); translation into English, French or Spanish (12(7)).
* Art. 13(1)(a) to (k): the conditions for inclusion in the European List; 13(2)(c): statement of
  completion within 14 days of completion.
* Art. 14: authorisation of facilities in a Member State for at most five years (14(1)); list to
  the Commission by 31 March 2015 (14(3)); suspension, withdrawal or corrective action (14(4)).
* Art. 15: application of facilities in third countries with the evidence of 15(2)(a) to (h),
  certification by an independent verifier every five years (15(4)), declaration three months
  before the end of each five-year period (15(6)).
* Art. 16: European List by 31 December 2016 in two sub-lists (16(2)), with the information of
  16(2)(a) to (e); inclusion for at most five years (16(3)); inclusion and removal grounds (16(4)).
* Art. 17: language of the plan and certificates, translation into English, French or Spanish.
* Art. 21(2): three-year reports, the first starting on the date of application, due nine months
  after the end of each period.
* Art. 23: request for action by affected persons, persons with a sufficient interest and
  qualifying NGOs.
* Art. 24: delegation for five years from 30 December 2013, report nine months before the end,
  tacit extension unless opposed three months before, objection period two months plus two.
* Art. 26: before the date of application, recycling at listed facilities authorised by a
  Member State is outside Regulation (EC) No 1013/2006.
* Art. 27: Regulation 1013/2006 excludes ships flying the flag of a Member State within the scope
  of this Regulation; from 20 May 2024 Art. 2(2)(i) of Regulation 2024/1157 takes over, except for
  ships that are hazardous waste in a Member State's jurisdiction exported for recovery (only its
  Arts. 39, 48, 49 and Title VII apply) and ships that are waste destined for disposal.
* Art. 29: feasibility report on a financial instrument by 31 December 2016. Art. 30(1): report on
  Directive 2008/99/EC by 31 December 2014; Art. 30(4): application report five years after the
  date of application.
* Art. 31: entry into force on the twentieth day after publication on 10 December 2013, so
  30 December 2013, the date also named in Art. 24(2).
* Art. 32(1): application from the earlier of (a) six months after the combined maximum annual
  output of listed facilities reaches 2,5 million LDT and (b) 31 December 2018, but not earlier
  than 31 December 2015; the output of a facility is its highest annual output over the preceding
  ten years. Art. 32(2): Arts. 2, 5(2) second subparagraph, 13, 14, 15, 16, 25 and 26 from
  31 December 2014; Art. 5(2) first and third subparagraphs and Art. 12(1) and (8) from
  31 December 2020. Art. 32(4): derogation for Member States without ships, except Arts. 4, 5, 11,
  12, 13, 14, 16(6), 18 to 22.

Differences from the figures given with the task:
* Art. 6(1) has only points (a) and (b). The notification of the intention to recycle is due
  within a timeframe determined by the administration, not "at least 14 days before recycling".
  The only 14-day time limit of the Regulation is Art. 13(2)(c): the facility operator sends the
  statement of completion within 14 days of the completion of the recycling.
* Art. 2(2) has a third exclusion, (c), for ships operating only in the waters of their flag
  Member State, and Art. 12 applies to third-country ships.
* The ready for recycling certificate of at most three months (Art. 10(3)) can be extended for a
  single point-to-point voyage to the facility (Art. 10(5)).
* The inventory obligation of existing ships from 31 December 2020 is to comply with Art. 5(1)
  (Annex II) "as far as practicable", with the Annex I materials as the floor (Art. 5(2), first
  and third subparagraphs).

Assumptions:
* Date of application: Art. 32(1) is modelled as a function of the date on which the 2,5 million
  LDT threshold was reached (`none` if never). No Commission notice under Art. 32(3) was read; the
  functions that depend on the date of application take it as a parameter, and the tests use
  `applicationDate none`, 31 December 2018.
* Art. 6(2)(a): the Basel Annex VII condition was added by Art. 82 of Regulation 2024/1157 and
  applies from 20 May 2024; before that date the original wording (listed facilities only), read
  on CELLAR in this run in the original text 32013R1257, applies.
* The date of publication of the European List is a parameter (only the deadline of
  31 December 2016 is in the text); whether a facility's country is in Annex VII to the Basel
  Convention is a Boolean input.
* Art. 9(3): "in the three month period before the expiry date" is read as `completion` plus three
  months not earlier than the expiry date; months are added with `Date.addMonths`, which takes the
  last day of a shorter month. Completion on the expiry date falls under (a).
* Art. 9(5): "a further period which shall not exceed five years" is read literally, as at most
  five years beyond the existing expiry date.
* Validity caps (Arts. 9, 10, 14, 16) use `Date.addMonths`; time limits for acting (Art. 12(8),
  Art. 13(2)(c), Art. 21(2)) use Regulation 1182/71, with the holidays of the Member State
  concerned as a parameter.
* Art. 7(3): the review period for tacit approval is counted in days from the receipt of the plan
  by the competent authority; tacit approval is deemed given at the end of its last day.
* Art. 16(4)(b)(ii): removal for want of updated evidence applies to facilities in third
  countries (the evidence of Art. 15(6)) once less than three months of the inclusion remain.
* Art. 21(2): the k-th three-year period starts 36 k months after the date of application.
* Art. 27 and Regulation 2024/1157: the classification is for ships within the scope of this
  Regulation; the continued application of Regulation 1013/2006 until 21 May 2026
  (Art. 85(2) of Regulation 2024/1157) and the staggered application of its other provisions
  are not modelled.
* Qualitative duties (Arts. 5(3), 6, 7(2), 13(1), 15(2)) are Boolean inputs.

Not modelled: Art. 1 (purpose), Arts. 18 to 20 (designations and contact persons), Art. 22
(penalties), Art. 25 (committee), Art. 28 (amendment of Directive 2009/16/EC), the formats of the
implementing acts and the IMO guidelines.

Case law: CELLAR links no judgment of the Court of Justice to this Regulation; none is cited.
Pending proposals were not checked against their text; none is modelled.
-/

namespace EuLaw.Environment.ShipRecycling

open EuLaw.Time
open EuLaw.Time.Reg1182_71 (periodEndDate periodEnd Period)

/-! ## Dates (Arts. 24, 29 to 32) -/

/-- Art. 31: publication in the Official Journal, OJ L 330, 10.12.2013. -/
def publishedOn : Date := ⟨2013, 12, 10⟩

/-- Art. 31: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce publishedOn none

/-- Art. 31 and Art. 24(2): the Regulation entered into force on 30 December 2013, the date from
    which Art. 24(2) counts the delegation. -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2013, 12, 30⟩ := by decide

/-- Art. 32(1): the date of application is not earlier than 31 December 2015. -/
def floorDate : Date := ⟨2015, 12, 31⟩

/-- Art. 32(1)(b): 31 December 2018. -/
def backstopDate : Date := ⟨2018, 12, 31⟩

/-- Art. 32(2)(a): 31 December 2014. -/
def earlyDate : Date := ⟨2014, 12, 31⟩

/-- Art. 32(2)(b) and Art. 8(4): 31 December 2020. -/
def existingShipsDate : Date := ⟨2020, 12, 31⟩

/-- Art. 32(1)(a): the capacity threshold, 2,5 million light displacement tonnes. -/
def capacityThresholdLDT : Nat := 2500000

/-- Art. 32(1)(a): the maximum annual ship recycling output of a facility is the highest annual
    output in the preceding 10-year period (for a newly authorised facility, the highest achieved);
    `outputs` lists the yearly outputs in LDT, most recent first. -/
def maxAnnualOutput (outputs : List Nat) : Nat := (outputs.take 10).foldr max 0

/-- Art. 32(1)(a): the threshold is met when the combined maximum annual output of the listed
    facilities is not less than 2,5 million LDT. -/
def capacityReached (combinedLDT : Nat) : Bool := combinedLDT ≥ capacityThresholdLDT

/-- Helper for Art. 32(1): the later of a date and a floor. -/
def notEarlierThan (floor d : Date) : Date := if d < floor then floor else d

/-- Art. 32(1)(a) and (b): the earlier of six months after the threshold date (if any) and
    31 December 2018. -/
def earlierDate : Option Date → Date
  | none => backstopDate
  | some t => if t.addMonths 6 ≤ backstopDate then t.addMonths 6 else backstopDate

/-- Art. 32(1): the date of application, given the date the 2,5 million LDT threshold was
    reached (`none` if it never was). -/
def applicationDate (thresholdReached : Option Date) : Date :=
  notEarlierThan floorDate (earlierDate thresholdReached)

/-- Helper for Art. 32(1): the floor is respected. -/
theorem le_notEarlierThan (f d : Date) : f ≤ notEarlierThan f d := by
  unfold notEarlierThan
  split
  · show f.toDays ≤ f.toDays
    omega
  · rename_i h
    have h' : ¬ d.toDays < f.toDays := h
    show f.toDays ≤ d.toDays
    omega

/-- Art. 32(1): the date of application is never before 31 December 2015. -/
theorem floor_le_applicationDate (t : Option Date) : floorDate ≤ applicationDate t :=
  le_notEarlierThan _ _

/-- Helper for Art. 32(1): the earlier date is never after 31 December 2018. -/
theorem earlierDate_le (t : Option Date) : earlierDate t ≤ backstopDate := by
  cases t with
  | none => show backstopDate.toDays ≤ backstopDate.toDays; omega
  | some t =>
    show (if t.addMonths 6 ≤ backstopDate then t.addMonths 6 else backstopDate) ≤ backstopDate
    split
    · assumption
    · show backstopDate.toDays ≤ backstopDate.toDays; omega

/-- Art. 32(1)(b): the date of application is never after 31 December 2018. -/
theorem applicationDate_le_backstop (t : Option Date) : applicationDate t ≤ backstopDate := by
  unfold applicationDate notEarlierThan
  split
  · show floorDate.toDays ≤ backstopDate.toDays
    decide
  · exact earlierDate_le t

/-- Art. 32(1)(b): if the capacity threshold is never reached, the Regulation applies from
    31 December 2018. -/
theorem applicationDate_none : applicationDate none = backstopDate := by decide

/-- Art. 32(1) and (2): provisions with their own date of application. -/
inductive Provision where
  /-- Art. 2. -/
  | art2
  /-- Art. 5(2), second subparagraph. -/
  | art5_2_second
  /-- Arts. 13 to 16. -/
  | art13to16
  /-- Art. 25. -/
  | art25
  /-- Art. 26. -/
  | art26
  /-- Art. 5(2), first and third subparagraphs. -/
  | art5_2_firstThird
  /-- Art. 12(1) and (8). -/
  | art12_1_8
  /-- Every other provision. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 32(1) and (2): the date from which a provision applies. -/
def appliesFrom (thresholdReached : Option Date) : Provision → Date
  | .art2 | .art5_2_second | .art13to16 | .art25 | .art26 => earlyDate
  | .art5_2_firstThird | .art12_1_8 => existingShipsDate
  | .other => applicationDate thresholdReached

/-- Art. 32(2): the early provisions apply before, and the inventory provisions after, the general
    date of application, whatever that date is. -/
theorem appliesFrom_order (t : Option Date) :
    appliesFrom t .art2 ≤ appliesFrom t .other ∧
      appliesFrom t .other ≤ appliesFrom t .art5_2_firstThird := by
  have h1 := floor_le_applicationDate t
  have h2 := applicationDate_le_backstop t
  have h1' : floorDate.toDays ≤ (applicationDate t).toDays := h1
  have h2' : (applicationDate t).toDays ≤ backstopDate.toDays := h2
  have e1 : earlyDate.toDays ≤ floorDate.toDays := by decide
  have e2 : backstopDate.toDays ≤ existingShipsDate.toDays := by decide
  constructor
  · show earlyDate.toDays ≤ (applicationDate t).toDays
    omega
  · show (applicationDate t).toDays ≤ existingShipsDate.toDays
    omega

/-- Art. 32(4): the provisions from which a Member State without ships may not derogate. -/
def nonDerogable : List String :=
  ["4", "5", "11", "12", "13", "14", "16(6)", "18", "19", "20", "21", "22"]

/-- Art. 32(4): a Member State that has closed its register, or has had no ships under its flag
    for three years, may derogate from a provision while no ship is registered, unless the
    provision is one of those listed; it must have notified the Commission at the latest on the
    date of application. -/
def mayDerogate (registerClosed : Bool) (yearsWithoutShips : Nat) (shipRegistered notified : Bool)
    (provision : String) : Bool :=
  (registerClosed || yearsWithoutShips ≥ 3) && !shipRegistered && notified &&
    !nonDerogable.contains provision

/-- Art. 24(2): the k-th five-year period of the delegation (k = 0 the first) ends 60 (k + 1)
    months after 30 December 2013. -/
def delegationPeriodEnd (k : Nat) : Date := entryIntoForce.addMonths (60 * (k + 1))

/-- Art. 24(5): the objection period for a delegated act, in months (two, extended by two). -/
def objectionMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 29: feasibility report on a financial instrument by 31 December 2016. -/
def financialIncentiveReportBy : Date := ⟨2016, 12, 31⟩

/-- Art. 30(1): report on bringing infringements under Directive 2008/99/EC by
    31 December 2014. -/
def environmentalCrimeReportBy : Date := ⟨2014, 12, 31⟩

/-- Art. 30(4): report on the application of the Regulation five years after its date of
    application. -/
def applicationReportBy (appl : Date) : Date := appl.addMonths 60

/-! ## Scope (Art. 2) and definitions (Art. 3) -/

/-- Art. 2(1): the flag of a ship. -/
inductive Flag where
  /-- Flag of a Member State. -/
  | memberState
  /-- Flag of a third country. -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 2: the facts that decide whether the Regulation applies to a ship. -/
structure Ship where
  /-- Art. 2(1). -/
  flag : Flag
  /-- Art. 2(2)(b) and Art. 3(1)(12): gross tonnage. -/
  grossTonnage : Nat
  /-- Art. 2(2)(a): warship, naval auxiliary or other state ship used, for the time being, only
      on government non-commercial service. -/
  governmentNonCommercial : Bool
  /-- Art. 2(2)(c): operating throughout its life only in waters under the sovereignty or
      jurisdiction of its flag Member State. -/
  onlyFlagStateWaters : Bool
  /-- Art. 2(1), second subparagraph: calling at a port or anchorage of a Member State. -/
  callingAtUnionPort : Bool
  deriving DecidableEq, Repr

/-- Art. 2(2)(b): the gross tonnage threshold, 500 GT. -/
def gtThreshold : Nat := 500

/-- Art. 2(2): the exclusions (a) to (c). -/
def excluded (s : Ship) : Bool :=
  s.governmentNonCommercial || decide (s.grossTonnage < gtThreshold) || s.onlyFlagStateWaters

/-- Art. 2(1), first subparagraph, and Art. 2(2): the Regulation (except Art. 12) applies. -/
def inScope (s : Ship) : Bool := s.flag == .memberState && !excluded s

/-- Art. 2(1), second subparagraph, and Art. 2(2): Art. 12 applies to a third-country ship
    calling at a port or anchorage of a Member State. -/
def art12Applies (s : Ship) : Bool :=
  s.flag == .thirdCountry && s.callingAtUnionPort && !excluded s

/-- Art. 2(2)(b): a ship of less than 500 GT is outside the Regulation. -/
theorem small_not_inScope (s : Ship) (h : s.grossTonnage < 500) : inScope s = false := by
  simp [inScope, excluded, gtThreshold, h]

/-- Art. 2(2)(a): a warship or other state ship on government non-commercial service is
    outside the Regulation. -/
theorem state_not_inScope (s : Ship) (h : s.governmentNonCommercial = true) :
    inScope s = false := by
  simp [inScope, excluded, h]

/-- Art. 2: a larger ship with otherwise identical facts stays in scope. -/
theorem inScope_mono_gt (s : Ship) (n : Nat) (h : s.grossTonnage ≤ n) (hs : inScope s = true) :
    inScope { s with grossTonnage := n } = true := by
  have hlt : decide (s.grossTonnage < gtThreshold) = false := by
    cases hd : decide (s.grossTonnage < gtThreshold) with
    | false => rfl
    | true => simp [inScope, excluded, hd] at hs
  have hn : decide (n < gtThreshold) = false := by
    have h1 : ¬ s.grossTonnage < 500 := of_decide_eq_false hlt
    exact decide_eq_false (by unfold gtThreshold; omega)
  simp only [inScope, excluded] at hs ⊢
  rw [hlt] at hs
  rw [hn]
  exact hs

/-- Art. 2(1): the general regime and the Art. 12 regime never apply to the same ship. -/
theorem inScope_art12_exclusive (s : Ship) : !(inScope s && art12Applies s) := by
  cases s with
  | mk f g a c p => cases f <;> simp [inScope, art12Applies]

/-- Art. 3(1)(2): construction facts that decide whether a ship is a new ship. -/
structure Construction where
  /-- Date the building contract was placed, if any. -/
  contract : Option Date
  /-- Date the keel was laid or the ship was at a similar stage of construction. -/
  keelLaid : Date
  /-- Date of delivery, if delivered. -/
  delivery : Option Date
  deriving DecidableEq, Repr

/-- Art. 3(1)(2): a new ship, given the date of application `appl`: contract on or after it (a);
    without a contract, keel laid six months after it or later (b); or delivery thirty months
    after it or later (c). -/
def isNewShip (appl : Date) (c : Construction) : Bool :=
  (match c.contract with
    | some d => decide (appl.toDays ≤ d.toDays)
    | none => decide ((appl.addMonths 6).toDays ≤ c.keelLaid.toDays)) ||
  (match c.delivery with
    | some d => decide ((appl.addMonths 30).toDays ≤ d.toDays)
    | none => false)

/-- Art. 3(1)(18): a space is safe-for-entry if (a) oxygen and flammable vapours, (b) toxic
    materials and (c) residues are all within the limits. -/
def safeForEntry (oxygenAndVapoursSafe toxicWithinLimits residuesControlled : Bool) : Bool :=
  oxygenAndVapoursSafe && toxicWithinLimits && residuesControlled

/-- Art. 3(1)(19): safe-for-hot work requires (a) non-explosive conditions, (b) safe-for-entry,
    (c) stable atmosphere and (d) treated adjacent spaces. -/
def safeForHotWork (nonExplosive entrySafe atmosphereStable adjacentTreated : Bool) : Bool :=
  nonExplosive && entrySafe && atmosphereStable && adjacentTreated

/-! ## Hazardous materials (Art. 4, Annexes I and II) -/

/-- Annex I: the hazardous materials whose installation or use is controlled. -/
inductive AnnexI where
  /-- Asbestos. -/
  | asbestos
  /-- Ozone-depleting substances (Montreal Protocol, Annexes A, B, C or E). -/
  | ozoneDepleting
  /-- Polychlorinated biphenyls. -/
  | pcb
  /-- Perfluorooctane sulfonic acid and its derivatives. -/
  | pfos
  /-- Anti-fouling compounds and systems regulated by the AFS Convention. -/
  | antiFouling
  deriving DecidableEq, Repr

/-- Annex I: the five entries. -/
def AnnexI.all : List AnnexI := [.asbestos, .ozoneDepleting, .pcb, .pfos, .antiFouling]

/-- Annex I, footnote (1), and Art. 12(2): the PFOS entry does not apply to ships flying the flag
    of a third country. -/
def AnnexI.appliesTo (m : AnnexI) (f : Flag) : Bool := !(m == .pfos && f == .thirdCountry)

/-- Art. 4 and Annex I: new installation of the material is prohibited on the ship (asbestos,
    ozone-depleting substances, PCB, PFOS); anti-fouling is governed by `antiFoulingPermitted`. -/
def newInstallationProhibited (m : AnnexI) (f : Flag) : Bool :=
  match m with
  | .antiFouling => false
  | m => m.appliesTo f

/-- Annex I, anti-fouling entry: the facts about an anti-fouling system. -/
structure AntiFoulingSystem where
  /-- Contains organotin compounds as a biocide. -/
  organotinBiocide : Bool
  /-- Its application or use is prohibited by the AFS Convention. -/
  prohibitedByAFS : Bool
  /-- Applied or employed consistently with the AFS Convention. -/
  consistentWithAFS : Bool
  deriving DecidableEq, Repr

/-- Art. 4 and Annex I, anti-fouling, points 1 and 2: no ship may apply organotin or
    AFS-prohibited systems; new ships and new installations must be consistent with the AFS
    Convention. -/
def antiFoulingPermitted (newShipOrInstallation : Bool) (a : AntiFoulingSystem) : Bool :=
  !a.organotinBiocide && !a.prohibitedByAFS && (!newShipOrInstallation || a.consistentWithAFS)

/-- Annex I: organotin anti-fouling is prohibited on every ship, new or existing. -/
theorem organotin_prohibited (n : Bool) (a : AntiFoulingSystem) (h : a.organotinBiocide = true) :
    antiFoulingPermitted n a = false := by
  simp [antiFoulingPermitted, h]

/-- Annex II: the items for the inventory of hazardous materials. -/
inductive AnnexII where
  /-- Item 1: any hazardous material listed in Annex I. -/
  | annexI (m : AnnexI)
  /-- Item 2. -/
  | cadmium
  /-- Item 3. -/
  | hexavalentChromium
  /-- Item 4. -/
  | lead
  /-- Item 5. -/
  | mercury
  /-- Item 6: polybrominated biphenyls. -/
  | pbb
  /-- Item 7: polybrominated diphenyl ethers. -/
  | pbde
  /-- Item 8: polychlorinated naphthalenes (more than 3 chlorine atoms). -/
  | pcn
  /-- Item 9. -/
  | radioactive
  /-- Item 10: certain short-chain chlorinated paraffins. -/
  | sccp
  /-- Item 11: brominated flame retardant (HBCDD). -/
  | hbcdd
  deriving DecidableEq, Repr

/-- Annex II: the materials covered, item 1 expanded into the five Annex I entries. -/
def AnnexII.items : List AnnexII :=
  AnnexI.all.map .annexI ++
    [.cadmium, .hexavalentChromium, .lead, .mercury, .pbb, .pbde, .pcn, .radioactive, .sccp,
      .hbcdd]

/-- Annex II, item 1: every Annex I material is an Annex II item. -/
theorem annexI_in_annexII (m : AnnexI) : AnnexII.annexI m ∈ AnnexII.items := by
  cases m <;> decide

/-! ## Inventory of hazardous materials (Art. 5) -/

/-- Art. 5(5): the three parts of the inventory. -/
inductive Part where
  /-- Part I: materials in the structure or equipment. -/
  | partI
  /-- Part II: operationally generated waste. -/
  | partII
  /-- Part III: stores. -/
  | partIII
  deriving DecidableEq, Repr

/-- Art. 5(6) and (7): Part I during the operational life; Parts I, II and III before
    recycling. -/
def requiredParts (priorToRecycling : Bool) : List Part :=
  if priorToRecycling then [.partI, .partII, .partIII] else [.partI]

/-- Art. 5(1) and Art. 5(2), third subparagraph: the minimum materials Part I identifies: Annex II
    for a new ship, Annex I for an existing ship. -/
def minimumItems (newShip : Bool) : List AnnexII :=
  if newShip then AnnexII.items else AnnexI.all.map .annexI

/-- Art. 5(1) and (2): the existing-ship list is contained in the new-ship list. -/
theorem minimumItems_existing_sub_new :
    (minimumItems false).all (fun x => (minimumItems true).contains x) = true := by decide

/-- Art. 5(1), Art. 5(2) and Art. 32(2): an inventory is required on board on date `d`: for a new
    ship from the date of application `appl`; for an existing ship from 31 December 2020, or, if it
    is going for recycling, from the publication of the European List `listPublished` (and not
    before 31 December 2014). -/
def inventoryRequired (appl listPublished : Date) (newShip goingForRecycling : Bool)
    (d : Date) : Bool :=
  (newShip && decide (appl.toDays ≤ d.toDays)) ||
    (!newShip && (decide (existingShipsDate.toDays ≤ d.toDays) ||
      (goingForRecycling && decide (listPublished.toDays ≤ d.toDays) &&
        decide (earlyDate.toDays ≤ d.toDays))))

/-- Art. 5(2) and Art. 32(2)(b): every existing ship in scope needs an inventory from
    31 December 2020. -/
theorem inventoryRequired_existing (appl lp : Date) (g : Bool) (d : Date)
    (h : existingShipsDate ≤ d) : inventoryRequired appl lp false g d = true := by
  have h' : existingShipsDate.toDays ≤ d.toDays := h
  simp [inventoryRequired, h']

/-- Art. 5: once an inventory is required, it stays required. -/
theorem inventoryRequired_mono (appl lp : Date) (n g : Bool) {d d' : Date} (hd : d ≤ d')
    (h : inventoryRequired appl lp n g d = true) : inventoryRequired appl lp n g d' = true := by
  have hd' : d.toDays ≤ d'.toDays := hd
  cases n <;> cases g <;> simp [inventoryRequired] at h ⊢ <;> omega

/-- Art. 5(3) and (4): the qualitative requirements on the inventory. -/
structure InventoryQuality where
  /-- Art. 5(3)(a): specific to the ship. -/
  shipSpecific : Bool
  /-- Art. 5(3)(b): evidence of compliance with Art. 4. -/
  evidencesArt4 : Bool
  /-- Art. 5(3)(c): compiled taking into account the IMO guidelines. -/
  imoGuidelines : Bool
  /-- Art. 5(3)(d): verified by the administration or an authorised recognised organisation. -/
  verified : Bool
  /-- Art. 5(4): for existing ships, a visual or sampling check plan. -/
  checkPlan : Bool
  deriving DecidableEq, Repr

/-- Art. 5(3) and (4): the inventory meets the requirements (the check plan only for existing
    ships). -/
def InventoryQuality.ok (q : InventoryQuality) (newShip : Bool) : Bool :=
  q.shipSpecific && q.evidencesArt4 && q.imoGuidelines && q.verified && (newShip || q.checkPlan)

/-! ## Surveys and certificates (Arts. 8 to 10) -/

/-- Art. 8(3): the four kinds of survey. -/
inductive Survey where
  /-- Art. 8(3)(a) and 8(4). -/
  | initial
  /-- Art. 8(3)(b) and 8(5). -/
  | renewal
  /-- Art. 8(3)(c) and 8(6). -/
  | additional
  /-- Art. 8(3)(d) and 8(7). -/
  | final
  deriving DecidableEq, Repr

/-- Art. 8(4): latest date of the initial survey: before the ship is put in service for a new
    ship, 31 December 2020 for an existing ship. -/
def initialSurveyDeadline (newShip : Bool) (putInService : Date) : Date :=
  if newShip then putInService else existingShipsDate

/-- Art. 8(5): the renewal interval set by the administration does not exceed five years. -/
def renewalIntervalOk (months : Nat) : Bool := months ≤ 60

/-- Art. 8(7): the final survey verifies (a) the inventory under Art. 5, (b) the plan under
    Art. 7 and (c) that the facility is on the European List. -/
def finalSurveyPasses (inventoryOk planOk facilityListed : Bool) : Bool :=
  inventoryOk && planOk && facilityListed

/-- Art. 8(8): initial and final survey may be combined only for existing ships intended for
    recycling. -/
def combinedSurveyAllowed (newShip intendedForRecycling : Bool) : Bool :=
  !newShip && intendedForRecycling

/-- Art. 9: what a successful survey leads to. -/
inductive CertificateAction where
  /-- Art. 9(1): an inventory certificate. -/
  | inventoryCertificate
  /-- Art. 9(2): endorsement of the inventory certificate. -/
  | endorsement
  /-- Art. 9(9): a ready for recycling certificate. -/
  | readyForRecycling
  deriving DecidableEq, Repr

/-- Art. 9(1), (2) and (9): the certificate issued after a successful survey; after a combined
    initial and final survey (Art. 8(8)) only the ready for recycling certificate. -/
def certificateAfter (s : Survey) (combined : Bool) : CertificateAction :=
  match s with
  | .initial => if combined then .readyForRecycling else .inventoryCertificate
  | .renewal => .inventoryCertificate
  | .additional => .endorsement
  | .final => .readyForRecycling

/-- Art. 10(1): an inventory certificate lasts at most five years from issue. -/
def inventoryCertMaxExpiry (issued : Date) : Date := issued.addMonths 60

/-- Art. 9(3): the case of a renewal survey. -/
inductive RenewalCase where
  /-- Art. 9(3)(a): within the three months before expiry. -/
  | withinThreeMonths
  /-- Art. 9(3)(b): after expiry. -/
  | afterExpiry
  /-- Art. 9(3)(c): more than three months before expiry. -/
  | early
  deriving DecidableEq, Repr

/-- Art. 9(3): classification of the completion date of the renewal survey against the expiry
    date of the existing certificate. -/
def renewalCase (expiry completion : Date) : RenewalCase :=
  if expiry.toDays < completion.toDays then .afterExpiry
  else if (completion.addMonths 3).toDays < expiry.toDays then .early
  else .withinThreeMonths

/-- Art. 9(3): the latest expiry date of the new certificate: five years from the existing
    expiry in cases (a) and (b), five years from completion in case (c). -/
def renewalMaxExpiry (expiry completion : Date) : Date :=
  match renewalCase expiry completion with
  | .early => completion.addMonths 60
  | _ => expiry.addMonths 60

/-- Art. 9(3): a renewal never yields a certificate running more than five years beyond the
    expiry of the existing one. -/
theorem renewalMaxExpiry_le {e c : Date} (he : e.Valid) (hc : c.Valid) :
    renewalMaxExpiry e c ≤ e.addMonths 60 := by
  unfold renewalMaxExpiry renewalCase
  by_cases h1 : e.toDays < c.toDays
  · simp only [h1, ↓reduceIte]
    exact Nat.le_refl _
  · by_cases h2 : (c.addMonths 3).toDays < e.toDays
    · simp only [h1, h2, ↓reduceIte]
      have h3 : c.toDays ≤ (c.addMonths 3).toDays := Date.toDays_le_addMonths hc 3
      have h4 : c ≤ e := by
        show c.toDays ≤ e.toDays
        omega
      exact Date.addMonths_mono hc he h4 60
    · simp only [h1, h2, ↓reduceIte]
      exact Nat.le_refl _

/-- Art. 9(3)(b): counterexample to "a renewed certificate runs past the renewal survey": a
    survey completed more than five years after the expiry yields a maximum expiry already
    past. -/
theorem renewal_late_counterexample :
    (renewalMaxExpiry ⟨2025, 6, 1⟩ ⟨2031, 1, 1⟩).toDays < (⟨2031, 1, 1⟩ : Date).toDays := by
  decide

/-- Art. 9(4): an endorsed existing certificate is valid at most five months after its
    expiry. -/
def endorsementMaxExpiry (expiry : Date) : Date := expiry.addMonths 5

/-- Art. 9(5): a certificate issued for less than five years may be extended by at most five
    years (`none` if it was issued for five years). -/
def shortCertificateExtensionMax (issued expiry : Date) : Option Date :=
  if expiry.toDays < (issued.addMonths 60).toDays then some (expiry.addMonths 60) else none

/-- Art. 9(6): in special circumstances, the new certificate runs at most five years from the
    completion of the renewal survey. -/
def specialCircumstancesMaxExpiry (completion : Date) : Date := completion.addMonths 60

/-- Art. 9(7): extension of at most three months to reach the port of survey. -/
def voyageExtensionMax (expiry : Date) : Date := expiry.addMonths 3

/-- Art. 9(8): grace period of at most one month for a ship on short voyages not extended under
    Art. 9(7). -/
def shortVoyageGraceMax (expiry : Date) : Date := expiry.addMonths 1

/-- Art. 9(7) and (8): after an extension, the new certificate runs at most five years from the
    expiry before the extension. -/
def afterExtensionMaxExpiry (originalExpiry : Date) : Date := originalExpiry.addMonths 60

/-- Art. 9 and Art. 10: an inventory certificate. -/
structure InventoryCertificate where
  /-- Date of issue. -/
  issued : Date
  /-- Date of expiry. -/
  expiry : Date
  deriving DecidableEq, Repr

/-- Art. 10(1): the period does not exceed five years. -/
def InventoryCertificate.wellFormed (c : InventoryCertificate) : Bool :=
  decide (c.issued.toDays ≤ c.expiry.toDays) &&
    decide (c.expiry.toDays ≤ (inventoryCertMaxExpiry c.issued).toDays)

/-- Art. 10(2): the certificate is valid on `d` unless (a) the condition of the ship does not
    correspond substantially with its particulars or (b) the renewal survey was not completed
    within the intervals of Art. 8(5). -/
def InventoryCertificate.validOn (c : InventoryCertificate) (d : Date)
    (conditionCorresponds renewalOnTime : Bool) : Bool :=
  decide (c.issued.toDays ≤ d.toDays) && decide (d.toDays ≤ c.expiry.toDays) &&
    conditionCorresponds && renewalOnTime

/-- Art. 10(3): a ready for recycling certificate lasts at most three months. -/
def readyForRecyclingMaxExpiry (issued : Date) : Date := issued.addMonths 3

/-- Art. 9(9) and Art. 10(3) to (5): a ready for recycling certificate. -/
structure ReadyForRecyclingCertificate where
  /-- Date of issue. -/
  issued : Date
  /-- Date of expiry. -/
  expiry : Date
  /-- Art. 10(5): extended for a single point-to-point voyage to the facility. -/
  voyageExtension : Bool
  deriving DecidableEq, Repr

/-- Art. 10(3): the period does not exceed three months. -/
def ReadyForRecyclingCertificate.wellFormed (c : ReadyForRecyclingCertificate) : Bool :=
  decide (c.issued.toDays ≤ c.expiry.toDays) &&
    decide (c.expiry.toDays ≤ (readyForRecyclingMaxExpiry c.issued).toDays)

/-- Art. 10(3) to (5): validity on `d`: within its period, or after it while on the extended
    point-to-point voyage, and only while the condition of the ship corresponds substantially
    with the inventory certificate (10(4)). -/
def ReadyForRecyclingCertificate.validOn (c : ReadyForRecyclingCertificate) (d : Date)
    (conditionCorresponds onVoyageToFacility : Bool) : Bool :=
  conditionCorresponds && decide (c.issued.toDays ≤ d.toDays) &&
    (decide (d.toDays ≤ c.expiry.toDays) || (c.voyageExtension && onVoyageToFacility))

/-- Art. 10(4): a ship whose condition no longer corresponds loses its ready for recycling
    certificate, whatever the dates. -/
theorem rfr_invalid_if_condition (c : ReadyForRecyclingCertificate) (d : Date) (v : Bool) :
    c.validOn d false v = false := by
  simp [ReadyForRecyclingCertificate.validOn]

/-! ## Port State control and third-country ships (Arts. 11 and 12) -/

/-- Art. 11(1) and (2): a detailed inspection is permitted only without a valid certificate or
    on clear grounds of (a) a mismatch with the certificate or Part I, or (b) no maintenance
    procedure on board. -/
def detailedInspectionPermitted (validCertificate mismatch noMaintenanceProcedure : Bool) : Bool :=
  !validCertificate || mismatch || noMaintenanceProcedure

/-- Art. 11(3) and Art. 12(5): a ship may be warned, detained, dismissed or excluded for failing
    to submit the certificate (or statement of compliance) on request; failure to update the
    inventory is not a detainable deficiency. -/
def detainable (failedToSubmitCertificate _failedToUpdateInventory : Bool) : Bool :=
  failedToSubmitCertificate

/-- Art. 11(3): failure to update the inventory alone never justifies detention. -/
theorem update_failure_not_detainable : detainable false true = false := rfl

/-- Art. 11(4) and Art. 12(1), second subparagraph: access to a port despite a deficiency, on
    force majeure, overriding safety, pollution or rectification grounds, with adequate measures
    for safe entry. -/
def accessPermitted (forceMajeure safety pollution rectification adequateMeasures : Bool) :
    Bool :=
  (forceMajeure || safety || pollution || rectification) && adequateMeasures

/-- Art. 12(1) and Art. 32(2)(b): a third-country ship calling at a Union port needs an inventory
    on board from 31 December 2020. -/
def thirdCountryInventoryRequired (s : Ship) (d : Date) : Bool :=
  art12Applies s && decide (existingShipsDate.toDays ≤ d.toDays)

/-- Art. 12(8): a ship moving to a Member State flag needs an inventory within six months of
    registration (Regulation 1182/71) or at the next survey under Art. 8(3), whichever comes
    first. -/
def reflaggingInventoryDeadline (hol : List Date) (registered : Date) (nextSurvey : Option Date) :
    Date :=
  let six := periodEndDate hol registered (.months 6)
  match nextSurvey with
  | some s => if s.toDays < six.toDays then s else six
  | none => six

/-- Art. 12(8): the deadline is never later than the six-month limit. -/
theorem reflaggingInventoryDeadline_le (hol : List Date) (r : Date) (s : Option Date) :
    reflaggingInventoryDeadline hol r s ≤ periodEndDate hol r (.months 6) := by
  cases s with
  | none => exact Nat.le_refl _
  | some s =>
    show (if s.toDays < (periodEndDate hol r (.months 6)).toDays then s
      else periodEndDate hol r (.months 6)) ≤ periodEndDate hol r (.months 6)
    split
    · rename_i h
      show s.toDays ≤ (periodEndDate hol r (.months 6)).toDays
      omega
    · exact Nat.le_refl _

/-- Art. 12(7) and Art. 17: the language of a document. -/
inductive Language where
  /-- English. -/
  | english
  /-- French. -/
  | french
  /-- Spanish. -/
  | spanish
  /-- Any other language. -/
  | other (name : String)
  deriving DecidableEq, Repr

/-- Art. 12(7) and Art. 17(2): a translation into English, French or Spanish is needed when the
    document is in another language. -/
def translationNeeded (l : Language) : Bool :=
  match l with
  | .other _ => true
  | _ => false

/-- Art. 17(1): the ship recycling plan needs a translation unless it is in English, French or
    Spanish or the administration is satisfied that it is unnecessary. -/
def planTranslationNeeded (l : Language) (administrationWaives : Bool) : Bool :=
  translationNeeded l && !administrationWaives

/-! ## Ship recycling facilities and the European List (Arts. 7, 13 to 16) -/

/-- Art. 13(1): the requirements for inclusion in the European List. -/
structure FacilityRequirements where
  /-- Art. 13(1)(a): authorised by its competent authorities. -/
  authorised : Bool
  /-- Art. 13(1)(b): designed, constructed and operated safely and soundly. -/
  safeDesign : Bool
  /-- Art. 13(1)(c): operates from built structures. -/
  builtStructures : Bool
  /-- Art. 13(1)(d): management and monitoring systems. -/
  managementSystems : Bool
  /-- Art. 13(1)(e): ship recycling facility plan. -/
  facilityPlan : Bool
  /-- Art. 13(1)(f): prevents adverse effects, including control of leakage in intertidal
      zones. -/
  leakageControlled : Bool
  /-- Art. 13(1)(g)(i): containment, handling on impermeable floors with effective drainage. -/
  containment : Bool
  /-- Art. 13(1)(g)(ii): waste documented and transferred only to authorised facilities. -/
  wasteToAuthorisedFacilities : Bool
  /-- Art. 13(1)(h): emergency preparedness and response plan, rapid access. -/
  emergencyPlan : Bool
  /-- Art. 13(1)(i): worker safety and training, protective equipment. -/
  workerSafety : Bool
  /-- Art. 13(1)(j): records on incidents, accidents and occupational diseases. -/
  incidentRecords : Bool
  /-- Art. 13(1)(k): agrees to comply with Art. 13(2). -/
  agreesToArt13_2 : Bool
  deriving DecidableEq, Repr

/-- Art. 13(1): all the requirements (a) to (k) are met. -/
def FacilityRequirements.met (r : FacilityRequirements) : Bool :=
  r.authorised && r.safeDesign && r.builtStructures && r.managementSystems && r.facilityPlan &&
    r.leakageControlled && r.containment && r.wasteToAuthorisedFacilities && r.emergencyPlan &&
    r.workerSafety && r.incidentRecords && r.agreesToArt13_2

/-- Art. 13(1)(c): a facility that does not operate from built structures (beaching) cannot be
    listed, whatever else it does. -/
theorem no_built_structures_not_met (r : FacilityRequirements) (h : r.builtStructures = false) :
    r.met = false := by
  simp [FacilityRequirements.met, h]

/-- Art. 13(2)(c): the statement of completion is due within 14 days of the completion of the
    total or partial recycling, computed under Regulation 1182/71. -/
def completionStatementDue (hol : List Date) (completed : Date) : Date :=
  periodEndDate hol completed (.days 14)

/-- Art. 13(2)(c): the statement is never due earlier than 14 days after completion. -/
theorem completionStatementDue_ge (hol : List Date) (completed : Date) :
    completed.toDays + 14 ≤ (completionStatementDue hol completed).toDays := by
  unfold completionStatementDue periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.days_le_periodEnd hol completed 14

/-- Art. 14(1) and Art. 16(3): authorisations and inclusions last at most five years. -/
def fiveYearsFrom (d : Date) : Date := d.addMonths 60

/-- Art. 14(3): the Member States' lists were due by 31 March 2015. -/
def memberStateListsBy : Date := ⟨2015, 3, 31⟩

/-- Art. 16(2): the European List was due by 31 December 2016. -/
def europeanListBy : Date := ⟨2016, 12, 31⟩

/-- Art. 14(4): the measures when a facility in a Member State ceases to comply with Art. 13. -/
inductive NonComplianceMeasure where
  /-- Suspension of the authorisation. -/
  | suspend
  /-- Withdrawal of the authorisation. -/
  | withdraw
  /-- Corrective action by the ship recycling company. -/
  | correctiveAction
  deriving DecidableEq, Repr

/-- Art. 7(3): the approval procedure for the ship recycling plan in the state of the
    facility. -/
inductive ApprovalProcedure where
  /-- Explicit approval by written notification. -/
  | explicit
  /-- Tacit approval after a review period of the given number of days. -/
  | tacit (reviewDays : Nat)
  deriving DecidableEq, Repr

/-- Art. 7(3): what the competent authority communicated about the plan. -/
inductive AuthorityResponse where
  /-- Written notification of approval on the given date. -/
  | approval (date : Date)
  /-- Written objection (or refusal) on the given date. -/
  | objection (date : Date)
  /-- Nothing. -/
  | silence
  deriving DecidableEq, Repr

/-- Art. 7(3): the date on which the plan is approved, if it is: explicitly on notification;
    tacitly at the end of the review period if no written objection was communicated within
    it. -/
def planApprovedOn (p : ApprovalProcedure) (received : Date) (r : AuthorityResponse) :
    Option Date :=
  match p, r with
  | _, .approval d => some d
  | .explicit, _ => none
  | .tacit n, .objection d =>
      if d.toDays ≤ received.toDays + n then none else some (received.addDays n)
  | .tacit n, .silence => some (received.addDays n)

/-- Art. 7(3): under the explicit procedure, silence never approves the plan. -/
theorem explicit_silence (received : Date) :
    planApprovedOn .explicit received .silence = none := rfl

/-- Art. 7(3): under the tacit procedure, silence approves the plan at the end of the review
    period. -/
theorem tacit_silence (n : Nat) (received : Date) :
    planApprovedOn (.tacit n) received .silence = some (received.addDays n) := rfl

/-- Art. 16(1) and (2): the location of a listed facility, which decides its sub-list. -/
inductive Location where
  /-- In a Member State (Art. 14). -/
  | memberState
  /-- In a third country (Art. 15). -/
  | thirdCountry
  deriving DecidableEq, Repr

/-- Art. 16: an entry of the European List. -/
structure ListEntry where
  /-- Art. 16(2): the sub-list. -/
  location : Location
  /-- Date of inclusion. -/
  included : Date
  /-- Art. 16(3): date of expiry of the inclusion. -/
  expiry : Date
  /-- Art. 16(2)(d): the plan approval procedure. -/
  approval : ApprovalProcedure
  /-- Art. 16(2)(e): maximum annual ship recycling output, in LDT. -/
  maxAnnualOutputLDT : Nat
  /-- Art. 6(2)(a): the facility is in a country listed in Annex VII to the Basel
      Convention. -/
  baselAnnexVII : Bool
  /-- Art. 16(4)(b)(i): still complies with Art. 13. -/
  compliant : Bool
  /-- Art. 15(6) and Art. 16(4)(b)(ii): date of the updated evidence for renewal, if any. -/
  evidenceUpdated : Option Date
  deriving DecidableEq, Repr

/-- Art. 16(3): an inclusion lasts at most five years. -/
def ListEntry.wellFormed (e : ListEntry) : Bool :=
  decide (e.included.toDays ≤ e.expiry.toDays) &&
    decide (e.expiry.toDays ≤ (fiveYearsFrom e.included).toDays)

/-- Art. 16(3): the facility is on the European List on `d`. -/
def ListEntry.listedOn (e : ListEntry) (d : Date) : Bool :=
  decide (e.included.toDays ≤ d.toDays) && decide (d.toDays ≤ e.expiry.toDays)

/-- Art. 15(6) and Art. 16(4)(b)(ii): the updated evidence was provided at least three months
    before the expiry. -/
def ListEntry.evidenceInTime (e : ListEntry) : Bool :=
  match e.evidenceUpdated with
  | some d => decide ((d.addMonths 3).toDays ≤ e.expiry.toDays)
  | none => false

/-- Art. 16(4)(b): a ground for removal on `today`: (i) the facility no longer complies with
    Art. 13, or (ii) for a facility in a third country, less than three months of the inclusion
    remain and the updated evidence was not provided in time. -/
def ListEntry.removalGround (e : ListEntry) (today : Date) : Bool :=
  !e.compliant ||
    (e.location == .thirdCountry && !e.evidenceInTime &&
      decide (e.expiry.toDays < (today.addMonths 3).toDays))

/-- Art. 32(1)(a): the combined maximum annual output of the listed facilities. -/
def listCapacity (entries : List ListEntry) : Nat :=
  (entries.map (·.maxAnnualOutputLDT)).foldr (· + ·) 0

/-- Art. 15(2): the evidence a third-country facility submits with its application. -/
structure ThirdCountryApplication where
  /-- Art. 15(2)(a): permits of the facility and its contractors. -/
  permits : Bool
  /-- Art. 15(2)(b): tacit or explicit plan approval, with the review period. -/
  approvalProcedureStated : Bool
  /-- Art. 15(2)(c): accepts Member State ships only in accordance with the Regulation. -/
  acceptsOnlyCompliantly : Bool
  /-- Art. 15(2)(d): safe-for-hot work and safe-for-entry capability. -/
  safeConditionsCapability : Bool
  /-- Art. 15(2)(e): map of the boundary and operations. -/
  boundaryMap : Bool
  /-- Art. 15(2)(f): removal and waste management of each Annex I material. -/
  hazardousMaterialHandling : Bool
  /-- Art. 15(2)(g): ship recycling facility plan adopted. -/
  facilityPlan : Bool
  /-- Art. 15(2)(h): identification information. -/
  identification : Bool
  /-- Art. 15(4): certification by an independent verifier after a site inspection. -/
  independentCertification : Bool
  /-- Art. 15(5): downstream waste facilities operate to broadly equivalent standards. -/
  downstreamEquivalent : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2), (4) and (5) with Art. 16(1)(b): the application is complete for inclusion. -/
def ThirdCountryApplication.complete (a : ThirdCountryApplication) : Bool :=
  a.permits && a.approvalProcedureStated && a.acceptsOnlyCompliantly &&
    a.safeConditionsCapability && a.boundaryMap && a.hazardousMaterialHandling && a.facilityPlan &&
    a.identification && a.independentCertification && a.downstreamEquivalent

/-- Art. 16(4)(a): a facility may be included if (i) authorised under Art. 14 (Member State) or
    (ii) its application under Art. 15 is complete and it meets Art. 13 (third country). -/
def mayBeIncluded (loc : Location) (authorisedUnderArt14 : Bool) (a : ThirdCountryApplication)
    (r : FacilityRequirements) : Bool :=
  match loc with
  | .memberState => authorisedUnderArt14
  | .thirdCountry => a.complete && r.met

/-! ## The ship owner (Art. 6) -/

/-- Art. 85(1) and Art. 86(3)(b) of Regulation (EU) 2024/1157: the repeal of Regulation
    1013/2006, the new exclusion of Art. 2(2)(i) and the new wording of Art. 6(2)(a) of this
    Regulation (Art. 82) take effect on 20 May 2024. -/
def wasteShipment2024Date : Date := ⟨2024, 5, 20⟩

/-- Art. 6(2)(a): the facts about a ship destined for recycling that matter under the waste
    shipment rules. -/
structure Destination where
  /-- The ship is considered waste. -/
  isWaste : Bool
  /-- The ship is considered hazardous waste. -/
  hazardousWaste : Bool
  /-- Located in an area under the national jurisdiction of a Member State. -/
  inMemberStateJurisdiction : Bool
  /-- Exported from the Union. -/
  exportedFromUnion : Bool
  /-- Destined for disposal rather than recovery. -/
  forDisposal : Bool
  deriving DecidableEq, Repr

/-- Art. 6(2)(a): the ship is hazardous waste in a Member State's jurisdiction exported from the
    Union. -/
def Destination.hazardousExport (s : Destination) : Bool :=
  s.hazardousWaste && s.inMemberStateJurisdiction && s.exportedFromUnion

/-- Art. 6(2)(a): the facility may receive the ship on `d`: it is on the European List and, from
    20 May 2024 (wording of Art. 82 of Regulation 2024/1157), for a ship that is exported
    hazardous waste, in a country listed in Annex VII to the Basel Convention. -/
def facilityPermitted (e : ListEntry) (s : Destination) (d : Date) : Bool :=
  e.listedOn d &&
    (!s.hazardousExport || decide (d.toDays < wasteShipment2024Date.toDays) || e.baselAnnexVII)

/-- Art. 6(2)(a): only listed facilities are permitted. -/
theorem facilityPermitted_listed (e : ListEntry) (s : Destination) (d : Date)
    (h : facilityPermitted e s d = true) : e.listedOn d = true := by
  simp only [facilityPermitted, Bool.and_eq_true] at h
  exact h.1

/-- Art. 6(2)(a): from 20 May 2024, for an exported hazardous-waste ship the facility must be in
    a Basel Annex VII country. -/
theorem hazardousExport_needs_annexVII (e : ListEntry) (s : Destination) (d : Date)
    (hs : s.hazardousExport = true) (hd : wasteShipment2024Date ≤ d)
    (h : facilityPermitted e s d = true) : e.baselAnnexVII = true := by
  have hd' : wasteShipment2024Date.toDays ≤ d.toDays := hd
  have hn : decide (d.toDays < wasteShipment2024Date.toDays) = false :=
    decide_eq_false (by omega)
  simp only [facilityPermitted, hs, hn, Bool.not_true, Bool.false_or, Bool.and_eq_true] at h
  exact h.2

/-- Art. 6(2)(a): counterexample to "a listed facility may receive any ship": a listed facility
    outside Basel Annex VII may not receive an exported hazardous-waste ship in 2026, although it
    could have in 2023. -/
theorem listed_not_enough :
    facilityPermitted ⟨.thirdCountry, ⟨2023, 6, 1⟩, ⟨2028, 5, 31⟩, .explicit, 300000, false, true,
        none⟩ ⟨true, true, true, true, false⟩ ⟨2026, 6, 1⟩ = false ∧
      facilityPermitted ⟨.thirdCountry, ⟨2023, 6, 1⟩, ⟨2028, 5, 31⟩, .explicit, 300000, false,
        true, none⟩ ⟨true, true, true, true, false⟩ ⟨2023, 12, 1⟩ = true := by decide

/-- Art. 6: what the ship owner has done when preparing to send a ship for recycling. -/
structure OwnerPreparation where
  /-- Art. 6(1)(a): ship-relevant information given to the facility operator. -/
  infoToOperator : Bool
  /-- Art. 6(1)(b): date of the written notification to the administration, if any. -/
  notified : Option Date
  /-- Art. 6(1)(b)(i) and (ii): the notification includes the inventory and the information. -/
  notificationComplete : Bool
  /-- Art. 6(2)(b): residues, fuel oil and waste on board minimised. -/
  residuesMinimised : Bool
  /-- Art. 6(2)(c): ready for recycling certificate held. -/
  readyForRecyclingCertificate : Bool
  /-- Art. 6(2)(c): certificate issued after receipt of the approved plan. -/
  certificateAfterApprovedPlan : Bool
  /-- Art. 6(3): the ship is a tanker. -/
  tanker : Bool
  /-- Art. 6(3): cargo tanks and pump rooms ready for safe-for-hot work certification. -/
  tanksReadyForHotWork : Bool
  /-- Art. 6(4): copy of the certificate given to the operator. -/
  certificateCopyToOperator : Bool
  deriving DecidableEq, Repr

/-- Art. 6(1)(b): the notification was made within the timeframe the administration determined,
    here a lead time of `leadDays` days before recycling starts. -/
def notifiedInTime (p : OwnerPreparation) (leadDays : Nat) (recyclingStarts : Date) : Bool :=
  match p.notified with
  | some d => decide (d.toDays + leadDays ≤ recyclingStarts.toDays)
  | none => false

/-- Art. 6(1) to (4): the owner has met its duties for recycling at facility `e` on `start`. -/
def ownerReady (p : OwnerPreparation) (leadDays : Nat) (e : ListEntry) (s : Destination)
    (start : Date) : Bool :=
  p.infoToOperator && notifiedInTime p leadDays start && p.notificationComplete &&
    facilityPermitted e s start && p.residuesMinimised && p.readyForRecyclingCertificate &&
    p.certificateAfterApprovedPlan && (!p.tanker || p.tanksReadyForHotWork) &&
    p.certificateCopyToOperator

/-- Art. 6(5): who is responsible for the ship. -/
inductive Responsible where
  /-- The ship owner. -/
  | owner
  /-- The operator of the ship recycling facility. -/
  | operator
  deriving DecidableEq, Repr

/-- Art. 6(5): the operator may decline the ship if its condition does not correspond
    substantially with the inventory certificate, including an unmaintained Part I. -/
def operatorMayDecline (conditionCorresponds partIMaintained : Bool) : Bool :=
  !conditionCorresponds || !partIMaintained

/-- Art. 6(5): the owner stays responsible until the operator accepts the ship. -/
def responsible (operatorAccepted : Bool) : Responsible :=
  if operatorAccepted then .operator else .owner

/-! ## Reports, requests for action, waste shipments (Arts. 21, 23, 26, 27) -/

/-- Art. 21(2): the k-th three-year reporting period (k = 0 the first) ends 36 (k + 1) months
    after the date of application. -/
def reportPeriodEnd (appl : Date) (k : Nat) : Date := appl.addMonths (36 * (k + 1))

/-- Art. 21(2): the report is due nine months after the end of the period, computed under
    Regulation 1182/71. -/
def reportDue (hol : List Date) (appl : Date) (k : Nat) : Date :=
  periodEndDate hol (reportPeriodEnd appl k) (.months 9)

/-- Art. 23(1): who may request the Commission to act on a breach of Art. 13 with Arts. 15 and
    16(1)(b): persons affected or likely to be affected, persons with a sufficient interest, and
    NGOs meeting Art. 11 of Regulation 1367/2006 (deemed to have one). -/
def mayRequestAction (affected sufficientInterest qualifyingNGO : Bool) : Bool :=
  affected || sufficientInterest || qualifyingNGO

/-- Art. 23(3): the Commission considers a request whose information shows a breach or an
    imminent threat in a plausible manner. -/
def commissionConsiders (entitled plausible : Bool) : Bool := entitled && plausible

/-- Arts. 26 and 27: which waste shipment rules govern a ship. -/
inductive WasteShipmentRule where
  /-- The waste shipment regulation in force applies in full. -/
  | generalRules
  /-- The ship is excluded from the waste shipment regulation; this Regulation governs. -/
  | excludedShipRecycling
  /-- Art. 2(2)(i)(i) of Regulation 2024/1157: only its Arts. 39, 48, 49 and Title VII apply. -/
  | limitedProvisions
  deriving DecidableEq, Repr

/-- Arts. 26 and 27 of this Regulation and Art. 2(2)(i) of Regulation 2024/1157: the rules for a
    ship that is waste on `d`. Before 20 May 2024, ships in scope are excluded from Regulation
    1013/2006 from the date of application `appl` (Art. 27) and, before it, when a Member State
    has authorised their recycling at a listed facility after the list was published
    (Art. 26). From 20 May 2024, Art. 2(2)(i) of Regulation 2024/1157 excludes them except for
    hazardous waste exported from a Member State's jurisdiction for recovery (limited provisions)
    and waste in a Member State's jurisdiction destined for disposal. -/
def wasteShipmentRule (appl listPublished : Date) (s : Ship) (authorisedArt26 : Bool)
    (t : Destination) (d : Date) : WasteShipmentRule :=
  if !inScope s then .generalRules
  else if d.toDays < wasteShipment2024Date.toDays then
    if appl.toDays ≤ d.toDays then .excludedShipRecycling
    else if authorisedArt26 && decide (listPublished.toDays ≤ d.toDays) then
      .excludedShipRecycling
    else .generalRules
  else if t.hazardousExport && !t.forDisposal then .limitedProvisions
  else if t.isWaste && t.inMemberStateJurisdiction && t.forDisposal then .generalRules
  else .excludedShipRecycling

/-- Art. 27: a ship outside the scope of this Regulation stays under the general waste shipment
    rules. -/
theorem outOfScope_generalRules (appl lp : Date) (s : Ship) (a : Bool) (t : Destination)
    (d : Date) (h : inScope s = false) : wasteShipmentRule appl lp s a t d = .generalRules := by
  simp [wasteShipmentRule, h]

end EuLaw.Environment.ShipRecycling
