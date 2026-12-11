import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Transport.RailwayArea
import EuLawLean.Competition.MergerThresholds

/-!
# Directive (EU) 2016/797: interoperability of the rail system within the Union (recast)

Source: Directive (EU) 2016/797 of the European Parliament and of the Council of 11 May 2016 on
the interoperability of the rail system within the European Union (recast), OJ L 138,
26.5.2016, p. 44, ELI <http://data.europa.eu/eli/dir/2016/797/oj>, CELEX 32016L0797.

Version used: the consolidated text 02016L0797-20260802, retrieved from CELLAR, which includes
Directive (EU) 2020/700 (M1, OJ L 165, 27.5.2020, p. 27: the further extension of the
transposition period to 31 October 2020 in Art. 57(2a), the matching end date in Art. 54(4) and
the repeal date of Directive 2008/57/EC in Art. 58) and Regulation (EU) 2024/1689 (M2, the
Artificial Intelligence Act: Art. 5(12)). CELLAR records no amending act after Regulation
2024/1689, so the consolidated text is complete. No judgment of the Court of Justice is linked
to the Directive by CELLAR; none is cited. Pending proposals were not checked against their
text; none is modelled.

Member States are `Competition.MemberState`. The infrastructure manager and the railway
undertaking are defined by reference to Art. 3 of Directive 2012/34/EU (Art. 2(44), (45)), and
the applicant's role reuses `Transport.RailwayArea.Entity`. Every time limit in months, years
or days is computed with Regulation (EEC, Euratom) No 1182/71 (`Time.Reg1182_71`), with a list
of public holidays as a parameter.

## Checked figures and rules

* Art. 1(3): metros, trams and light rail, functionally separate local networks excluded;
  Art. 1(4): four optional exclusions; Art. 1(5): tram-trains without TSIs (national rules;
  cross-border cooperation by derogation from Art. 21).
* Art. 2: subsystems (point 5, Annex II), mobile subsystem (point 6), upgrading (point 14),
  renewal (point 15), substitution in maintenance (point 17), applicant (point 22, with the
  special meanings for Arts. 15 and 19), area of use (point 32), placing on the market
  (point 35).
* Art. 3 and Annex III, section 1: the six general essential requirements (safety, reliability
  and availability, health, environmental protection, technical compatibility, accessibility).
* Art. 4(1): each subsystem covered by at least one TSI; Art. 4(2): fixed subsystems comply with
  the TSIs and national rules in force at the request for authorisation of placing in service,
  vehicles with those in force at the request for authorisation of placing on the market;
  Art. 4(3)(a) to (i): the nine elements of a TSI; Art. 4(6): open points.
* Art. 5(9): social partners' opinion within three months; Art. 5(11): implementing acts with
  all elements of Art. 4(3); Art. 5(6): same dates of application for subsystems to be placed in
  service simultaneously.
* Art. 7(1)(a) to (e): five cases of non-application of TSIs; Art. 7(2): list of advanced
  projects within one year of the entry into force of each TSI; Art. 7(3): communication of the
  decision in cases (a) and (b); Art. 7(4): request with a file in cases (a), (c), (d), (e);
  decision on completeness and coherence for (e), implementing acts for (c) and (d); Art. 7(6):
  alternative provisions pending the decision; Art. 7(7): decision within four months of the
  complete file, otherwise deemed accepted.
* Arts. 8 to 10: interoperability constituents: Art. 9(2) certificates of conformity and of
  suitability for use where the TSI requires them, Art. 9(3) dated and signed, Art. 9(5) spare
  parts, Art. 10(3) other Union acts, Art. 10(4) obligations shifting to whoever places on the
  market, assembles or manufactures for own use. Art. 11(1) three causes, Art. 11(2) Agency
  consultation within 20 days of the mandate, Art. 11(3) measures for inadequate European
  specifications.
* Art. 13(1): presumption from the declarations of verification; Art. 13(2)(a) to (f): the six
  cases in which national rules apply; Art. 14(1)(a): rules not notified by 15 June 2016 to be
  notified by 16 December 2016; Art. 14(4): new national rules only in two cases; Art. 14(7):
  immediate application only for urgent preventive measures; Art. 14(11), (13): non-notified
  rules do not apply, except strictly local rules mentioned in the register of infrastructure.
* Art. 15(1), (2): EC declaration of verification against TSIs and, where national rules apply,
  verification by a designated body (Art. 15(8)); Art. 16(3): two causes of non-compliance.
  Art. 17: presumption of conformity with harmonised standards published in the OJ.
* Art. 18(1), (2): fixed installations (trackside control-command and signalling, energy,
  infrastructure) authorised by the national safety authority; Art. 18(4)(a) to (d): the file,
  with the Agency's positive decision for ETCS or GSM-R trackside equipment; Art. 18(5): one
  month for completeness, four months of all relevant information for the decision; Art. 18(6):
  four criteria for a new authorisation after renewal or upgrading; Art. 18(7): review request
  within one month, confirmation or reversal within two months.
* Art. 19(4): ERTMS trackside approval: one month for completeness, two months for the decision;
  Art. 19(5): review within one month, decision within two months.
* Art. 20: mobile subsystems placed on the market by the applicant with the declaration of
  verification.
* Art. 21(1): the Agency (paragraphs 5 to 7) or, for an area of use in one Member State and at
  the applicant's request, the national safety authority (paragraph 8); Art. 21(2), (3): area of
  use and the file, points (a) to (d); Art. 21(3) and (5): tests within three months; Art. 21(4),
  (6): one month for completeness, four months of all relevant information for the decision;
  Art. 21(7): one month to agree, one month for the Board of Appeal, area of use excluding the
  negatively assessed parts where the Board sides with the authority; Art. 21(10): contents of
  the authorisation; Art. 21(11): review within one month, decision within two months;
  Art. 21(12): three triggers for a new authorisation; Art. 21(13): extension of the area of use;
  Art. 21(16), (17): vehicles outside the Article.
* Art. 22: registration after authorisation and before first use, in a Member State of the area
  of use. Art. 23(1): three checks by the railway undertaking.
* Art. 24(2): type authorisation issued together with the vehicle authorisation, same area of
  use; Art. 24(3): renewal checks only the changed rules; Art. 24(5): conformity to type under
  the TSI procedures or modules B+D, B+F, H1 of Decision 768/2008/EC. Art. 25: conformity to an
  authorised type gives an authorisation without further checks; type renewal leaves vehicle
  authorisations already issued unaffected.
* Art. 26(4): revocation review within one month, suspended pending review, confirmation or
  reversal within one month; Art. 26(5): national appeal within two months; Art. 26(8): effects
  of revocation; Art. 26(9): exclusion of part of the area of use.
* Art. 46(1), (3): one EVN per vehicle on registration. Art. 47(3): six minimum elements of the
  vehicle register; Art. 47(5): specifications by 16 June 2018, European Vehicle Register
  operational by 16 June 2021. Art. 48(3): three minimum elements of the register of
  authorised vehicle types. Art. 49(1), (2): register of infrastructure, compatibility check of
  the vehicle's parameters against the network's.
* Art. 50(2): delegation for five years from 15 June 2016, report nine months and opposition
  three months before the end; Art. 50(6): objection within two months, extendable by two.
  Art. 51(3): examination procedure, no opinion means no adoption.
* Art. 54(1), (4): vehicles authorised between 15 June 2016 and 16 June 2019 under Chapter V of
  Directive 2008/57/EC; national safety authorities of Member States that notified under
  Art. 57(2) until 16 June 2020, under Art. 57(2a) until 31 October 2020; Art. 54(2), (3):
  earlier authorisations stay valid, new networks need an Art. 21 authorisation.
* Art. 55(2) to (4): ERTMS trackside projects: Directive 2008/57/EC for placing in service
  between 15 June 2016 and 16 June 2019; no Agency pre-authorisation for tendering or contracting
  completed before 16 June 2019, nor until 16 June 2031 for options in contracts signed before
  15 June 2016.
* Art. 57(1): transposition by 16 June 2019; Art. 57(2): extension by one year, notified by
  16 December 2018; Art. 57(2a): further extension to 31 October 2020, notified by 29 May 2020;
  Art. 57(5): Cyprus and Malta exempt while they have no rail system, two years from an
  application to build a line. Art. 58: Directive 2008/57/EC repealed with effect from
  31 October 2020. Art. 59: entry into force on the twentieth day after publication (26 May
  2016), that is 15 June 2016.

## Assumptions

* "Until" and "between ... and" dates in Arts. 54(1), 54(4) and 55(4) are read as exclusive end
  dates: the new regime applies on the end date itself. This matches Art. 54(4) ("at the latest
  from 16 June 2019"), Art. 57(2a) ("shall apply from that date") and Art. 58 (repeal "with
  effect from 31 October 2020").
* Art. 54(1) and (4) are applied per Member State: the date tested is the date of the
  authorisation, and the track of the Member State is derived from its notifications under
  Art. 57(2) and (2a), each made by its deadline.
* Art. 7(7): a Commission decision taken after the four months does not displace the deemed
  acceptance.
* Art. 2(14), (15): works that are major, improve the overall performance but leave an existing
  technical file unchanged are neither upgrading nor renewal (`Works.otherMajor`).
* Art. 14(11), (13): a strictly local rule not notified but mentioned in the register of
  infrastructure is treated as handled "in accordance with this Article" and so applies.
* Art. 21(7): where the Agency's final decision is taken without referral to the Board of
  Appeal, or the Board sides with the Agency, the requested area of use is kept; the Agency's
  final decision may still be negative (not modelled).
* Art. 50(2): "five years from 15 June 2016" ends on 15 June 2021 (`addMonths 60`).
* The time limits are computed under Regulation 1182/71, including its extension to the next
  working day; the Directive itself does not say so for limits applied by national authorities.

Not modelled: Arts. 5(1) to (8) and (10) (drafting procedure), Art. 6 (deficiencies), Art. 12
(free movement, only cited), Arts. 27 to 45 (conformity assessment bodies), Art. 53 (reports),
Art. 56, Annexes III (detailed requirements), IV (verification procedure), V and VI.
-/

namespace EuLaw.Transport.RailInteroperability

open EuLaw.Time
open EuLaw.Time.Reg1182_71
open EuLaw.Competition (MemberState)

/-! ## Time limits (Regulation 1182/71) -/

/-- Helper for Arts. 5, 7, 18, 19, 21 and 26: the day on which a period of `n` months running
    from `d` expires, under Regulation 1182/71. -/
def monthsEnd (hol : List Date) (d : Date) (n : Nat) : Date := periodEndDate hol d (.months n)

/-- Helper for Arts. 7(2) and 57(5): the day on which a period of `n` years from `d` expires. -/
def yearsEnd (hol : List Date) (d : Date) (n : Nat) : Date := periodEndDate hol d (.years n)

/-- Helper for Art. 11(2): the day on which a period of `n` days from `d` expires. -/
def daysEnd (hol : List Date) (d : Date) (n : Nat) : Date := periodEndDate hol d (.days n)

/-- Helper for Arts. 18, 19 and 21: `monthsEnd` as a day number. -/
theorem monthsEnd_toDays (hol : List Date) (d : Date) (n : Nat) :
    (monthsEnd hol d n).toDays = periodEnd hol d (.months n) :=
  (Date.ofDays_spec _).2

/-- Helper for Arts. 18, 19 and 21: adding more months never gives an earlier date. -/
theorem addMonths_le_of_le {d : Date} (hd : d.Valid) {m n : Nat} (h : m ≤ n) :
    d.addMonths m ≤ d.addMonths n := by
  apply Date.toDays_le_of_key_le (Date.addMonths_valid hd m) (Date.addMonths_valid hd n)
  have h1 := daysInMonth_le ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1)
  have h2 := Nat.min_le_right d.day (daysInMonth ((d.year * 12 + (d.month - 1) + m) / 12)
    ((d.year * 12 + (d.month - 1) + m) % 12 + 1))
  simp only [Date.addMonths, Date.key]
  rcases Nat.lt_or_ge m n with hlt | hge
  · omega
  · have e : m = n := by omega
    subst e
    omega

/-- Helper for Arts. 18, 19 and 21: a later starting day never gives an earlier expiry. -/
theorem monthsEnd_mono {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (hol : List Date) (n : Nat) : monthsEnd hol a n ≤ monthsEnd hol b n := by
  show (monthsEnd hol a n).toDays ≤ (monthsEnd hol b n).toDays
  rw [monthsEnd_toDays, monthsEnd_toDays]
  exact periodEnd_mono ha hb h hol _

/-- Helper for Arts. 18, 19 and 21: a longer period from the same day ends no earlier. -/
theorem monthsEnd_le_of_le (hol : List Date) {d : Date} (hv : d.Valid) {m n : Nat}
    (hm : 1 ≤ m) (h : m ≤ n) : monthsEnd hol d m ≤ monthsEnd hol d n := by
  show (monthsEnd hol d m).toDays ≤ (monthsEnd hol d n).toDays
  rw [monthsEnd_toDays, monthsEnd_toDays]
  have hl : (d.addMonths m).toDays ≤ (d.addMonths n).toDays := addMonths_le_of_le hv h
  have hw := nextWorkingDay_mono hol hl
  have e1 : (Period.months m).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  have e2 : (Period.months n).twoDaysOrMore = true := by
    simp [Period.twoDaysOrMore]; omega
  unfold periodEnd
  simp only [e1, e2, ↓reduceIte]
  simp only [Period.lastDay]
  omega

/-! ## Arts. 57 to 59: dates -/

/-- Art. 59: publication in OJ L 138 of 26 May 2016. -/
def published : Date := ⟨2016, 5, 26⟩

/-- Art. 59: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date :=
  EuLaw.Institutions.OfficialJournal.entryIntoForce published (some .twentiethDay)

/-- Art. 59: that is 15 June 2016, the date used in Arts. 50(2), 54(1) and 55(2). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 6, 15⟩ := by decide

/-- Art. 57(2): Member States extending the transposition period notify by 16 December 2018. -/
def extensionNotice : Date := ⟨2018, 12, 16⟩

/-- Art. 57(2a): Member States further extending it notify by 29 May 2020. -/
def furtherExtensionNotice : Date := ⟨2020, 5, 29⟩

/-- Art. 57(1), (2), (2a): the three transposition tracks of a Member State. -/
inductive Track where
  /-- Art. 57(1): transposition by 16 June 2019. -/
  | standard
  /-- Art. 57(2): extension by one year. -/
  | extended
  /-- Art. 57(2a): further extension until 31 October 2020. -/
  | furtherExtended
  deriving DecidableEq, Repr

/-- Art. 57(1), (2), (2a): the transposition deadline of each track; Art. 54(4): the same dates
    end the competence of national safety authorities under Directive 2008/57/EC. -/
def Track.deadline : Track → Date
  | .standard => ⟨2019, 6, 16⟩
  | .extended => ⟨2020, 6, 16⟩
  | .furtherExtended => ⟨2020, 10, 31⟩

/-- Art. 57(2), (2a): the track of a Member State from the dates of its notifications (if any);
    a further extension requires a timely first extension. -/
def track (notice57_2 notice57_2a : Option Date) : Track :=
  match notice57_2 with
  | none => .standard
  | some d =>
    if d ≤ extensionNotice then
      match notice57_2a with
      | some e => if e ≤ furtherExtensionNotice then .furtherExtended else .extended
      | none => .extended
    else .standard

/-- Art. 58: Directive 2008/57/EC is repealed with effect from 31 October 2020. -/
def repealOf2008_57 : Date := ⟨2020, 10, 31⟩

/-- Art. 57(2), (2a): extending never brings the deadline forward, and no deadline runs past the
    repeal of Directive 2008/57/EC (Art. 58). -/
theorem deadlines_ordered :
    Track.standard.deadline ≤ Track.extended.deadline ∧
    Track.extended.deadline ≤ Track.furtherExtended.deadline ∧
    Track.furtherExtended.deadline = repealOf2008_57 := by decide

/-- Art. 57(2a): a late first notification cannot be rescued by a further extension. -/
theorem late_first_notice_standard (d : Date) (h : ¬ d ≤ extensionNotice) (e : Option Date) :
    track (some d) e = .standard := by
  simp [track, h]

/-- Art. 57(2): the extension notice falls before the original deadline of 16 June 2019. -/
theorem extensionNotice_before_deadline : extensionNotice < Track.standard.deadline := by decide

/-! ## Art. 54: transitional regime for vehicle authorisations -/

/-- Art. 54(1), (4): the legal regime of a vehicle authorisation. -/
inductive VehicleRegime where
  /-- Art. 54(1), (4): Chapter V of Directive 2008/57/EC, national safety authority. -/
  | dir2008_57
  /-- Art. 21: this Directive (Agency, or national safety authority under Art. 21(8)). -/
  | dir2016_797
  deriving DecidableEq, Repr

/-- Art. 54(1), (4): the regime of an authorisation issued on `d` for an area of use in a Member
    State on track `t` (exclusive end dates, see Assumptions). -/
def vehicleRegime (t : Track) (d : Date) : VehicleRegime :=
  if d < t.deadline then .dir2008_57 else .dir2016_797

/-- Art. 54(4): from 31 October 2020 every authorisation falls under this Directive. -/
theorem regime_after_repeal (t : Track) (d : Date) (h : repealOf2008_57 ≤ d) :
    vehicleRegime t d = .dir2016_797 := by
  have hd : t.deadline.toDays ≤ repealOf2008_57.toDays := by cases t <;> decide
  have h' : repealOf2008_57.toDays ≤ d.toDays := h
  have : ¬ (d < t.deadline) := fun hh => by
    have hh' : d.toDays < t.deadline.toDays := hh
    omega
  simp [vehicleRegime, this]

/-- Art. 54(4): once this Directive governs, it keeps governing later authorisations. -/
theorem regime_stays_new (t : Track) {a b : Date} (h : a ≤ b)
    (ha : vehicleRegime t a = .dir2016_797) : vehicleRegime t b = .dir2016_797 := by
  have hab : a.toDays ≤ b.toDays := h
  have hna : ¬ (a < t.deadline) := by
    intro hh
    simp [vehicleRegime, hh] at ha
  have hna' : ¬ (a.toDays < t.deadline.toDays) := hna
  have : ¬ (b < t.deadline) := fun hh => by
    have hh' : b.toDays < t.deadline.toDays := hh
    omega
  simp [vehicleRegime, this]

/-- Art. 54(2), (3): an authorisation granted before 15 June 2016 (or under Art. 54(1)) still
    covers its own networks; any other network needs an Art. 21 authorisation. -/
def needsArt21ForExtension (authorisedArea : List MemberState) (m : MemberState) : Bool :=
  !(authorisedArea.contains m)

/-! ## Art. 1: scope -/

/-- Art. 1(3) and Art. 2(18): kinds of rail systems and vehicles. -/
inductive SystemKind where
  /-- Art. 1(3)(a): metros. -/
  | metro
  /-- Art. 1(3)(b): trams and light rail vehicles, and infrastructure used only by them. -/
  | tramOrLightRail
  /-- Art. 1(3)(c): a network functionally separate from the Union rail system, only for local,
      urban or suburban passenger services, and undertakings operating solely on it. -/
  | separateLocalNetwork
  /-- Art. 2(18): a tram-train operating in the Union rail system. -/
  | tramTrain
  /-- Annex I: the Union rail system (heavy rail). -/
  | heavyRail
  deriving DecidableEq, Repr

/-- Art. 1(3): the systems to which the Directive does not apply. -/
def SystemKind.excluded : SystemKind → Bool
  | .metro | .tramOrLightRail | .separateLocalNetwork => true
  | .tramTrain | .heavyRail => false

/-- Art. 1(4): the optional exclusions from the national implementing measures. -/
inductive OptionalExclusion where
  /-- Art. 1(4)(a): privately owned infrastructure and sidings for own freight or non-commercial
      passenger transport, and vehicles used only on it. -/
  | privateInfrastructure
  /-- Art. 1(4)(b): strictly local, historical or touristic use. -/
  | localHistoricalTouristic
  /-- Art. 1(4)(c): light rail infrastructure occasionally used by heavy rail vehicles. -/
  | lightRailOccasionalHeavy
  /-- Art. 1(4)(d): light rail vehicles with heavy rail components for short transits. -/
  | lightRailVehicleHeavyComponents
  deriving DecidableEq, Repr

/-- Art. 1(3), (4): within the measures implementing the Directive, given the kind, the optional
    exclusion that may apply, and whether the Member State uses it. -/
def inScope (k : SystemKind) (opt : Option OptionalExclusion) (msExcludes : Bool) : Bool :=
  !k.excluded && !(opt.isSome && msExcludes)

/-- Art. 1(4): an optional exclusion bites only if the Member State uses it. -/
theorem optional_needs_choice (k : SystemKind) (o : OptionalExclusion) :
    inScope k (some o) false = inScope k none false := by
  simp [inScope]

/-- Art. 1(5): the authorisation route of a tram-train. -/
inductive TramTrainRoute where
  /-- Outside the Directive under Art. 1(3) or (4) (last subparagraph of Art. 1(5)). -/
  | outOfScope
  /-- A TSI applies: the ordinary procedure of Art. 21. -/
  | art21
  /-- Art. 1(5)(a), (b): national rules and national authorisation procedure. -/
  | nationalRules
  /-- Art. 1(5)(c): cross-border operation, cooperation of the competent authorities. -/
  | crossBorderCooperation
  deriving DecidableEq, Repr

/-- Art. 1(5): route for a tram-train, given scope, whether a TSI applies and cross-border
    operation. -/
def tramTrainRoute (inScope tsiApplies crossBorder : Bool) : TramTrainRoute :=
  if !inScope then .outOfScope
  else if tsiApplies then .art21
  else if crossBorder then .crossBorderCooperation
  else .nationalRules

/-! ## Art. 2 and Annex II: subsystems, works, applicant -/

/-- Art. 2(5) and Annex II, point 1: the eight subsystems. -/
inductive Subsystem where
  /-- Annex II, 2.1. -/
  | infrastructure
  /-- Annex II, 2.2. -/
  | energy
  /-- Annex II, 2.3. -/
  | tracksideCCS
  /-- Annex II, 2.4. -/
  | onboardCCS
  /-- Annex II, 2.7. -/
  | rollingStock
  /-- Annex II, 2.5. -/
  | operation
  /-- Annex II, 2.8. -/
  | maintenance
  /-- Annex II, 2.6. -/
  | telematics
  deriving DecidableEq, Repr

/-- Annex II, point 1: all subsystems. -/
def Subsystem.all : List Subsystem :=
  [.infrastructure, .energy, .tracksideCCS, .onboardCCS, .rollingStock, .operation,
   .maintenance, .telematics]

/-- Annex II, point 1(a): structural areas. -/
def Subsystem.isStructural : Subsystem → Bool
  | .infrastructure | .energy | .tracksideCCS | .onboardCCS | .rollingStock => true
  | _ => false

/-- Art. 18(1): fixed installations (trackside control-command and signalling, energy,
    infrastructure). -/
def Subsystem.isFixed : Subsystem → Bool
  | .infrastructure | .energy | .tracksideCCS => true
  | _ => false

/-- Art. 2(6): mobile subsystems (rolling stock, on-board control-command and signalling). -/
def Subsystem.isMobile : Subsystem → Bool
  | .rollingStock | .onboardCCS => true
  | _ => false

/-- Annex II, Arts. 2(6) and 18(1): the structural subsystems are exactly the fixed and the
    mobile ones. -/
theorem structural_iff (s : Subsystem) : s.isStructural = (s.isFixed || s.isMobile) := by
  cases s <;> rfl

/-- Arts. 2(6) and 18(1): no subsystem is both fixed and mobile. -/
theorem not_fixed_and_mobile (s : Subsystem) : !(s.isFixed && s.isMobile) = true := by
  cases s <;> rfl

/-- Arts. 18, 20 and 21: how a subsystem reaches service. -/
inductive Route where
  /-- Art. 18: authorisation for placing in service by the national safety authority. -/
  | fixedInstallationAuthorisation
  /-- Arts. 20 and 21: placing on the market with the declaration of verification, then vehicle
      authorisation. -/
  | vehicleAuthorisation
  /-- Functional subsystems: no authorisation under Chapter V. -/
  | noAuthorisation
  deriving DecidableEq, Repr

/-- Arts. 18, 20 and 21: the route of each subsystem. -/
def Subsystem.route (s : Subsystem) : Route :=
  if s.isFixed then .fixedInstallationAuthorisation
  else if s.isMobile then .vehicleAuthorisation
  else .noAuthorisation

/-- Arts. 18 and 21: only structural subsystems need an authorisation. -/
theorem route_needs_structural (s : Subsystem) (h : s.route ≠ .noAuthorisation) :
    s.isStructural = true := by
  cases s <;> simp_all [Subsystem.route, Subsystem.isFixed, Subsystem.isMobile,
    Subsystem.isStructural]

/-- Art. 2(14), (15), (17): classification of works on a subsystem. -/
inductive Works where
  /-- Art. 2(14): upgrading. -/
  | upgrading
  /-- Art. 2(15): renewal. -/
  | renewal
  /-- Art. 2(17): substitution in the framework of maintenance. -/
  | maintenanceSubstitution
  /-- Works that are not major. -/
  | minor
  /-- Major works improving performance without changing an existing technical file. -/
  | otherMajor
  deriving DecidableEq, Repr

/-- Art. 2(14), (15), (17): classify works. `techFileChange` is `none` if there is no
    technical file accompanying an EC declaration of verification. -/
def classifyWorks (identicalReplacement major improvesPerformance : Bool)
    (techFileChange : Option Bool) : Works :=
  if identicalReplacement then .maintenanceSubstitution
  else if !major then .minor
  else if !improvesPerformance then .renewal
  else if techFileChange.getD true then .upgrading
  else .otherMajor

/-- Art. 2(22): the applicant for an authorisation. -/
inductive Applicant where
  /-- A railway undertaking, an infrastructure manager or another entity (Directive 2012/34). -/
  | entity (e : RailwayArea.Entity)
  /-- A manufacturer. -/
  | manufacturer
  /-- An owner. -/
  | owner
  /-- A keeper. -/
  | keeper
  /-- A contracting entity (Art. 2(20)). -/
  | contractingEntity
  /-- An authorised representative (Art. 2(37)). -/
  | authorisedRepresentative
  deriving DecidableEq, Repr

/-- Art. 2(22): for Art. 15 the applicant is a contracting entity, a manufacturer or its
    authorised representative. -/
def Applicant.mayApplyArt15 : Applicant → Bool
  | .contractingEntity | .manufacturer | .authorisedRepresentative => true
  | _ => false

/-! ## Art. 3 and Annex III: essential requirements -/

/-- Art. 3 and Annex III, section 1: the general essential requirements. -/
inductive EssentialRequirement where
  /-- Annex III, 1.1. -/
  | safety
  /-- Annex III, 1.2. -/
  | reliabilityAvailability
  /-- Annex III, 1.3. -/
  | health
  /-- Annex III, 1.4. -/
  | environmentalProtection
  /-- Annex III, 1.5. -/
  | technicalCompatibility
  /-- Annex III, 1.6. -/
  | accessibility
  deriving DecidableEq, Repr

/-- Annex III, section 1: all six. -/
def EssentialRequirement.all : List EssentialRequirement :=
  [.safety, .reliabilityAvailability, .health, .environmentalProtection,
   .technicalCompatibility, .accessibility]

/-- Art. 3(1): the system, subsystems and constituents meet the relevant essential
    requirements (`relevant r = false` for those not relevant). -/
def meetsEssentialRequirements (relevant met : EssentialRequirement → Bool) : Bool :=
  EssentialRequirement.all.all (fun r => !relevant r || met r)

/-- Arts. 13(1) and 17: a structural subsystem is considered to meet the essential requirements
    if covered by the relevant declarations of verification, or conformity with published
    harmonised standards covering them. -/
def presumedCompliant (declarationsOfVerification harmonisedStandardsPublished : Bool) : Bool :=
  declarationsOfVerification || harmonisedStandardsPublished

/-! ## Arts. 4 and 5: TSIs -/

/-- Art. 4(3)(a) to (i): the elements of a TSI. -/
structure TSIContent where
  /-- (a) intended scope. -/
  scope : Bool
  /-- (b) essential requirements for each subsystem and interfaces. -/
  essentialRequirements : Bool
  /-- (c) functional and technical specifications. -/
  specifications : Bool
  /-- (d) interoperability constituents and interfaces covered by European specifications. -/
  constituents : Bool
  /-- (e) conformity assessment procedures, based on Decision 2010/713/EU modules. -/
  procedures : Bool
  /-- (f) implementation strategy. -/
  strategy : Bool
  /-- (g) professional qualifications, health and safety of staff. -/
  staff : Bool
  /-- (h) provisions for existing subsystems and vehicles. -/
  existing : Bool
  /-- (i) parameters checked by the railway undertaking before first use. -/
  routeCompatibility : Bool
  deriving DecidableEq, Repr

/-- Art. 5(11): a TSI adopted by implementing act includes all elements of Art. 4(3). -/
def TSIContent.complete (c : TSIContent) : Bool :=
  c.scope && c.essentialRequirements && c.specifications && c.constituents && c.procedures &&
    c.strategy && c.staff && c.existing && c.routeCompatibility

/-- Art. 4(2): a TSI or national rule, with its entry into force and possible repeal. -/
structure Rule where
  /-- Date from which the rule is in force. -/
  inForce : Date
  /-- Date from which it no longer applies, if any. -/
  repealed : Option Date
  deriving DecidableEq, Repr

/-- Art. 4(2): fixed subsystems and vehicles comply with the TSIs and national rules in force
    at the time of the request for authorisation. -/
def Rule.appliesToRequest (r : Rule) (request : Date) : Bool :=
  decide (r.inForce ≤ request) &&
    (match r.repealed with
     | some e => decide (request < e)
     | none => true)

/-- Art. 4(2): a rule entering into force after the request does not bind the applicant. -/
theorem later_rule_not_applicable (r : Rule) (request : Date) (h : request < r.inForce) :
    r.appliesToRequest request = false := by
  have h' : request.toDays < r.inForce.toDays := h
  have : ¬ (r.inForce ≤ request) := fun hh => by
    have hh' : r.inForce.toDays ≤ request.toDays := hh
    omega
  simp [Rule.appliesToRequest, this]

/-- Art. 4(6) and Art. 13(2)(a): an open point is filled by national rules. -/
def openPointGovernedByNationalRules (openPoint : Bool) : Bool := openPoint

/-- Art. 5(9): the social partners give their opinion within three months of consultation. -/
def socialPartnersDeadline (hol : List Date) (consulted : Date) : Date :=
  monthsEnd hol consulted 3

/-- Art. 5(6): subsystems placed in service simultaneously for technical compatibility have TSIs
    with the same date of application. -/
def sameApplicationDates (dates : List Date) : Bool :=
  match dates with
  | [] => true
  | d :: rest => rest.all (· == d)

/-! ## Art. 7: non-application of TSIs -/

/-- Art. 7(1)(a) to (e): the cases in which a Member State may allow non-application. -/
inductive Ground where
  /-- (a) project at an advanced stage of development or under contract. -/
  | advancedStage
  /-- (b) rapid restoration after an accident or natural disaster. -/
  | restoration
  /-- (c) economic viability or compatibility of the rail system. -/
  | economicViability
  /-- (d) vehicles to or from third countries with a different track gauge. -/
  | thirdCountryGauge
  /-- (e) network separated or isolated by the sea or geography. -/
  | isolatedNetwork
  deriving DecidableEq, Repr

/-- Art. 7(3): cases in which the Member State communicates its decision to the Commission. -/
def Ground.communicatesDecision : Ground → Bool
  | .advancedStage | .restoration => true
  | _ => false

/-- Art. 7(4): cases in which the Member State submits a request with a justifying file. -/
def Ground.requiresRequest : Ground → Bool
  | .restoration => false
  | _ => true

/-- Art. 7(4): the form of the Commission's decision. -/
inductive CommissionAct where
  /-- No Commission decision (case (b)). -/
  | none
  /-- Decision on the completeness and coherence of the file (case (e)). -/
  | completenessDecision
  /-- Implementing act under the examination procedure, Art. 51(3) (cases (c) and (d)). -/
  | implementingAct
  /-- A decision under Art. 7(7), form unspecified (case (a)). -/
  | decision
  deriving DecidableEq, Repr

/-- Art. 7(4): the form of the Commission's decision in each case. -/
def Ground.commissionAct : Ground → CommissionAct
  | .advancedStage => .decision
  | .restoration => .none
  | .economicViability | .thirdCountryGauge => .implementingAct
  | .isolatedNetwork => .completenessDecision

/-- Art. 7(1)(b): only the restoration case is limited in time (until the network is restored). -/
def Ground.limitedToRestoration (g : Ground) : Bool := g == .restoration

/-- Art. 7(2): list of advanced projects within one year of the entry into force of each TSI. -/
def advancedProjectsListDeadline (hol : List Date) (tsiInForce : Date) : Date :=
  yearsEnd hol tsiInForce 1

/-- Art. 7(7): the Commission decides within four months of the request with the complete
    file. -/
def art7DecisionDeadline (hol : List Date) (completeFile : Date) : Date :=
  monthsEnd hol completeFile 4

/-- Art. 7(6), (7): state of a non-application. -/
inductive Art7Status where
  /-- Art. 7(3): communication only, no request (case (b)). -/
  | communicationOnly
  /-- Art. 7(6): pending; the alternative provisions may apply. -/
  | pending
  /-- Accepted by the Commission. -/
  | accepted
  /-- Rejected by the Commission. -/
  | rejected
  /-- Art. 7(7): deemed accepted, no decision within four months. -/
  | deemedAccepted
  deriving DecidableEq, Repr

/-- Art. 7(6), (7): status on `asOf`, given the decision (date and outcome) if any. -/
def art7Status (hol : List Date) (g : Ground) (completeFile : Date)
    (decision : Option (Date × Bool)) (asOf : Date) : Art7Status :=
  if !g.requiresRequest then .communicationOnly
  else
    let dl := art7DecisionDeadline hol completeFile
    match decision with
    | some (d, ok) =>
      if decide (d ≤ dl) && decide (d ≤ asOf) then (if ok then .accepted else .rejected)
      else if dl < asOf then .deemedAccepted else .pending
    | none => if dl < asOf then .deemedAccepted else .pending

/-- Art. 7(6): the alternative provisions may be applied while the request is pending. -/
def alternativeProvisionsMayApply (s : Art7Status) : Bool :=
  s == .pending || s == .accepted || s == .deemedAccepted || s == .communicationOnly

/-- Art. 7(7): silence for four months is acceptance. -/
theorem silence_is_acceptance (hol : List Date) (g : Ground) (h : g.requiresRequest = true)
    (f asOf : Date) (hl : art7DecisionDeadline hol f < asOf) :
    art7Status hol g f none asOf = .deemedAccepted := by
  simp [art7Status, h, hl]

/-- Art. 7(7): a timely rejection stands. -/
theorem timely_rejection (hol : List Date) (g : Ground) (h : g.requiresRequest = true)
    (f d asOf : Date) (h1 : d ≤ art7DecisionDeadline hol f) (h2 : d ≤ asOf) :
    art7Status hol g f (some (d, false)) asOf = .rejected := by
  simp [art7Status, h, h1, h2]

/-- Art. 7(6): the alternative provisions never apply after a rejection. -/
theorem rejected_no_alternative : alternativeProvisionsMayApply .rejected = false := by decide

/-! ## Arts. 8 to 11: interoperability constituents -/

/-- Arts. 9 and 10: an EC declaration of conformity or suitability for use. -/
structure ICDeclaration where
  /-- Art. 9(3): dated. -/
  dated : Bool
  /-- Art. 9(3): signed by the manufacturer or its authorised representative. -/
  signed : Bool
  /-- Art. 9(2)(a): the TSI requires a certificate of conformity. -/
  needsConformityCert : Bool
  /-- Art. 9(2)(a): it is attached. -/
  conformityCert : Bool
  /-- Art. 9(2)(b): the TSI requires a certificate of suitability for use. -/
  needsSuitabilityCert : Bool
  /-- Art. 9(2)(b): it is attached. -/
  suitabilityCert : Bool
  /-- Art. 10(3): the constituent is subject to other Union acts. -/
  otherActs : Bool
  /-- Art. 10(3): the declaration states compliance with them. -/
  otherActsStated : Bool
  deriving DecidableEq, Repr

/-- Arts. 9(2), 9(3) and 10(3): the declaration is properly drawn up (Art. 10(5): otherwise the
    constituent is not placed on the market). -/
def ICDeclaration.proper (d : ICDeclaration) : Bool :=
  d.dated && d.signed && (!d.needsConformityCert || d.conformityCert) &&
    (!d.needsSuitabilityCert || d.suitabilityCert) && (!d.otherActs || d.otherActsStated)

/-- Art. 10(4): actors in relation to a constituent. -/
inductive ICActor where
  /-- The manufacturer. -/
  | manufacturer
  /-- Its authorised representative. -/
  | authorisedRepresentative
  /-- Any person placing the constituent on the market. -/
  | placer
  /-- A person assembling constituents of diverse origins. -/
  | assembler
  /-- A person manufacturing constituents for own use. -/
  | ownUse
  deriving DecidableEq, Repr

/-- Art. 10(1), (3), (4): who bears the declaration obligations, given whether the manufacturer
    or its representative has met them. -/
def bearsDeclarationDuty (manufacturerComplied : Bool) : ICActor → Bool
  | .manufacturer | .authorisedRepresentative => true
  | .placer => !manufacturerComplied
  | .assembler | .ownUse => true

/-- Art. 9(1), (5): Art. 9(1) applies to a constituent unless it is a spare part for a subsystem
    already in service when the TSI entered into force. -/
def art9_1Applies (sparePart : Bool) (subsystemInService tsiInForce : Date) : Bool :=
  !(sparePart && decide (subsystemInService ≤ tsiInForce))

/-- Art. 11(1)(a) to (c): causes of non-conformity of a constituent. -/
inductive ICCause where
  /-- (a) failure to meet the essential requirements. -/
  | essentialRequirements
  /-- (b) incorrect application of European specifications. -/
  | incorrectApplication
  /-- (c) inadequacy of European specifications. -/
  | inadequateSpecifications
  deriving DecidableEq, Repr

/-- Art. 11(3): the specification measures (withdrawal, restriction of a harmonised standard,
    TSI review) apply only to inadequate European specifications. -/
def ICCause.triggersSpecificationMeasures (c : ICCause) : Bool := c == .inadequateSpecifications

/-- Art. 11(2): the Agency starts the consultation within 20 days of the mandate. -/
def art11ConsultationDeadline (hol : List Date) (mandate : Date) : Date := daysEnd hol mandate 20

/-- Art. 16(3): causes of non-compliance of a subsystem and the consequence. -/
inductive SubsystemCause where
  /-- (a) non-compliance with essential requirements or a TSI, or incorrect application. -/
  | nonCompliance
  /-- (b) inadequacy of a TSI: amendment under Art. 6. -/
  | inadequateTSI
  deriving DecidableEq, Repr

/-- Art. 16(3): the TSI amendment procedure of Art. 6 applies only to inadequacy of a TSI. -/
def SubsystemCause.amendsTSI (c : SubsystemCause) : Bool := c == .inadequateTSI

/-! ## Arts. 13 and 14: national rules -/

/-- Art. 13(2)(a) to (f): cases in which national rules apply. -/
inductive NationalRuleCase where
  /-- (a) TSIs do not (fully) cover an aspect, including open points. -/
  | tsiGap
  /-- (b) non-application notified under Art. 7. -/
  | nonApplication
  /-- (c) a specific case requiring technical rules not in the TSI. -/
  | specificCase
  /-- (d) rules specifying existing systems, for vehicle-network compatibility. -/
  | existingSystem
  /-- (e) networks and vehicles not covered by TSIs. -/
  | notCovered
  /-- (f) urgent temporary preventive measure. -/
  | urgentPreventive
  deriving DecidableEq, Repr

/-- Art. 13(2), 14(11), (13): a national rule. -/
structure NationalRule where
  /-- Art. 13(2): the case in which it applies. -/
  case : NationalRuleCase
  /-- Art. 14(1), (6): notified. -/
  notified : Bool
  /-- Art. 14(11): strictly local rule or restriction. -/
  strictlyLocal : Bool
  /-- Art. 14(11): mentioned in the register of infrastructure. -/
  inRegister : Bool
  deriving DecidableEq, Repr

/-- Art. 14(11), (13): a national rule applies for the purposes of the Directive only if
    notified, or if strictly local and mentioned in the register of infrastructure. -/
def NationalRule.applies (r : NationalRule) : Bool :=
  r.notified || (r.strictlyLocal && r.inRegister)

/-- Art. 14(13): a non-notified rule that is not strictly local does not apply. -/
theorem unnotified_not_applied (r : NationalRule) (h1 : r.notified = false)
    (h2 : r.strictlyLocal = false) : r.applies = false := by
  simp [NationalRule.applies, h1, h2]

/-- Art. 14(1)(a): rules not notified by 15 June 2016. -/
def nationalRulesCutoff : Date := ⟨2016, 6, 15⟩

/-- Art. 14(1)(a): are to be notified by 16 December 2016. -/
def nationalRulesLateNotice : Date := ⟨2016, 12, 16⟩

/-- Art. 14(4): a new national rule may be laid down only where a TSI does not fully meet the
    essential requirements, or as an urgent preventive measure. -/
def mayLayDownNewRule (tsiFallsShort urgent : Bool) : Bool := tsiFallsShort || urgent

/-- Art. 14(5), (7): a new rule may be applied immediately, without prior submission of the
    draft, only as an urgent preventive measure. -/
def mayApplyImmediately (urgent : Bool) : Bool := urgent

/-! ## Arts. 15 and 20: declarations of verification -/

/-- Art. 15(1), (2), (8): the declarations of verification of a subsystem. -/
structure Verification where
  /-- Art. 15(1): EC verification by a notified body against the TSIs. -/
  tsiVerified : Bool
  /-- Art. 15(8): national rules apply to the subsystem. -/
  nationalRulesApply : Bool
  /-- Art. 15(8): verification by a designated body against them. -/
  nationalVerified : Bool
  /-- Art. 15(2): dated and signed by the applicant. -/
  signed : Bool
  /-- Art. 15(4): technical file compiled. -/
  technicalFile : Bool
  deriving DecidableEq, Repr

/-- Art. 15(2), (4), (8): the declarations are complete. -/
def Verification.complete (v : Verification) : Bool :=
  v.tsiVerified && (!v.nationalRulesApply || v.nationalVerified) && v.signed && v.technicalFile

/-- Art. 20: a mobile subsystem may be placed on the market by the applicant only if it meets
    the essential requirements and the declaration of verification has been provided. -/
def mayPlaceMobileSubsystem (meetsER : Bool) (v : Verification) : Bool := meetsER && v.complete

/-! ## Art. 18: fixed installations -/

/-- Art. 18(4)(a) to (d): the file for authorisation of placing in service of fixed
    installations. -/
structure FixedFile where
  /-- (a) declarations of verification. -/
  declarations : Bool
  /-- (b) technical compatibility with the system. -/
  compatibility : Bool
  /-- (c) safe integration (TSIs, national rules, CSMs). -/
  safeIntegration : Bool
  /-- (d) the subsystem involves ETCS or GSM-R trackside equipment. -/
  ertms : Bool
  /-- (d) the Agency's positive decision under Art. 19. -/
  agencyApproval : Bool
  deriving DecidableEq, Repr

/-- Art. 18(4): the file is complete. -/
def FixedFile.complete (f : FixedFile) : Bool :=
  f.declarations && f.compatibility && f.safeIntegration && (!f.ertms || f.agencyApproval)

/-- Arts. 18(5), 18(6), 19(4), 21(6) and 21(8): the authority confirms completeness or asks for
    information within one month of receipt of the request. -/
def completenessDeadline (hol : List Date) (received : Date) : Date := monthsEnd hol received 1

/-- Arts. 18(5), 18(6), 21(4) and 21(6): decision within four months of receipt of all relevant
    information. -/
def decisionDeadline (hol : List Date) (allInfo : Date) : Date := monthsEnd hol allInfo 4

/-- Art. 18(6)(a) to (d): criteria for a new authorisation after renewal or upgrading of fixed
    installations. -/
structure FixedChange where
  /-- (a) the overall safety level may be adversely affected. -/
  safetyAdverse : Bool
  /-- (b) required by the TSIs. -/
  requiredByTSI : Bool
  /-- (c) required by the national implementation plans. -/
  requiredByPlan : Bool
  /-- (d) changes to the parameter values of the authorisation. -/
  parameterChange : Bool
  deriving DecidableEq, Repr

/-- Art. 18(6): a new authorisation is needed if any criterion is met. -/
def FixedChange.needsNewAuthorisation (c : FixedChange) : Bool :=
  c.safetyAdverse || c.requiredByTSI || c.requiredByPlan || c.parameterChange

/-- Arts. 18(7), 19(5) and 21(11): request for review within one month of the negative
    decision. -/
def reviewRequestDeadline (hol : List Date) (negative : Date) : Date := monthsEnd hol negative 1

/-- Arts. 18(7), 19(5) and 21(11): confirmation or reversal within two months of the review
    request. -/
def reviewDecisionDeadline (hol : List Date) (request : Date) : Date := monthsEnd hol request 2

/-- Arts. 18(5) and 21(6): if all information is in on receipt, the completeness check is due no
    later than the decision. -/
theorem completeness_before_decision (hol : List Date) {r i : Date} (hr : r.Valid)
    (hi : i.Valid) (h : r ≤ i) : completenessDeadline hol r ≤ decisionDeadline hol i := by
  have h1 : (monthsEnd hol r 1).toDays ≤ (monthsEnd hol r 4).toDays :=
    monthsEnd_le_of_le hol hr (by decide) (by decide)
  have h2 : (monthsEnd hol r 4).toDays ≤ (monthsEnd hol i 4).toDays :=
    monthsEnd_mono hr hi h hol 4
  show (monthsEnd hol r 1).toDays ≤ (monthsEnd hol i 4).toDays
  omega

/-- Arts. 18(5) and 21(6): later receipt of the information never brings the decision
    deadline forward. -/
theorem decisionDeadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : decisionDeadline hol a ≤ decisionDeadline hol b :=
  monthsEnd_mono ha hb h hol 4

/-! ## Art. 19 and Art. 55: ERTMS trackside approval -/

/-- Art. 19(4): the Agency decides within two months of receipt of all relevant information. -/
def ertmsDecisionDeadline (hol : List Date) (allInfo : Date) : Date := monthsEnd hol allInfo 2

/-- Art. 19(4): the ERTMS decision is due no later than a vehicle or fixed-installation
    decision on the same information. -/
theorem ertms_faster (hol : List Date) {i : Date} (hi : i.Valid) :
    ertmsDecisionDeadline hol i ≤ decisionDeadline hol i :=
  monthsEnd_le_of_le hol hi (by decide) (by decide)

/-- Art. 55(3): end of the tendering cut-off. -/
def tenderCutoff : Date := ⟨2019, 6, 16⟩

/-- Art. 55(4): contracts signed before 15 June 2016. -/
def optionContractCutoff : Date := ⟨2016, 6, 15⟩

/-- Art. 55(4): options are exempt until 16 June 2031. -/
def optionExemptionEnd : Date := ⟨2031, 6, 16⟩

/-- Art. 55(2) to (4): an ERTMS trackside project. -/
structure ERTMSProject where
  /-- Art. 55(3): date the tendering or contracting phase was completed, if it was. -/
  tenderingCompleted : Option Date
  /-- Art. 55(4): the project is an option in a contract, with the contract's signature date. -/
  optionContractSigned : Option Date
  /-- Date of the request (or of exercise of the option). -/
  requestDate : Date
  deriving DecidableEq, Repr

/-- Arts. 19(2) and 55(3), (4): the Agency's prior approval is required. -/
def ERTMSProject.needsAgencyApproval (p : ERTMSProject) : Bool :=
  let tenderExempt := match p.tenderingCompleted with
    | some d => decide (d < tenderCutoff)
    | none => false
  let optionExempt := match p.optionContractSigned with
    | some s => decide (s < optionContractCutoff) && decide (p.requestDate < optionExemptionEnd)
    | none => false
  !(tenderExempt || optionExempt)

/-- Art. 55(4): after 16 June 2031 an option exercised under an old contract needs approval
    (unless its tendering ended before 16 June 2019). -/
theorem option_after_2031 (s r : Date) (hr : optionExemptionEnd ≤ r) :
    (ERTMSProject.mk none (some s) r).needsAgencyApproval = true := by
  have : ¬ (r < optionExemptionEnd) := fun hh => by
    have h1 : r.toDays < optionExemptionEnd.toDays := hh
    have h2 : optionExemptionEnd.toDays ≤ r.toDays := hr
    omega
  simp [ERTMSProject.needsAgencyApproval, this]

/-! ## Art. 21: vehicle authorisation for placing on the market -/

/-- Art. 21(1), (5), (8): the issuing authority. -/
inductive Authority where
  /-- The Agency (Art. 21(5) to (7)). -/
  | agency
  /-- The national safety authority of a Member State (Art. 21(8)). -/
  | nsa (m : MemberState)
  deriving DecidableEq, Repr

/-- Helper for Art. 21(8): the single Member State of an area of use, if there is one. -/
def singleState : List MemberState → Option MemberState
  | [] => none
  | m :: rest => if rest.all (· == m) then some m else none

/-- Art. 21(1), (5), (8): the Agency issues the authorisation, except that for an area of use
    within one Member State the national safety authority may issue it at the applicant's
    request. -/
def issuingAuthority (area : List MemberState) (requestsNSA : Bool) : Authority :=
  match singleState area, requestsNSA with
  | some m, true => .nsa m
  | _, _ => .agency

/-- Art. 21(5), (8): an area of use covering several Member States always goes to the
    Agency. -/
theorem multistate_agency (area : List MemberState) (r : Bool) (h : singleState area = none) :
    issuingAuthority area r = .agency := by
  simp [issuingAuthority, h]

/-- Art. 21(8): the national safety authority issues only at the applicant's request. -/
theorem nsa_needs_request (area : List MemberState) (m : MemberState) :
    issuingAuthority area false ≠ .nsa m := by
  unfold issuingAuthority
  split <;> simp_all

/-- Art. 21(2), (3)(a) to (d): the vehicle file. -/
structure VehicleFile where
  /-- Art. 21(2): area of use specified. -/
  areaSpecified : Bool
  /-- (a) placing on the market of the mobile subsystems (Art. 20). -/
  mobileSubsystems : Bool
  /-- (b) technical compatibility of the subsystems within the vehicle. -/
  internalCompatibility : Bool
  /-- (c) safe integration within the vehicle. -/
  safeIntegration : Bool
  /-- (d) technical compatibility with the network of the area of use. -/
  networkCompatibility : Bool
  deriving DecidableEq, Repr

/-- Art. 21(2), (3): the file is complete. -/
def VehicleFile.complete (f : VehicleFile) : Bool :=
  f.areaSpecified && f.mobileSubsystems && f.internalCompatibility && f.safeIntegration &&
    f.networkCompatibility

/-- Arts. 21(3), 21(5) and 23(2): the infrastructure manager makes every effort to hold tests
    within three months of the request. -/
def testsTarget (hol : List Date) (request : Date) : Date := monthsEnd hol request 3

/-- Art. 21(7): one month for a mutually acceptable assessment after the Agency's notice of
    disagreement. -/
def agreementWindowEnd (hol : List Date) (informed : Date) : Date := monthsEnd hol informed 1

/-- Art. 21(7): the Board of Appeal decides within one month of the referral. -/
def boardDeadline (hol : List Date) (referral : Date) : Date := monthsEnd hol referral 1

/-- Art. 21(7): outcome of a disagreement with a negative assessment of national safety
    authorities. -/
inductive Arbitration where
  /-- No referral: the Agency takes its final decision. -/
  | agencyFinal
  /-- The Board of Appeal agrees with the Agency. -/
  | boardWithAgency
  /-- The Board of Appeal agrees with the negative assessment. -/
  | boardWithNSA
  deriving DecidableEq, Repr

/-- Art. 21(7), third subparagraph: where the Board agrees with the negative assessment, the
    area of use excludes the parts that received it. -/
def authorisedArea (area negative : List MemberState) : Arbitration → List MemberState
  | .boardWithNSA => area.filter (fun m => !negative.contains m)
  | _ => area

/-- Art. 21(7): the authorised area never exceeds the requested area. -/
theorem authorisedArea_sub (area negative : List MemberState) (o : Arbitration)
    (m : MemberState) (h : m ∈ authorisedArea area negative o) : m ∈ area := by
  cases o <;> simp_all [authorisedArea]

/-- Art. 21(7): a negatively assessed part is excluded when the Board sides with it. -/
theorem negative_excluded (area negative : List MemberState) (m : MemberState)
    (h : m ∈ negative) : m ∉ authorisedArea area negative .boardWithNSA := by
  simp [authorisedArea, h]

/-- Art. 21(10)(a) to (d): the contents of a vehicle authorisation. -/
structure VehicleAuthorisation where
  /-- (a) the area or areas of use. -/
  area : List MemberState
  /-- (b) parameter values for checking technical compatibility (name, value). -/
  parameters : List (String × Nat)
  /-- (c) compliance with the relevant TSIs and sets of national rules. -/
  compliance : Bool
  /-- (d) conditions for use and other restrictions. -/
  conditions : List String
  /-- The issuing authority. -/
  issuer : Authority
  deriving DecidableEq, Repr

/-- Art. 21(12)(a) to (c): triggers for a new authorisation after renewal or upgrading. -/
structure VehicleChange where
  /-- (a) parameter values outside the acceptable range of the TSIs. -/
  outsideRange : Bool
  /-- (b) the overall safety level may be adversely affected. -/
  safetyAdverse : Bool
  /-- (c) required by the TSIs. -/
  requiredByTSI : Bool
  deriving DecidableEq, Repr

/-- Art. 21(12): a new authorisation is required if any trigger applies. -/
def VehicleChange.needsNewAuthorisation (c : VehicleChange) : Bool :=
  c.outsideRange || c.safetyAdverse || c.requiredByTSI

/-- Art. 21(13): the authority for an extension of the area of use: the national safety
    authority only for an extension within its own Member State of an authorisation it issued;
    otherwise the Agency. -/
def extensionAuthority (original : Authority) (newArea : List MemberState) : Authority :=
  match original with
  | .nsa m => if newArea.all (· == m) then .nsa m else .agency
  | .agency => .agency

/-- Art. 21(13): an Agency authorisation is always extended by the Agency. -/
theorem agency_extends (a : List MemberState) : extensionAuthority .agency a = .agency := rfl

/-- Art. 21(16), (17): situations outside Art. 21. -/
inductive VehicleSituation where
  /-- An ordinary vehicle. -/
  | ordinary
  /-- Art. 21(16): freight wagon or passenger coach shared with a third country of different
      track gauge, authorised under a different procedure. -/
  | sharedBroadGauge
  /-- Art. 21(17): locomotive or self-propelling train from a third country to a border
      station. -/
  | thirdCountryToBorder
  deriving DecidableEq, Repr

/-- Art. 21(16), (17): Art. 21 applies, given whether the Member State uses the Art. 21(17)
    option. -/
def art21Applies (s : VehicleSituation) (msOptsOut : Bool) : Bool :=
  match s with
  | .ordinary => true
  | .sharedBroadGauge => false
  | .thirdCountryToBorder => !msOptsOut

/-! ## Arts. 22, 23 and 49: registration, checks before use, compatibility -/

/-- Art. 22(2), (3): the Member State of registration is in the area of use. -/
def registrationStateOk (area : List MemberState) (reg : MemberState) : Bool := area.contains reg

/-- Art. 22(1): registration after the authorisation and before first use. -/
def registrationTimingOk (authorised registered firstUse : Date) : Bool :=
  decide (authorised ≤ registered) && decide (registered ≤ firstUse)

/-- Art. 22(2): for a one-state area of use, registration is in that state. -/
theorem single_state_registration (m reg : MemberState)
    (h : registrationStateOk [m] reg = true) : reg = m := by
  simp [registrationStateOk] at h
  exact h

/-- Art. 49(2): the vehicle's parameter values (from the authorisation) are within the limits
    recorded in the register of infrastructure for a section (missing values fail). -/
def compatibleWith (vehicle : List (String × Nat)) (sec : List (String × Nat)) : Bool :=
  sec.all (fun p => match vehicle.lookup p.1 with
    | some v => decide (v ≤ p.2)
    | none => false)

/-- Arts. 23(1)(b) and 49(2): compatibility with every section of a route. -/
def routeCompatible (vehicle : List (String × Nat)) (route : List (List (String × Nat))) : Bool :=
  route.all (compatibleWith vehicle)

/-- Arts. 23(1)(b) and 49(2): a longer route can only lose compatibility. -/
theorem routeCompatible_append (v : List (String × Nat)) (r s : List (List (String × Nat))) :
    routeCompatible v (r ++ s) = (routeCompatible v r && routeCompatible v s) := by
  simp [routeCompatible, List.all_append]

/-- Art. 23(1)(a) to (c): the railway undertaking may use the vehicle in its area of use. -/
def mayUse (authorised registered routeOk integrated : Bool) : Bool :=
  authorised && registered && routeOk && integrated

/-! ## Arts. 24 and 25: vehicle type authorisation -/

/-- Art. 24(2): the type authorisation is issued with the vehicle authorisation, for the same
    area of use. -/
def typeAuthorisationArea (va : VehicleAuthorisation) : List MemberState := va.area

/-- Art. 24(3): after a change of rules, renewal checks only the changed rules. -/
def renewalChecks (allRules changed : List String) : List String :=
  allRules.filter (fun r => changed.contains r)

/-- Art. 24(3): renewal checks are a subset of the original checks. -/
theorem renewalChecks_sub (allRules changed : List String) (r : String)
    (h : r ∈ renewalChecks allRules changed) : r ∈ allRules ∧ r ∈ changed := by
  simp [renewalChecks] at h
  exact h

/-- Art. 24(5): conformity assessment modules for the declaration of conformity to type. -/
inductive TypeModule where
  /-- (a) the verification procedures of the relevant TSIs. -/
  | tsiProcedures
  /-- (b) module B+D of Decision 768/2008/EC. -/
  | BD
  /-- (b) module B+F. -/
  | BF
  /-- (b) module H1. -/
  | H1
  deriving DecidableEq, Repr

/-- Art. 24(5): the modules available, depending on whether TSIs apply. -/
def typeModules (tsiApplies : Bool) : List TypeModule :=
  if tsiApplies then [.tsiProcedures] else [.BD, .BF, .H1]

/-- Arts. 24 and 25: a vehicle conforming to an authorised type. -/
structure TypeVehicle where
  /-- Art. 25(1): the applicant submits a declaration of conformity to type. -/
  declarationOfConformity : Bool
  /-- Art. 26(8): the type authorisation is revoked. -/
  typeRevoked : Bool
  /-- Art. 24(3): the type authorisation was renewed after the vehicle's authorisation. -/
  typeRenewed : Bool
  deriving DecidableEq, Repr

/-- Art. 25(1): the vehicle receives an authorisation without further checks; Art. 25(2): the
    renewal of the type does not affect it; Art. 26(8): a revoked type gives none. -/
def TypeVehicle.authorised (v : TypeVehicle) : Bool := v.declarationOfConformity && !v.typeRevoked

/-- Art. 25(2): type renewal leaves vehicle authorisations unaffected. -/
theorem renewal_no_effect (v : TypeVehicle) :
    ({ v with typeRenewed := true } : TypeVehicle).authorised = v.authorised := rfl

/-! ## Art. 26: revocation -/

/-- Art. 26(4): the holder may request a review within one month of the decision. -/
def revocationReviewDeadline (hol : List Date) (decision : Date) : Date := monthsEnd hol decision 1

/-- Art. 26(4): the authority confirms or reverses within one month of the request. -/
def revocationConfirmDeadline (hol : List Date) (request : Date) : Date := monthsEnd hol request 1

/-- Art. 26(5): appeal against a confirmed decision of a national safety authority within two
    months of its notification. -/
def nationalAppealDeadline (hol : List Date) (notified : Date) : Date := monthsEnd hol notified 2

/-- Art. 26(4): the revocation is temporarily suspended while a review is pending. -/
def revocationInEffect (reviewRequested confirmed : Bool) : Bool := !reviewRequested || confirmed

/-- Art. 26(8): a vehicle whose authorisation is revoked is no longer used and its area of use
    is not extended. -/
def mayOperateAfterRevocation (revoked : Bool) : Bool := !revoked

/-- Art. 26(9): non-compliance limited to part of the area of use and existing at the time of
    authorisation: the authorisation is amended to exclude that part. -/
def amendedArea (area affected : List MemberState) (existedAtAuthorisation : Bool) :
    List MemberState :=
  if existedAtAuthorisation then area.filter (fun m => !affected.contains m) else area

/-! ## Arts. 46 to 48: EVN and registers -/

/-- Art. 46(1), (3): a vehicle is assigned an EVN only once. -/
def evnHistoryOk (evns : List String) : Bool := evns.length ≤ 1

/-- Art. 47(3)(a) to (f): the minimum content of a vehicle register entry. -/
structure RegisterEntry where
  /-- (a) the EVN. -/
  evn : Bool
  /-- (b) EC declaration of verification and issuing body. -/
  declaration : Bool
  /-- (c) reference to the European register of authorised vehicle types. -/
  typeReference : Bool
  /-- (d) owner and keeper. -/
  ownerKeeper : Bool
  /-- (e) restrictions on use. -/
  restrictions : Bool
  /-- (f) entity in charge of maintenance. -/
  ecm : Bool
  deriving DecidableEq, Repr

/-- Art. 47(3): the entry contains all minimum elements. -/
def RegisterEntry.complete (e : RegisterEntry) : Bool :=
  e.evn && e.declaration && e.typeReference && e.ownerKeeper && e.restrictions && e.ecm

/-- Arts. 21(9), 47(5) and 53(1): implementing acts and first report by 16 June 2018. -/
def implementingActsBy : Date := ⟨2018, 6, 16⟩

/-- Art. 47(5): the European Vehicle Register is operational by 16 June 2021. -/
def evrOperationalBy : Date := ⟨2021, 6, 16⟩

/-- Art. 48(3)(a) to (c): minimum content of the register of authorised vehicle types. -/
structure TypeRegisterEntry where
  /-- (a) technical characteristics, including accessibility. -/
  characteristics : Bool
  /-- (b) manufacturer's name. -/
  manufacturer : Bool
  /-- (c) authorisations by area of use, with restrictions or withdrawals. -/
  authorisations : Bool
  deriving DecidableEq, Repr

/-- Art. 48(3): the entry contains all minimum elements. -/
def TypeRegisterEntry.complete (e : TypeRegisterEntry) : Bool :=
  e.characteristics && e.manufacturer && e.authorisations

/-! ## Arts. 50 and 51: delegation and committee -/

/-- Art. 50(2): the delegation runs from 15 June 2016. -/
def delegationStart : Date := ⟨2016, 6, 15⟩

/-- Art. 50(2): the first five-year period ends on 15 June 2021. -/
def delegationEnd : Date := ⟨2021, 6, 15⟩

/-- Art. 50(2): report nine months before the end. -/
def delegationReport : Date := ⟨2020, 9, 15⟩

/-- Art. 50(2): opposition to tacit extension three months before the end. -/
def delegationOpposition : Date := ⟨2021, 3, 15⟩

/-- Art. 50(2): the dates fit the five years, nine months and three months. -/
theorem delegation_dates :
    delegationStart.addMonths 60 = delegationEnd ∧
    delegationReport.addMonths 9 = delegationEnd ∧
    delegationOpposition.addMonths 3 = delegationEnd ∧
    delegationReport < delegationOpposition := by decide

/-- Art. 50(6): objection period of two months, extended by two at the initiative of Parliament
    or Council. -/
def objectionEnd (hol : List Date) (notified : Date) (extended : Bool) : Date :=
  monthsEnd hol notified (if extended then 4 else 2)

/-- Art. 51(3) with Art. 5 of Regulation 182/2011: the committee's opinion. -/
inductive Opinion where
  /-- Positive opinion. -/
  | positive
  /-- Negative opinion. -/
  | negative
  /-- No opinion. -/
  | none
  deriving DecidableEq, Repr

/-- Art. 51(3): the Commission adopts the draft implementing act only after a positive opinion;
    with no opinion it does not adopt it. -/
def mayAdopt : Opinion → Bool
  | .positive => true
  | _ => false

/-! ## Art. 57(5): Cyprus and Malta -/

/-- Art. 57(5): Cyprus and Malta. -/
def isCyprusOrMalta (m : MemberState) : Bool := m == .CY || m == .MT

/-- Art. 57(5): the deadline for implementing measures, two years from receipt of an official
    application to build a railway line; `none` while there is no application. -/
def cyMtImplementationDeadline (hol : List Date) (application : Option Date) : Option Date :=
  application.map (fun d => yearsEnd hol d 2)

end EuLaw.Transport.RailInteroperability
