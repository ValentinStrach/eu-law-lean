import EuLawLean.Time.Calendar
import EuLawLean.Time.Reg1182_71
import EuLawLean.Institutions.OfficialJournal
import EuLawLean.Institutions.Population2026
import EuLawLean.Transport.RailwayArea

/-!
# Directive (EU) 2016/798: railway safety (recast)

Source: Directive (EU) 2016/798 of the European Parliament and of the Council of 11 May 2016 on
railway safety (recast), OJ L 138, 26.5.2016, p. 102, ELI
<http://data.europa.eu/eli/dir/2016/798/oj>, CELEX 32016L0798.

Version used: the consolidated text 02016L0798-20201023, retrieved from CELLAR, which includes
Directive (EU) 2020/700 (M1, OJ L 165, 27.5.2020, p. 27: Art. 6a, Art. 27(7), Art. 27a,
Art. 31(3), Art. 33(2a), repeal date of Art. 34 moved to 31 October 2020), Regulation (EU)
2020/1530 (M2, OJ L 352, 22.10.2020, p. 1: Art. 3(7) replaced, Art. 16(4) and (5),
cross-border engineering structures shared with a third country) and the corrigenda C1
(OJ L 59, 7.3.2017, p. 41, Art. 33(1)) and C2 (OJ L 317, 9.12.2019, p. 114, Annex III, point
11). The attributions follow the amendment markers of the consolidated text. CELLAR records no amending
act after Regulation 2020/1530, so the consolidated text is complete. CELLAR links no judgment of
the Court of Justice to this Directive; none is cited. Pending proposals were not checked against
their text; none is modelled.

Reuse: `Transport.RailwayArea.mayOperate` (Art. 17(4) of Directive 2012/34/EU, licence plus
access agreement) is combined with the single safety certificate of Art. 10(1); member states
are `Institutions.MemberState`; the procedural time limits (Arts. 10, 12, 18, 22, 25 and 33(4))
use Regulation (EEC, Euratom) No 1182/71 (`Time.Reg1182_71`); entry into force uses
`Institutions.OfficialJournal.entryIntoForce`.

## Checked figures and rules

* Art. 2(2): metros, trams and light rail, and functionally separate local networks are
  excluded; Art. 2(3)(a) to (d): optional exclusions; Art. 2(4): option to apply the Directive
  to metros and other local systems.
* Art. 3(11): six accident categories; Art. 3(12): serious accident (train collision or
  derailment with at least one death, five or more seriously injured, or extensive damage of at
  least EUR 2 million assessed immediately by the investigating body, and any other accident with
  the same consequences and an obvious impact on safety regulation or management); Art. 3(33):
  area of operation.
* Art. 4(1)(d), (3), (4), (5): infrastructure managers and railway undertakings bear the
  responsibility for their part of the system and establish safety management systems; the
  other actors of Art. 4(4) implement risk control measures; every actor reports risks.
* Art. 6(1)(a) to (f): the six kinds of CSM. Art. 7(1): CSTs cover individual risks of
  passengers, staff, level crossing users, others and trespassers, and societal risks.
* Art. 8(1): national rules notified by 15 June 2016 apply if of an Annex II type, compliant
  with Union law and not discriminatory; Art. 8(2): review by 16 June 2018; Art. 8(3)(a) to
  (e): the five grounds for new national rules; Art. 8(5): urgent preventive measures apply
  immediately; Art. 8(8) and (11): non-notified rules do not apply, except strictly local
  rules mentioned in the register or network statement. Annex II: six types of rules.
* Art. 9(3)(a) to (k): the eleven basic elements of a safety management system; Art. 9(5):
  assistance to victims after a serious accident; Art. 9(6): annual safety report before
  31 May for the preceding calendar year.
* Art. 10(1): access only with a single safety certificate, Art. 10(9): third-country operators
  at border stations; Art. 10(4): decision within 4 months after complete information;
  Art. 10(5): the Agency issues for areas in one or more Member States; Art. 10(6), (8):
  completeness check within 1 month; Art. 10(7): disagreement, 1 month to agree, Board of Appeal
  within 1 month, exclusion of the parts negatively assessed when the Board sides with the
  national safety authority; Art. 10(8): the national safety authority may issue, on request,
  when the area is limited to its Member State; Art. 10(12): review requested within 1 month,
  decided within 2 months; Art. 10(13): renewal at intervals not exceeding 5 years;
  Art. 10(14): extensions; Art. 10(16): information within 2 weeks.
* Art. 12(1): safety authorisation from the national safety authority where the infrastructure
  is located; Art. 12(2): valid for 5 years; Art. 12(3): decision within 4 months;
  Art. 12(4): information to the Agency within 2 weeks.
* Art. 14(1): an ECM assigned and registered before use; Art. 14(3): four maintenance
  functions, the management function is not outsourced; Art. 14(4): certification of ECMs of
  freight wagons, and of other vehicles after the implementing acts of Art. 14(8)(b).
* Art. 15(1)(a) to (d): derogations, those of point (d) for at most 5 years.
* Art. 16(2)(a) to (l): the twelve minimum tasks of the national safety authority; Art. 16(3):
  no transfer to an infrastructure manager, railway undertaking or contracting entity.
* Art. 17(2): new operations announced at least 2 months before; Art. 17(5), (6): restriction
  or revocation by the issuer, temporary measures longer than 3 months trigger a request to the
  Agency.
* Art. 18(1): every decision within 4 months after all relevant information.
* Art. 19: annual report of the national safety authority by 30 September.
* Art. 20(1), (2): mandatory investigation of serious accidents, discretionary investigation of
  near-serious accidents and incidents; Art. 22(1): independence of the investigating body;
  Art. 22(3): decision to investigate within 2 months of the notification; Art. 23(1):
  competent investigating body and invited bodies; Art. 24(2): final report normally within
  12 months, interim statement on each anniversary; Art. 24(3): annual report by 30 September;
  Art. 25(1): Agency informed within 7 days of the decision to open an investigation.
* Art. 27(2): delegation for 5 years from 15 June 2016, Commission report 9 months and
  opposition to the tacit extension 3 months before the end of each period; Art. 27(6): objection period of
  2 months, extendable by 2; Art. 27(7): delegation under Art. 6a from 28 May 2020 to
  31 October 2020.
* Art. 29: reports by 16 December 2017, 16 June 2021 and every 5 years, and 16 June 2024.
* Art. 31(2), (3) and Art. 33(1), (2), (2a): transposition by 16 June 2019, extendable to
  16 June 2020 (notification by 16 December 2018) and then to 31 October 2020 (notification by
  29 May 2020); certificates under Directive 2004/49/EC until the same dates.
* Art. 33(4): Cyprus and Malta, measures within 2 years of an application to build a line.
* Art. 34: repeal of Directive 2004/49/EC with effect from 31 October 2020.
* Art. 35: entry into force on the twentieth day following publication (26 May 2016), that is
  15 June 2016.

## Assumptions

* Art. 10(13) fixes a renewal interval "not exceeding 5 years"; the actual validity period is
  left to the implementing acts of Art. 10(10)(d), so the model gives the latest renewal date,
  not an expiry date.
* Art. 12(2) "valid for 5 years": valid from the day of issue up to the day before the fifth
  anniversary (`Date.addMonths 60`).
* Regulation 1182/71 (with the extension to the next working day of its Art. 3(4)) is applied to
  the procedural time limits of Arts. 10, 12, 18, 22, 25 and 33(4). Validity and renewal periods
  (Arts. 10(13), 12(2)), the delegation period (Art. 27(2)), the notice counted backwards from
  the start of operations (Art. 17(2)), the duration of temporary measures (Art. 17(6)) and the
  anniversaries of Art. 24(2) are plain calendar dates (`Date.addMonths`), not extended.
* Art. 9(6) "before 31 May": the report is on time if submitted on or before 30 May.
  Art. 19 and Art. 24(3) "by 30 September": on or before 30 September.
* Art. 10(7): where the Agency and a national safety authority disagree and do not agree within
  1 month, the Agency's final decision follows the Agency's own view; where the authority's
  negative assessment is referred to the Board of Appeal, the Board's view prevails.
* Art. 10(8): the area of operation is a list of distinct Member States; "limited to one Member
  State" means a list of exactly one.
* Art. 17(6): a temporary measure is "longer than 3 months" on a day strictly after the date
  3 months after its start.
* Art. 24(2): the interim statement is due on an anniversary on which the final report has not
  been made public; the anniversary of 29 February is 28 February (`Date.addMonths`).
* Art. 31(3): "until 16 June 2020" and "until 31 October 2020" exclude the end date, in line
  with Art. 31(2) and Art. 34 (the Agency certifies from 16 June 2019; the repeal takes effect on
  31 October 2020).
* Qualitative duties (risk control, independence, openness, reasonable prices) are Boolean
  inputs.

Not modelled: Art. 1 (subject matter), Art. 5 and Annex I (CSIs), Art. 6(2) to (7) and
Art. 7(2) to (7) (mandate and adoption procedure), Art. 11 (cooperation agreements), Art. 13
(training facilities), Annex III (ECM requirements), Art. 20(2)(a) to (d), (3) and (4),
Art. 21 (status of the investigation), Art. 26 (follow-up of recommendations), Art. 27a
(urgency procedure), Art. 28 (committee), Art. 30 (penalties), Art. 32 (Agency opinions),
Art. 36 (addressees), Annexes IV and V.
-/

namespace EuLaw.Transport.RailSafety

open EuLaw.Time
open EuLaw.Institutions (MemberState)

/-! ## Dates: Arts. 8, 27, 29, 31, 33, 34 and 35 -/

/-- Art. 35: publication in the Official Journal, OJ L 138, 26.5.2016. -/
def published : Date := ⟨2016, 5, 26⟩

/-- Art. 35: entry into force on the twentieth day following publication. -/
def entryIntoForce : Date := EuLaw.Institutions.OfficialJournal.entryIntoForce published none

/-- Art. 35: the Directive entered into force on 15 June 2016, the date used in Art. 27(2). -/
theorem entryIntoForce_eq : entryIntoForce = ⟨2016, 6, 15⟩ := by decide

/-- Art. 8(1): national rules notified under Directive 2004/49/EC by 15 June 2016. -/
def nationalRulesNotificationCutoff : Date := ⟨2016, 6, 15⟩

/-- Art. 8(2): review of the national rules by 16 June 2018. -/
def nationalRulesReview : Date := ⟨2018, 6, 16⟩

/-- Art. 10(10): implementing acts on the certification arrangements by 16 June 2018. -/
def practicalArrangementsDeadline : Date := ⟨2018, 6, 16⟩

/-- Art. 34: Directive 2004/49/EC is repealed with effect from 31 October 2020. -/
def repealOf2004_49 : Date := ⟨2020, 10, 31⟩

/-- Art. 33(1), (2) and (2a): the transposition track chosen by a Member State. -/
inductive Track where
  /-- Art. 33(1): no extension. -/
  | standard
  /-- Art. 33(2): extension by one year. -/
  | extended
  /-- Art. 33(2a): further extension to 31 October 2020. -/
  | furtherExtended
  deriving DecidableEq, Repr

/-- Art. 33(1), (2) and (2a): the transposition deadline of each track. -/
def Track.deadline : Track → Date
  | .standard => ⟨2019, 6, 16⟩
  | .extended => ⟨2020, 6, 16⟩
  | .furtherExtended => ⟨2020, 10, 31⟩

/-- Art. 33(2) and (2a): the last day to notify the Agency and the Commission of the extension
    (16 December 2018, then 29 May 2020); none for the standard track. -/
def Track.notificationDeadline : Track → Option Date
  | .standard => none
  | .extended => some ⟨2018, 12, 16⟩
  | .furtherExtended => some ⟨2020, 5, 29⟩

/-- Art. 31(3): the day from which national safety authorities may no longer issue certificates
    under Directive 2004/49/EC (for the standard track, the day from which the Agency certifies). -/
def Track.legacyCertificationEnd : Track → Date
  | .standard => ⟨2019, 6, 16⟩
  | .extended => ⟨2020, 6, 16⟩
  | .furtherExtended => ⟨2020, 10, 31⟩

/-- Art. 31(2), (3): certificates may be issued under Directive 2004/49/EC on day `d`. -/
def legacyCertification (t : Track) (d : Date) : Bool :=
  decide (d.toDays < t.legacyCertificationEnd.toDays)

/-- Art. 31(3) and Art. 33: the legacy certification regime ends on the transposition deadline
    of the track. -/
theorem legacyEnd_eq_deadline (t : Track) : t.legacyCertificationEnd = t.deadline := by
  cases t <;> rfl

/-- Art. 33(2), (2a): each extension is later than the previous deadline. -/
theorem deadline_order :
    Track.standard.deadline < Track.extended.deadline ∧
      Track.extended.deadline < Track.furtherExtended.deadline := by decide

/-- Art. 33(2), (2a): the extension is notified before the deadline it replaces would apply
    (16 December 2018 before 16 June 2019; 29 May 2020 before 16 June 2020). -/
theorem notification_before_previous_deadline :
    Track.extended.notificationDeadline = some ⟨2018, 12, 16⟩ ∧
      (⟨2018, 12, 16⟩ : Date) < Track.standard.deadline ∧
      (⟨2020, 5, 29⟩ : Date) < Track.extended.deadline := by decide

/-- Art. 31(3): if the legacy regime still applies on `d`, it applied on every earlier day. -/
theorem legacyCertification_antitone (t : Track) {a b : Date} (h : a ≤ b)
    (hb : legacyCertification t b = true) : legacyCertification t a = true := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [legacyCertification, decide_eq_true_eq] at hb ⊢
  omega

/-- Art. 31(3) and Art. 34: no certificate is issued under Directive 2004/49/EC from its repeal. -/
theorem no_legacy_after_repeal (t : Track) {d : Date} (h : repealOf2004_49 ≤ d) :
    legacyCertification t d = false := by
  have h' : repealOf2004_49.toDays ≤ d.toDays := h
  have he : t.legacyCertificationEnd.toDays ≤ repealOf2004_49.toDays := by cases t <;> decide
  simp only [legacyCertification, decide_eq_false_iff_not, Nat.not_lt]
  omega

/-- Art. 33(4): the transposition obligation binds Cyprus and Malta only once a rail system is
    established. -/
def transpositionBinding (m : MemberState) (hasRailSystem : Bool) : Bool :=
  !(m == .cyprus || m == .malta) || hasRailSystem

/-- Art. 33(4): the last day for Cyprus or Malta to implement the Directive, 2 years after the
    receipt of an official application to build a railway line. -/
def cyprusMaltaDeadline (hol : List Date) (applicationReceived : Date) : Date :=
  Reg1182_71.periodEndDate hol applicationReceived (.years 2)

/-- Art. 27(2): the delegation runs from 15 June 2016. -/
def delegationStart : Date := ⟨2016, 6, 15⟩

/-- Art. 27(2) and Art. 35: the delegation starts on the day of entry into force. -/
theorem delegationStart_eq : delegationStart = entryIntoForce := entryIntoForce_eq.symm

/-- Art. 27(2): the first delegation period runs for 5 years from 15 June 2016. -/
def delegationFirstPeriodEnd : Date := delegationStart.addMonths 60

/-- Art. 27(2): the end of the `k`-th delegation period (`k = 0` for the first), each tacit
    extension being of identical duration. -/
def delegationPeriodEnd (k : Nat) : Date := delegationStart.addMonths (60 * (k + 1))

/-- Art. 27(2): the Commission's report is due 9 months before the end of the period `k`
    (the end date shifted back by 9 months; all period ends fall on 15 June). -/
def delegationReportDue (k : Nat) : Date := ⟨(delegationPeriodEnd k).year - 1, 9, 15⟩

/-- Art. 27(2): the Parliament or the Council may oppose the tacit extension until 3 months
    before the end of the period `k`. -/
def oppositionDeadline (k : Nat) : Date := ⟨(delegationPeriodEnd k).year, 3, 15⟩

/-- Art. 27(2): the first period ends on 15 June 2021, report by 15 September 2020, opposition
    by 15 March 2021. -/
theorem delegation_first_period :
    delegationPeriodEnd 0 = ⟨2021, 6, 15⟩ ∧ delegationReportDue 0 = ⟨2020, 9, 15⟩ ∧
      oppositionDeadline 0 = ⟨2021, 3, 15⟩ := ⟨by decide, by decide, by decide⟩

/-- Art. 27(7): the window of the power to adopt delegated acts under Art. 6a. -/
def art6aPowerFrom : Date := ⟨2020, 5, 28⟩

/-- Art. 27(7): the power under Art. 6a ends on 31 October 2020. -/
def art6aPowerUntil : Date := ⟨2020, 10, 31⟩

/-- Art. 27(7): the Art. 6a power exists on day `d`. -/
def art6aPowerOn (d : Date) : Bool :=
  decide (art6aPowerFrom.toDays ≤ d.toDays && d.toDays ≤ art6aPowerUntil.toDays)

/-- Art. 27(6): the objection period on a delegated act: 2 months, or 4 months when extended. -/
def objectionPeriodMonths (extended : Bool) : Nat := if extended then 4 else 2

/-- Art. 29(3): Commission report on safety-critical components by 16 December 2017. -/
def componentsReport : Date := ⟨2017, 12, 16⟩

/-- Art. 29(2): Agency report on safety culture by 16 June 2024. -/
def safetyCultureReport : Date := ⟨2024, 6, 16⟩

/-- Art. 29(1): the `k`-th implementation report, by 16 June 2021 and every 5 years thereafter. -/
def implementationReport (k : Nat) : Date := ⟨2021 + 5 * k, 6, 16⟩

/-! ## Time limits under Regulation 1182/71 -/

/-- Helper for Arts. 10, 12, 18, 22 and 25: the last day of a period running from `event`,
    computed under Regulation 1182/71 with the public holidays `hol`. -/
def deadline (hol : List Date) (event : Date) (p : Reg1182_71.Period) : Date :=
  Reg1182_71.periodEndDate hol event p

/-- Helper for Arts. 10, 12 and 22: a period in months never ends before its event. -/
theorem event_le_deadline_months (hol : List Date) {e : Date} (h : e.Valid) (n : Nat) :
    e.toDays ≤ (deadline hol e (.months n)).toDays := by
  unfold deadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  have h1 := Reg1182_71.lastDay_le_periodEnd hol e (.months n)
  have h2 := Date.toDays_le_addMonths h n
  simp only [Reg1182_71.Period.lastDay] at h1
  omega

/-- Helper for Arts. 10, 12 and 22: a later event never gives an earlier deadline. -/
theorem deadline_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid) (h : a ≤ b)
    (p : Reg1182_71.Period) : deadline hol a p ≤ deadline hol b p := by
  unfold deadline Reg1182_71.periodEndDate
  show (Date.ofDays _).toDays ≤ (Date.ofDays _).toDays
  rw [(Date.ofDays_spec _).2, (Date.ofDays_spec _).2]
  exact Reg1182_71.periodEnd_mono ha hb h hol p

/-! ## Art. 2: scope -/

/-- Art. 2(1), (2): the kind of rail system. -/
inductive SystemKind where
  /-- Art. 2(1): the rail system of the Member States (heavy rail). -/
  | mainline
  /-- Art. 2(2)(a): metros. -/
  | metro
  /-- Art. 2(2)(b): trams and light rail vehicles and infrastructure used only by them. -/
  | tramOrLightRail
  /-- Art. 2(2)(c): networks functionally separate from the Union rail system, for local, urban
      or suburban passenger services only, and undertakings operating solely on them. -/
  | separateLocalNetwork
  deriving DecidableEq, Repr

/-- Art. 2(3)(a) to (d): the exclusions a Member State may make. -/
inductive OptionalExclusion where
  /-- Art. 2(3)(a): privately owned infrastructure, including sidings, for the owner's freight
      or for non-commercial carriage of persons, and vehicles used only there. -/
  | privateInfrastructure
  /-- Art. 2(3)(b): infrastructure and vehicles for strictly local, historical or tourist use. -/
  | heritageOrTourist
  /-- Art. 2(3)(c): light rail infrastructure occasionally used by heavy rail vehicles for
      connectivity. -/
  | lightRailOccasionalHeavy
  /-- Art. 2(3)(d): light rail vehicles with heavy rail components for transit on a limited
      section of heavy rail infrastructure. -/
  | lightRailVehicleOnHeavy
  deriving DecidableEq, Repr

/-- Art. 2(1), (2) and (4): the Directive applies to the main rail system; it applies to the
    excluded systems only where the Member State so decides under Art. 2(4). -/
def inScope (k : SystemKind) (memberStateExtends : Bool) : Bool :=
  match k with
  | .mainline => true
  | _ => memberStateExtends

/-- Art. 2(3): the national implementing measures apply, unless the case falls in an optional
    exclusion that the Member State has made. -/
def measuresApply (k : SystemKind) (memberStateExtends : Bool) (excl : Option OptionalExclusion)
    (excluded : OptionalExclusion → Bool) : Bool :=
  inScope k memberStateExtends &&
    match excl with
    | none => true
    | some e => !excluded e

/-- Art. 2(2): a metro is outside the Directive unless the Member State extends it. -/
theorem metro_out (b : Bool) : inScope .metro b = b := rfl

/-! ## Art. 3: accidents and serious accidents -/

/-- Art. 3(11): the categories of accidents. -/
inductive AccidentType where
  /-- Collisions. -/
  | collision
  /-- Derailments. -/
  | derailment
  /-- Level crossing accidents. -/
  | levelCrossing
  /-- Accidents to persons involving rolling stock in motion. -/
  | personsRollingStock
  /-- Fires. -/
  | fire
  /-- Others. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 3(11), (12): an accident and its consequences. -/
structure Accident where
  /-- Art. 3(11): category. -/
  type : AccidentType
  /-- Art. 3(12): a train is involved ("train collision or derailment of trains"). -/
  trainInvolved : Bool
  /-- Persons killed. -/
  deaths : Nat
  /-- Persons seriously injured. -/
  seriousInjuries : Nat
  /-- Damage to rolling stock, infrastructure or environment, in cents, as immediately assessed
      by the investigating body. -/
  damageCents : Nat
  /-- Art. 3(12): obvious impact on railway safety regulation or the management of safety. -/
  obviousImpact : Bool
  deriving DecidableEq, Repr

/-- Art. 3(12): "extensive damage" is at least EUR 2 million, in cents. -/
def extensiveDamageCents : Nat := 200_000_000

/-- Art. 3(12): at least one death, five or more seriously injured, or extensive damage. -/
def Accident.severeConsequences (a : Accident) : Bool :=
  decide (1 ≤ a.deaths) || decide (5 ≤ a.seriousInjuries) ||
    decide (extensiveDamageCents ≤ a.damageCents)

/-- Art. 3(12): a train collision or a derailment of trains. -/
def Accident.trainCollisionOrDerailment (a : Accident) : Bool :=
  (a.type == .collision || a.type == .derailment) && a.trainInvolved

/-- Art. 3(12): serious accident. -/
def Accident.isSerious (a : Accident) : Bool :=
  a.severeConsequences && (a.trainCollisionOrDerailment || a.obviousImpact)

/-- Art. 3(12): a fatal train derailment is serious whatever its regulatory impact. -/
theorem fatal_derailment_serious (a : Accident) (ht : a.type = .derailment)
    (hi : a.trainInvolved = true) (hd : 1 ≤ a.deaths) : a.isSerious = true := by
  simp [Accident.isSerious, Accident.severeConsequences, Accident.trainCollisionOrDerailment,
    ht, hi, hd]

/-- Art. 3(12): more deaths never make an accident less serious. -/
theorem isSerious_mono_deaths (a : Accident) (k : Nat) (h : a.isSerious = true) :
    ({ a with deaths := a.deaths + k }).isSerious = true := by
  simp only [Accident.isSerious, Accident.severeConsequences, Accident.trainCollisionOrDerailment,
    Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  rcases h.1 with (h1 | h1) | h1
  · left; left; omega
  · left; right; exact h1
  · right; exact h1

/-- Art. 3(12): more seriously injured persons never make an accident less serious. -/
theorem isSerious_mono_injuries (a : Accident) (k : Nat) (h : a.isSerious = true) :
    ({ a with seriousInjuries := a.seriousInjuries + k }).isSerious = true := by
  simp only [Accident.isSerious, Accident.severeConsequences, Accident.trainCollisionOrDerailment,
    Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  rcases h.1 with (h1 | h1) | h1
  · left; left; exact h1
  · left; right; omega
  · right; exact h1

/-- Art. 3(12): more damage never makes an accident less serious. -/
theorem isSerious_mono_damage (a : Accident) (k : Nat) (h : a.isSerious = true) :
    ({ a with damageCents := a.damageCents + k }).isSerious = true := by
  simp only [Accident.isSerious, Accident.severeConsequences, Accident.trainCollisionOrDerailment,
    Bool.and_eq_true, Bool.or_eq_true, decide_eq_true_eq] at h ⊢
  refine ⟨?_, h.2⟩
  rcases h.1 with (h1 | h1) | h1
  · left; left; exact h1
  · left; right; exact h1
  · right; omega

/-- Art. 3(12), counterexample: a fatal level crossing accident without an obvious impact on
    safety regulation or management is not a serious accident. -/
theorem levelCrossing_fatal_not_serious :
    ({ type := .levelCrossing, trainInvolved := true, deaths := 2, seriousInjuries := 0,
       damageCents := 0, obviousImpact := false } : Accident).isSerious = false := by decide

/-- Art. 3(12), non-vacuity: a serious accident exists. -/
theorem serious_exists : ∃ a : Accident, a.isSerious = true :=
  ⟨{ type := .collision, trainInvolved := true, deaths := 1, seriousInjuries := 0,
     damageCents := 0, obviousImpact := false }, by decide⟩

/-- Art. 3(12): without the consequences, no accident is serious. -/
theorem serious_needs_consequences (a : Accident) (h : a.severeConsequences = false) :
    a.isSerious = false := by
  simp [Accident.isSerious, h]

/-! ## Art. 4: actors -/

/-- Art. 4(3), (4): the actors of the Union rail system. -/
inductive Actor where
  /-- Railway undertaking (Art. 3(3)). -/
  | railwayUndertaking
  /-- Infrastructure manager (Art. 3(2)). -/
  | infrastructureManager
  /-- Entity in charge of maintenance (Art. 3(20)). -/
  | ecm
  /-- Manufacturer. -/
  | manufacturer
  /-- Maintenance supplier. -/
  | maintenanceSupplier
  /-- Keeper (Art. 3(19)). -/
  | keeper
  /-- Service provider. -/
  | serviceProvider
  /-- Contracting entity (Art. 3(30)). -/
  | contractingEntity
  /-- Carrier (Art. 3(29)). -/
  | carrier
  /-- Consignor (Art. 3(23)). -/
  | consignor
  /-- Consignee (Art. 3(24)). -/
  | consignee
  /-- Loader (Art. 3(25)). -/
  | loader
  /-- Unloader (Art. 3(26)). -/
  | unloader
  /-- Filler (Art. 3(27)). -/
  | filler
  /-- Unfiller (Art. 3(28)). -/
  | unfiller
  deriving DecidableEq, Repr

/-- Art. 4(1)(d), (3) and Art. 9(1): the actors that bear responsibility for their part of the
    system and establish a safety management system. -/
def Actor.establishesSMS : Actor → Bool
  | .railwayUndertaking | .infrastructureManager => true
  | _ => false

/-- Art. 4(4): the actors other than railway undertakings and infrastructure managers. -/
def Actor.isOtherActor (a : Actor) : Bool := !a.establishesSMS

/-! ## Arts. 6 and 7: CSMs and CSTs -/

/-- Art. 6(1)(a) to (f): what the CSMs cover. -/
inductive CSMKind where
  /-- Point (a): risk evaluation and assessment. -/
  | riskAssessment
  /-- Point (b): conformity with requirements in certificates and authorisations. -/
  | conformityAssessment
  /-- Point (c): supervision by national safety authorities and monitoring by operators. -/
  | supervisionAndMonitoring
  /-- Point (d): safety level and performance of operators. -/
  | safetyPerformance
  /-- Point (e): achievement of safety targets. -/
  | safetyTargets
  /-- Point (f): other processes of the safety management system to be harmonised. -/
  | otherSMSProcess
  deriving DecidableEq, Repr

/-- Art. 7(1)(a), (b): the risks considered by the CSTs. -/
inductive RiskGroup where
  /-- Point (a): passengers. -/
  | passengers
  /-- Point (a): staff, including employees or contractors. -/
  | staff
  /-- Point (a): level crossing users. -/
  | levelCrossingUsers
  /-- Point (a): others. -/
  | others
  /-- Point (a): trespassers, without prejudice to liability rules. -/
  | trespassers
  /-- Point (b): societal risks. -/
  | societal
  deriving DecidableEq, Repr

/-- Art. 7(1): societal risk is the only non-individual risk group. -/
def RiskGroup.individual : RiskGroup → Bool
  | .societal => false
  | _ => true

/-! ## Art. 8 and Annex II: national rules -/

/-- Annex II: the types of national safety rules that may be notified. -/
inductive AnnexIIType where
  /-- Point 1: national safety targets and safety methods. -/
  | targetsAndMethods
  /-- Point 2: safety management systems and safety certification. -/
  | smsAndCertification
  /-- Point 3: common operating rules not yet covered by TSIs. -/
  | operatingRules
  /-- Point 4: additional internal operating rules (company rules). -/
  | companyRules
  /-- Point 5: staff executing safety-critical tasks, not yet covered by a TSI. -/
  | staffRequirements
  /-- Point 6: investigation of accidents and incidents. -/
  | investigation
  deriving DecidableEq, Repr

/-- Art. 8(1), (8), (11): a national rule. -/
structure NationalRule where
  /-- Notified in accordance with Art. 8 (for existing rules, by 15 June 2016). -/
  notified : Bool
  /-- Art. 8(1)(a): the Annex II type, if any. -/
  annexIIType : Option AnnexIIType
  /-- Art. 8(1)(b): compliant with Union law, including TSIs, CSTs and CSMs. -/
  compliesWithUnionLaw : Bool
  /-- Art. 8(1)(c): no arbitrary discrimination or disguised restriction. -/
  nonDiscriminatory : Bool
  /-- Art. 8(8): strictly local rule mentioned in the register or the network statement. -/
  strictlyLocalPublished : Bool
  deriving DecidableEq, Repr

/-- Art. 8(1), (8) and (11): a national rule applies if it is notified (or strictly local and
    published as Art. 8(8) requires) and meets the criteria of Art. 8(1). -/
def NationalRule.applies (r : NationalRule) : Bool :=
  (r.notified || r.strictlyLocalPublished) && r.annexIIType.isSome && r.compliesWithUnionLaw &&
    r.nonDiscriminatory

/-- Art. 8(11): a rule neither notified nor strictly local does not apply. -/
theorem unnotified_not_applies (r : NationalRule) (h1 : r.notified = false)
    (h2 : r.strictlyLocalPublished = false) : r.applies = false := by
  simp [NationalRule.applies, h1, h2]

/-- Art. 8(3)(a) to (e): the grounds for laying down new national rules. -/
inductive NewRuleGround where
  /-- Point (a): safety methods not covered by a CSM. -/
  | methodNotInCSM
  /-- Point (b): operating rules not yet covered by TSIs. -/
  | operatingRulesNotInTSI
  /-- Point (c): urgent preventive measure, in particular after an accident or incident. -/
  | urgentPreventive
  /-- Point (d): revision of an already notified rule. -/
  | revision
  /-- Point (e): staff requirements not covered by a TSI or Directive 2007/59/EC. -/
  | staffNotCovered
  deriving DecidableEq, Repr

/-- Art. 8(4), (5): only an urgent preventive measure may be adopted and applied before the
    Agency's examination of the draft. -/
def NewRuleGround.appliesImmediately : NewRuleGround → Bool
  | .urgentPreventive => true
  | _ => false

/-! ## Art. 9: safety management systems -/

/-- Art. 9(3)(a) to (k): the basic elements of a safety management system. -/
structure SMS where
  /-- Point (a): safety policy approved by the chief executive and communicated to all staff. -/
  safetyPolicy : Bool
  /-- Point (b): qualitative and quantitative targets and plans. -/
  targets : Bool
  /-- Point (c): procedures to meet standards and prescriptive conditions. -/
  standardsProcedures : Bool
  /-- Point (d): compliance throughout the life cycle. -/
  lifeCycleCompliance : Bool
  /-- Point (e): risk identification, evaluation and control on change. -/
  riskManagement : Bool
  /-- Point (f): training programmes, competence, fitness. -/
  training : Bool
  /-- Point (g): information within and between organisations. -/
  information : Bool
  /-- Point (h): documentation and configuration control of safety information. -/
  documentation : Bool
  /-- Point (i): reporting, investigation and analysis of occurrences. -/
  occurrenceReporting : Bool
  /-- Point (j): emergency action plans agreed with public authorities. -/
  emergencyPlans : Bool
  /-- Point (k): recurrent internal auditing. -/
  internalAudit : Bool
  deriving DecidableEq, Repr

/-- Art. 9(3): every basic element is present. -/
def SMS.complete (s : SMS) : Bool :=
  s.safetyPolicy && s.targets && s.standardsProcedures && s.lifeCycleCompliance &&
    s.riskManagement && s.training && s.information && s.documentation &&
    s.occurrenceReporting && s.emergencyPlans && s.internalAudit

/-- Art. 9(3)(k): without internal auditing the system is incomplete. -/
theorem no_audit_incomplete (s : SMS) (h : s.internalAudit = false) : s.complete = false := by
  simp [SMS.complete, h]

/-- Art. 9(6): the annual safety report on calendar year `y` is on time if submitted before
    31 May of year `y + 1`. -/
def annualSafetyReportOnTime (y : Nat) (submitted : Date) : Bool :=
  decide (submitted.toDays < (⟨y + 1, 5, 31⟩ : Date).toDays)

/-- Art. 9(5): after a serious accident the railway undertaking assists the victims. -/
def mustAssistVictims (a : Accident) : Bool := a.isSerious

/-! ## Art. 10: single safety certificate -/

/-- Art. 10(1), (5) and (8): the issuer of a single safety certificate. -/
inductive Issuer where
  /-- Art. 10(5): the Agency. -/
  | agency
  /-- Art. 10(8): the national safety authority of a Member State. -/
  | nsa (m : MemberState)
  deriving DecidableEq, Repr

/-- Art. 10(2): an application for a single safety certificate. -/
structure Application where
  /-- Art. 10(2), Art. 3(33): the intended area of operation (distinct Member States). -/
  area : List MemberState
  /-- Art. 10(8): the applicant asks the national safety authority to issue. -/
  requestsNSA : Bool
  deriving DecidableEq, Repr

/-- Art. 10(5), (8): the competent issuer. The national safety authority issues only when the
    area is limited to its Member State and the applicant so requests; otherwise the Agency. -/
def Application.issuer (a : Application) : Issuer :=
  match a.area with
  | [m] => if a.requestsNSA then .nsa m else .agency
  | _ => .agency

/-- Art. 10(5): an area covering two or more Member States is always certified by the Agency. -/
theorem multiState_agency (a : Application) (h : 2 ≤ a.area.length) : a.issuer = .agency := by
  unfold Application.issuer
  split
  · next m hm => rw [hm] at h; simp at h
  · rfl

/-- Art. 10(8): a national safety authority only certifies an area limited to its own State. -/
theorem nsa_issuer_area (a : Application) (m : MemberState) (h : a.issuer = .nsa m) :
    a.area = [m] := by
  unfold Application.issuer at h
  split at h
  · next n hn =>
    by_cases hr : a.requestsNSA = true
    · simp [hr] at h; rw [hn, h]
    · simp [hr] at h
  · cases h

/-- Art. 10(8), non-vacuity: a national safety authority can be the issuer. -/
theorem nsa_issuer_exists : ∃ a : Application, a.issuer = .nsa .slovenia :=
  ⟨{ area := [.slovenia], requestsNSA := true }, rfl⟩

/-- Art. 10(1), (9): access to the infrastructure on the safety side requires a single safety
    certificate, except for a third-country operator reaching a designated border station under
    a cross-border agreement or contractual arrangements. -/
def safetyAccess (certificate thirdCountryBorderStation agreementOrContract : Bool) : Bool :=
  certificate || (thirdCountryBorderStation && agreementOrContract)

/-- Art. 10(1) of this Directive with Art. 17(4) of Directive 2012/34/EU: a Union railway
    undertaking runs services only with a licence, an access agreement and a certificate. -/
def mayRunServices (licensed accessAgreement certificate : Bool) : Bool :=
  RailwayArea.mayOperate licensed accessAgreement && safetyAccess certificate false false

/-- Art. 10(1): no certificate, no services. -/
theorem no_certificate_no_services (l a : Bool) : mayRunServices l a false = false := by
  cases l <;> cases a <;> rfl

/-- Art. 10(6), (8): the last day to confirm completeness or ask for more information, 1 month
    after receipt of the application. -/
def completenessDeadline (hol : List Date) (received : Date) : Date :=
  deadline hol received (.months 1)

/-- Art. 10(4): the last day for the decision, 4 months after all required and supplementary
    information has been submitted. -/
def certificateDecisionDeadline (hol : List Date) (complete : Date) : Date :=
  deadline hol complete (.months 4)

/-- Art. 10(4): a later completion never gives an earlier decision deadline. -/
theorem certificateDecision_mono (hol : List Date) {a b : Date} (ha : a.Valid) (hb : b.Valid)
    (h : a ≤ b) : certificateDecisionDeadline hol a ≤ certificateDecisionDeadline hol b :=
  deadline_mono hol ha hb h _

/-- Art. 10(4): the decision deadline is not before the completion of the file. -/
theorem complete_le_certificateDecision (hol : List Date) {c : Date} (h : c.Valid) :
    c.toDays ≤ (certificateDecisionDeadline hol c).toDays :=
  event_le_deadline_months hol h 4

/-- Art. 10(7): the last day to agree on a mutually acceptable assessment, 1 month after the
    Agency informed the national safety authority of its disagreement. -/
def disagreementDeadline (hol : List Date) (informed : Date) : Date :=
  deadline hol informed (.months 1)

/-- Art. 10(7): the Board of Appeal decides within 1 month of the request. -/
def boardOfAppealDeadline (hol : List Date) (request : Date) : Date :=
  deadline hol request (.months 1)

/-- Art. 10(5)(b), (7): the assessment of one part of the area of operation. -/
structure PartAssessment where
  /-- The Member State whose national safety authority assessed. -/
  state : MemberState
  /-- Art. 10(5)(b): the authority's assessment is positive. -/
  nsaPositive : Bool
  /-- Art. 10(7): the Agency agrees with that assessment. -/
  agencyAgrees : Bool
  /-- Art. 10(7): the mutually acceptable assessment reached within 1 month, if any
      (`true` for positive). -/
  agreed : Option Bool
  /-- Art. 10(7): the authority referred its negative assessment to the Board of Appeal. -/
  referred : Bool
  /-- Art. 10(7): the Board of Appeal agrees with the authority. -/
  boardSidesWithNSA : Bool
  deriving DecidableEq, Repr

/-- Art. 10(7): whether the part is included in the area of operation granted. -/
def PartAssessment.included (p : PartAssessment) : Bool :=
  if p.agencyAgrees then p.nsaPositive
  else
    match p.agreed with
    | some r => r
    | none =>
      if p.nsaPositive then false
      else if p.referred then !p.boardSidesWithNSA
      else true

/-- Art. 10(7): the area granted, excluding the parts negatively assessed. -/
def grantedArea (parts : List PartAssessment) : List MemberState :=
  (parts.filter PartAssessment.included).map PartAssessment.state

/-- Art. 10(7): where the Board of Appeal agrees with the authority's negative assessment, the
    part is excluded. -/
theorem board_with_nsa_excludes (p : PartAssessment) (h1 : p.nsaPositive = false)
    (h2 : p.agencyAgrees = false) (h3 : p.agreed = none) (h4 : p.referred = true)
    (h5 : p.boardSidesWithNSA = true) : p.included = false := by
  simp [PartAssessment.included, h1, h2, h3, h4, h5]

/-- Art. 10(7): without agreement or referral to the Board of Appeal, the Agency's final
    decision prevails over a negative assessment it disagrees with. -/
theorem unreferred_negative_overridden (p : PartAssessment) (h1 : p.nsaPositive = false)
    (h2 : p.agencyAgrees = false) (h3 : p.agreed = none) (h4 : p.referred = false) :
    p.included = true := by
  simp [PartAssessment.included, h1, h2, h3, h4]

/-- Art. 10(7), (11): the area granted is part of the area assessed. -/
theorem grantedArea_sub (parts : List PartAssessment) (m : MemberState)
    (h : m ∈ grantedArea parts) : m ∈ parts.map PartAssessment.state := by
  simp only [grantedArea, List.mem_map, List.mem_filter] at h ⊢
  obtain ⟨p, ⟨hp, _⟩, hm⟩ := h
  exact ⟨p, hp, hm⟩

/-- Art. 10(12): the last day to request a review, 1 month after receipt of the decision. -/
def reviewRequestDeadline (hol : List Date) (decisionReceived : Date) : Date :=
  deadline hol decisionReceived (.months 1)

/-- Art. 10(12): the last day to confirm or reverse, 2 months after receipt of the request. -/
def reviewDecisionDeadline (hol : List Date) (requestReceived : Date) : Date :=
  deadline hol requestReceived (.months 2)

/-- Art. 10(13): the latest renewal date, 5 years after issue. -/
def renewalDue (issued : Date) : Date := issued.addMonths 60

/-- Art. 10(13): the renewal date is not before the issue. -/
theorem issued_le_renewalDue {d : Date} (h : d.Valid) : d ≤ renewalDue d :=
  Date.toDays_le_addMonths h 60

/-- Art. 10(13): the certificate is updated whenever the type or extent of operation is
    substantially altered, and renewed by the end of the interval. -/
def mustUpdateOrRenew (issued today : Date) (substantialChange : Bool) : Bool :=
  substantialChange || decide ((renewalDue issued).toDays ≤ today.toDays)

/-- Art. 10(14): the issuer of an updated certificate extending the area to `newState`. An
    extension to another Member State always goes to the Agency. -/
def extensionIssuer (current : Issuer) (newState : MemberState) : Issuer :=
  match current with
  | .agency => .agency
  | .nsa m => if newState == m then .nsa m else .agency

/-- Art. 10(14): extending an NSA certificate to another Member State goes to the Agency. -/
theorem extension_abroad_agency (m n : MemberState) (h : n ≠ m) :
    extensionIssuer (.nsa m) n = .agency := by
  simp [extensionIssuer, h]

/-- Art. 10(14): only the authorities concerned by the extension are consulted. -/
def consultedOnExtension (current requested : List MemberState) : List MemberState :=
  requested.filter (fun m => !current.contains m)

/-- Art. 10(16): the last day to inform of the issue of a certificate, 2 weeks. -/
def issueInformationDeadline (hol : List Date) (issued : Date) : Date :=
  deadline hol issued (.weeks 2)

/-! ## Art. 12: safety authorisation of infrastructure managers -/

/-- Art. 12(2): the authorisation is valid for 5 years; the first day it is no longer valid. -/
def authorisationExpiry (issued : Date) : Date := issued.addMonths 60

/-- Art. 12(2): the authorisation is valid on day `d`. -/
def authorisationValidOn (issued d : Date) : Bool :=
  decide (issued.toDays ≤ d.toDays && d.toDays < (authorisationExpiry issued).toDays)

/-- Art. 12(3): the decision is taken at most 4 months after all information is submitted. -/
def authorisationDecisionDeadline (hol : List Date) (complete : Date) : Date :=
  deadline hol complete (.months 4)

/-- Art. 12(3) and Art. 10(4): the same 4-month limit for certificates and authorisations. -/
theorem authorisation_same_limit (hol : List Date) (c : Date) :
    authorisationDecisionDeadline hol c = certificateDecisionDeadline hol c := rfl

/-- Art. 12(4): the Agency is informed within 2 weeks. -/
def authorisationInformationDeadline (hol : List Date) (decision : Date) : Date :=
  deadline hol decision (.weeks 2)

/-- Art. 18(1): every decision of the Agency and of the national safety authorities is taken
    within 4 months after all relevant information has been provided. -/
def art18DecisionDeadline (hol : List Date) (complete : Date) : Date :=
  deadline hol complete (.months 4)

/-! ## Arts. 14 and 15: entities in charge of maintenance -/

/-- Art. 14(4): the kind of vehicle. -/
inductive VehicleKind where
  /-- Freight wagon. -/
  | freightWagon
  /-- Any other vehicle. -/
  | other
  deriving DecidableEq, Repr

/-- Art. 14(1): a vehicle may be used on the network only with an ECM assigned and registered
    in the vehicle register. -/
def mayBeUsed (ecmAssigned ecmRegistered : Bool) : Bool := ecmAssigned && ecmRegistered

/-- Art. 14(4): an ECM certificate is required for freight wagons, and for other vehicles once
    the implementing acts of Art. 14(8)(b) apply. -/
def ecmCertificateRequired (k : VehicleKind) (art14_8bActsApply : Bool) : Bool :=
  k == .freightWagon || art14_8bActsApply

/-- Art. 14(4): freight wagons always need a certified ECM. -/
theorem freightWagon_certified (b : Bool) : ecmCertificateRequired .freightWagon b = true := by
  cases b <;> rfl

/-- Art. 14(3)(a) to (d): the functions of the maintenance system. -/
inductive MaintenanceFunction where
  /-- Point (a): management. -/
  | management
  /-- Point (b): maintenance development. -/
  | development
  /-- Point (c): fleet-maintenance management. -/
  | fleetManagement
  /-- Point (d): maintenance delivery. -/
  | delivery
  deriving DecidableEq, Repr

/-- Art. 14(3): the ECM carries out the management function itself and may outsource the
    others. -/
def MaintenanceFunction.outsourceable : MaintenanceFunction → Bool
  | .management => false
  | _ => true

/-- Art. 15(1)(a) to (d): cases for alternative measures. -/
inductive DerogationCase where
  /-- Point (a): vehicles registered in a third country and maintained under its law. -/
  | thirdCountryRegistered
  /-- Point (b): other track gauge, Art. 14(2) ensured by international agreements. -/
  | otherGaugeAgreement
  /-- Point (c): freight wagons and coaches shared with third countries of another gauge. -/
  | sharedOtherGauge
  /-- Point (d): Art. 2(3) networks, military equipment, special transport. -/
  | specialPermit
  deriving DecidableEq, Repr

/-- Art. 15(1)(d): derogations of point (d) are granted for at most 5 years (60 months). -/
def derogationDurationOk (c : DerogationCase) (months : Nat) : Bool :=
  match c with
  | .specialPermit => decide (months ≤ 60)
  | _ => true

/-! ## Arts. 16 to 19: national safety authorities -/

/-- Art. 16(2)(a) to (l): the minimum tasks of a national safety authority. -/
inductive NSATask where
  /-- Point (a): placing in service of trackside, energy and infrastructure subsystems. -/
  | subsystemsPlacingInService
  /-- Point (b): vehicle authorisations under Art. 21(8) of Directive 2016/797. -/
  | vehicleAuthorisations
  /-- Point (c): support to the Agency on vehicle and type authorisations. -/
  | supportVehicleAuthorisations
  /-- Point (d): supervision of interoperability constituents. -/
  | constituentsSupervision
  /-- Point (e): vehicle numbers. -/
  | vehicleNumbers
  /-- Point (f): support to the Agency on certificates under Art. 10(5). -/
  | supportAgencyCertificates
  /-- Point (g): certificates under Art. 10(8). -/
  | ownCertificates
  /-- Point (h): safety authorisations under Art. 12. -/
  | safetyAuthorisations
  /-- Point (i): the safety regulatory framework. -/
  | regulatoryFramework
  /-- Point (j): supervision under Art. 17. -/
  | supervision
  /-- Point (k): train driving licences, where relevant. -/
  | drivingLicences
  /-- Point (l): ECM certificates, where relevant. -/
  | ecmCertificates
  deriving DecidableEq, Repr

/-- Art. 16(3): recipients to which the tasks of Art. 16(2) may not be transferred or
    subcontracted. -/
def prohibitedTaskRecipient (a : Actor) : Bool :=
  a == .infrastructureManager || a == .railwayUndertaking || a == .contractingEntity

/-- Art. 17(2): the notice of a new operation is given at least 2 months before it starts. -/
def newOperationNoticeOk (notice start : Date) : Bool :=
  decide ((notice.addMonths 2).toDays ≤ start.toDays)

/-- Art. 17(5): whether the national safety authority of `m` that finds a breach may restrict
    or revoke the certificate itself (only a certificate it issued under Art. 10(8)); otherwise it
    asks the Agency. -/
def nsaRestrictsItself (issuer : Issuer) (m : MemberState) : Bool :=
  issuer == .nsa m

/-- Art. 17(5): an authority never restricts itself a certificate issued by the Agency. -/
theorem agency_certificate_restricted_by_agency (m : MemberState) :
    nsaRestrictsItself .agency m = false := rfl

/-- Art. 17(6): a temporary measure started on `start` lasts longer than 3 months on `today`,
    so the authority must ask the Agency to restrict or revoke the certificate. -/
def mustAskAgency (start today : Date) : Bool :=
  decide ((start.addMonths 3).toDays < today.toDays)

/-- Art. 17(6): once the 3 months are exceeded, they stay exceeded. -/
theorem mustAskAgency_mono (start : Date) {a b : Date} (h : a ≤ b)
    (ha : mustAskAgency start a = true) : mustAskAgency start b = true := by
  have h' : a.toDays ≤ b.toDays := h
  simp only [mustAskAgency, decide_eq_true_eq] at ha ⊢
  omega

/-- Art. 19 and Art. 24(3): an annual report on year `y` sent by 30 September of year `y + 1`. -/
def annualReportOnTime (y : Nat) (sent : Date) : Bool :=
  decide (sent.toDays ≤ (⟨y + 1, 9, 30⟩ : Date).toDays)

/-! ## Arts. 20 to 25: accident investigation -/

/-- Art. 20(1), (2) and Art. 22(6): the investigating body's position. -/
inductive Duty where
  /-- Art. 20(1): investigation required. -/
  | mandatory
  /-- Art. 20(2): investigation at the body's discretion. -/
  | discretionary
  /-- Art. 22(6): only if the Member State entrusts the body with it. -/
  | nationalOption
  deriving DecidableEq, Repr

/-- Art. 20(1), (2): a serious accident must be investigated; an accident or incident that might
    have led to a serious accident under slightly different conditions may be. -/
def investigationDuty (serious nearSerious : Bool) : Duty :=
  if serious then .mandatory else if nearSerious then .discretionary else .nationalOption

/-- Art. 20(1): every serious accident is investigated. -/
theorem serious_mandatory (a : Accident) (h : a.isSerious = true) (n : Bool) :
    investigationDuty a.isSerious n = .mandatory := by
  simp [investigationDuty, h]

/-- Art. 22(1): the parties from which the investigating body is independent. -/
inductive Party where
  /-- An infrastructure manager. -/
  | infrastructureManager
  /-- A railway undertaking. -/
  | railwayUndertaking
  /-- A charging body. -/
  | chargingBody
  /-- An allocation body. -/
  | allocationBody
  /-- A conformity assessment body. -/
  | conformityAssessmentBody
  /-- Any party with conflicting interests. -/
  | conflictingParty
  /-- The national safety authority. -/
  | nsa
  /-- The Agency. -/
  | agency
  /-- A regulator of railways. -/
  | regulator
  deriving DecidableEq, Repr

/-- Art. 22(1): independence required of the investigating body. -/
inductive Independence where
  /-- In organisation, legal structure and decision-making. -/
  | full
  /-- Functional independence only. -/
  | functional
  deriving DecidableEq, Repr

/-- Art. 22(1): full independence from operators and bodies with conflicting interests,
    functional independence from the national safety authority, the Agency and regulators. -/
def Party.independence : Party → Independence
  | .nsa | .agency | .regulator => .functional
  | _ => .full

/-- Art. 22(3): the last day to decide whether to start an investigation, 2 months after the
    notification. -/
def openingDecisionDeadline (hol : List Date) (notified : Date) : Date :=
  deadline hol notified (.months 2)

/-- Art. 25(1): the last day to inform the Agency, 7 days after the decision to open. -/
def agencyInformedDeadline (hol : List Date) (decision : Date) : Date :=
  deadline hol decision (.days 7)

/-- Art. 25(1): the 7-day period never ends before the seventh day after the decision. -/
theorem agencyInformed_after_week (hol : List Date) (decision : Date) :
    decision.toDays + 7 ≤ (agencyInformedDeadline hol decision).toDays := by
  unfold agencyInformedDeadline deadline Reg1182_71.periodEndDate
  rw [(Date.ofDays_spec _).2]
  exact Reg1182_71.days_le_periodEnd hol decision 7

/-- Art. 23(1): where the occurrence took place. -/
inductive Location where
  /-- In one Member State. -/
  | within (m : MemberState)
  /-- On or close to a border installation between two Member States. -/
  | border (m n : MemberState)
  /-- The Member State cannot be established. -/
  | unknown
  deriving DecidableEq, Repr

/-- Art. 23(1): the investigating body of the State of occurrence is competent; otherwise the
    bodies concerned agree (`none`). -/
def competentBody : Location → Option MemberState
  | .within m => some m
  | _ => none

/-- Art. 23(1)(a), (b): the other States whose bodies may be invited: where an involved railway
    undertaking is established and licensed, or an involved vehicle registered or maintained. -/
def invitedStates (lead : MemberState) (undertakingStates vehicleStates : List MemberState) :
    List MemberState :=
  (undertakingStates ++ vehicleStates).filter (· != lead)

/-- Art. 23(1): the lead State is never invited to its own investigation. -/
theorem lead_not_invited (lead : MemberState) (u v : List MemberState) :
    lead ∉ invitedStates lead u v := by
  simp [invitedStates]

/-- Art. 24(2): the `n`-th anniversary of the occurrence (`12 * n` months after it). -/
def anniversary (occurrence : Date) (n : Nat) : Date := occurrence.addMonths (12 * n)

/-- Art. 24(2): the final report is normally made public within 12 months. -/
def finalReportTarget (occurrence : Date) : Date := anniversary occurrence 1

/-- Art. 24(2): an interim statement is due on the `n`-th anniversary (`n ≥ 1`) if the final
    report is not public by then. -/
def interimStatementDue (occurrence : Date) (finalPublished : Option Date) (n : Nat) : Bool :=
  decide (1 ≤ n) &&
    match finalPublished with
    | none => true
    | some p => decide ((anniversary occurrence n).toDays < p.toDays)

/-- Art. 24(2): a final report published within 12 months triggers no interim statement on the
    first anniversary. -/
theorem timely_report_no_interim (occ p : Date)
    (h : p.toDays ≤ (finalReportTarget occ).toDays) :
    interimStatementDue occ (some p) 1 = false := by
  simp only [interimStatementDue, finalReportTarget] at h ⊢
  simp only [Nat.le_refl, decide_true, Bool.true_and, decide_eq_false_iff_not, Nat.not_lt]
  exact h

end EuLaw.Transport.RailSafety
